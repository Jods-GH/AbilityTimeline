"""Runs Lua in wow-ui-sim with the addon loaded."""

import functools
import json
import os
import re
import subprocess
import time
from dataclasses import dataclass, field
from pathlib import Path

IMAGE = "ghcr.io/osso/wow-ui-sim:latest"
ROOT = Path(__file__).resolve().parent.parent
WORK = ROOT / "work"
SUPPORT = ROOT / "tests" / "support"
ADDONS = "/app/Interface/AddOns"
# runs the simulator's packages for other clients, which are no images. They need these libraries, a font and a software renderer
CLIENT_IMAGE = "at-sim-clients"
CLIENT_SETUP = """FROM ubuntu:latest
RUN apt-get update && apt-get install -y --no-install-recommends libicu-dev libasound2-dev fonts-dejavu-core libvulkan1 mesa-vulkan-drivers
ENV WOW_SIM_NO_SAVED_VARS=1 WOW_SIM_SOFTWARE_RENDER=1
WORKDIR /app
ENTRYPOINT ["/app/wow-sim"]
"""
TIME_LIMIT = "time limit"
# themes that take their look from another addon, and its folders
ADDON_THEMES = {"ElvUI": ("ElvUI", "ElvUI_Libraries", "ElvUI_Options"), "EllesmereUI": ("EllesmereUI",), "GW2UI": ("GW2_UI",)}
REPEATS = 2


class CannotRun(Exception):
    """The tests can't run here, which is neither a pass nor a failure."""


@dataclass
class Result:
    passed: bool
    reason: str = ""
    errors: list[str] = field(default_factory=list)
    output: str = ""
    seconds: float = 0


@dataclass
class Client:
    """Another game client than retail: the simulator's unpacked package, where it keeps Blizzard's files, its options."""
    package: Path
    cache: Path
    options: list[str]


def docker_or_fail(*args: str, timeout: float) -> subprocess.CompletedProcess:
    try:
        return docker(*args, timeout=timeout)
    except subprocess.TimeoutExpired:
        raise CannotRun(f"Docker took longer than {timeout:.0f} s: {' '.join(args)[:200]}") from None


def docker(*args: str, timeout: float | None = None, text: str | None = None,
           stderr: int = subprocess.STDOUT) -> subprocess.CompletedProcess:
    try:
        return subprocess.run(["docker", *args], input=text, stdout=subprocess.PIPE, stderr=stderr, timeout=timeout,
                              encoding="utf-8", errors="replace")
    except FileNotFoundError:
        raise CannotRun("Docker isn't installed.") from None


def prepare(*images: str) -> None:
    """Pulls the newest images and says which ones are used."""
    if docker("version", "--format", "{{.Server.Version}}").returncode != 0:
        raise CannotRun("Docker isn't running.")
    for image in images:
        pulled = docker("pull", "--quiet", image).returncode == 0
        found = docker("image", "inspect", "--format", "{{index .RepoDigests 0}}", image)
        if found.returncode != 0:
            raise CannotRun(f"{image} can't be downloaded.")
        print(f"{found.stdout.strip()}{'' if pulled else ' (no newer version could be looked up)'}", flush=True)


def prepare_clients() -> None:
    built = docker("build", "--quiet", "--pull", "--tag", CLIENT_IMAGE, "-", text=CLIENT_SETUP)
    if built.returncode != 0:
        raise CannotRun(f"The image for other clients can't be built: {built.stdout.strip()}")


@functools.cache
def own_mounts() -> list[tuple[str, str]]:
    """In a container (act runs workflows in one) Docker needs the paths outside of it: (path here, path outside)."""
    try:
        container = re.search(r"/containers/([0-9a-f]{64})/", Path("/proc/self/mountinfo").read_text())
    except OSError:
        return []
    if not container or not Path("/.dockerenv").exists():
        return []
    found = docker("inspect", "--format", "{{json .Mounts}}", container[1])
    if found.returncode != 0:
        return []
    mounts = [(entry["Destination"], entry["Source"]) for entry in json.loads(found.stdout)]
    return sorted(mounts, key=lambda pair: len(pair[0]), reverse=True)


def mount(source: Path, target: str, readonly: bool = True) -> list[str]:
    path = str(source)
    for inside, outside in own_mounts():
        if path == inside or path.startswith(inside + "/"):
            path = outside + path[len(inside):]
            break
    return ["--mount", f"type=bind,source={path},target={target}{',readonly' if readonly else ''}"]


@dataclass
class Theme:
    key: str
    available: bool


def themes(addon: Path, *, game: Path | None = None, client: Client | None = None) -> list[Theme]:
    """The themes the addon registers. Those of other addons are only available with that addon."""
    test = SUPPORT / "themes.lua"
    # a client's first run unpacks Blizzard's files, which takes minutes
    result = run("list-themes", with_support(test, {}), ["lua-errors"], addon=addon, game=game, client=client,
                 timeout=1200 if client else 300)
    found = re.findall(r"^AT-THEME (\S+) (true|false)$", result.output, re.MULTILINE)
    if not found:
        errors = "\n".join(error[:300] for error in result.errors[:5])
        raise CannotRun(f"The addon didn't load, so its themes couldn't be listed: {result.reason}\n{errors}")
    return [Theme(key, available == "true") for key, available in found]


def theme_addons(key: str) -> list[Path]:
    """The installed folders of the addon a theme needs."""
    folders = [ROOT.parent / name for name in ADDON_THEMES.get(key, ())]
    return [folder for folder in folders if folder.is_dir()]


def with_support(test: Path, args: dict[str, str]) -> str:
    values = ", ".join(f"[{json.dumps(key)}] = {json.dumps(value)}" for key, value in args.items())
    parts = [f"ARGS = {{ {values} }}"]
    parts += [path.read_text(encoding="utf-8") for path in (SUPPORT / "support.lua", test)]
    # each in a block of its own, a file's locals aren't the next one's
    return parts[0] + "\n" + "\n".join(f"do\n{part}\nend" for part in parts[1:]) + "\n"


def lua_errors(output: str) -> list[str]:
    """The messages of the JSON list lua-errors ends with, empty when there is none."""
    # not always at the start of a line, the heading above it is printed on its own
    start = output.rfind("[\n  {\n")
    if start < 0:
        return []
    try:
        found, _ = json.JSONDecoder().raw_decode(output[start:])
    except json.JSONDecodeError:
        return []
    messages = [entry["message"] for entry in found]
    # most are listed a second time with this prefix
    return [m for m in messages if not (m.startswith("Lua Error: ") and any(
        m[len("Lua Error: "):].startswith(other) for other in messages if other != m))]


def joined(*streams: str | bytes | None) -> str:
    """The simulator writes to both streams at once, read as one a line can end up inside another."""
    return "\n".join(stream.decode("utf-8", "replace") if isinstance(stream, bytes) else stream or "" for stream in streams)


def run(name: str, lua: str, command: list[str], *, addon: Path | None, addons: list[Path] = [],
        game: Path | None = None, client: Client | None = None, timeout: float = 300) -> Result:
    folder = WORK / "sim"
    folder.mkdir(parents=True, exist_ok=True)
    file = re.sub(r"[^\w.-]", "-", name)
    (folder / f"{file}.lua").write_text(lua, encoding="utf-8", newline="\n")
    container = f"at-sim-{file}-{os.getpid()}"
    args = ["run", "--rm", "--network", "none", "--name", container, "-e", "WOW_SIM_LOAD_OUT_OF_DATE_ADDONS=1"]
    args += mount(folder, "/out", readonly=False)
    if client:
        args += mount(client.package, "/app", readonly=False) + mount(client.cache, "/root/.cache", readonly=False)
    if addon:
        args += mount(addon, f"{ADDONS}/AbilityTimeline")
    for other in addons:
        args += mount(other, f"{ADDONS}/{other.name}")
    if game:
        args += ["-e", "WOW_INSTALL_PATH=/wow"]
        for part in (".build.info", ".product.db", "Data"):
            args += mount(game / part, f"/wow/{part}")
    started = time.monotonic()
    try:
        image = [CLIENT_IMAGE, *client.options] if client else [IMAGE]
        done = docker(*args, *image, "--exec-lua", f"@/out/{file}.lua", *command, timeout=timeout,
                      stderr=subprocess.PIPE)
        output, code = joined(done.stderr, done.stdout), done.returncode
    except subprocess.TimeoutExpired as expired:
        docker("stop", "--time", "1", container)
        output = joined(expired.stderr, expired.stdout)
        code = None
    (folder / f"{file}.log").write_text(output, encoding="utf-8", newline="\n")
    result = Result(code == 0, "" if code == 0 else f"exit code {code}" if code is not None
                    else f"took longer than {timeout:.0f} s", lua_errors(output), output, time.monotonic() - started)
    if code == 125:
        raise CannotRun(f"Docker couldn't start the simulator: {output.strip()}")
    return result


def is_ours(error: str) -> bool:
    """Other addons raise errors of their own in the simulator."""
    return "AddOns/AbilityTimeline" in error or "[exec-lua]" in error


def judge(result: Result, only_ours: bool) -> Result:
    """Decides if a test file passed. only_ours leaves out errors other addons raise by themselves."""
    unread = not result.errors
    if only_ours:
        result.errors = [error for error in result.errors if is_ours(error)]
    marker = re.search(r"^AT-TESTS (\d+) passed (\d+) failed$", result.output, re.MULTILINE)
    others = [e for e in result.errors if "AT-TESTS failed" not in e]
    status = re.search(r"^Status: (\w+)$", result.output, re.MULTILINE)
    reason = ""
    if "AT-TESTS addon not loaded" in result.output:
        reason = "addon not loaded"
    elif "script ran too long" in result.output or "exceeded execution limit" in result.output:
        reason = TIME_LIMIT
    elif others:
        reason = "Lua error"
    elif marker and int(marker[2]):
        reason = f"{marker[2]} failed"
    elif result.reason.startswith("took longer"):
        reason = result.reason
    elif not marker:
        reason = f"did not finish, {result.reason or 'exit code 0'}"
    elif int(marker[1]) == 0:
        reason = "nothing was tested"
    elif not status:
        reason = "the simulator reported no status"
    elif only_ours and status[1] != "CLEAN" and unread:
        reason = "the Lua errors can't be read"
    elif not only_ours and (not result.passed or status[1] != "CLEAN"):
        reason = result.reason or "Lua error"
    result.passed, result.reason, result.errors = not reason, reason, others
    return result


def run_test(name: str, test: Path, args: dict[str, str], *, addon: Path | None, addons: list[Path] = []) -> Result:
    result = run(name, with_support(test, args), ["lua-errors"], addon=addon, addons=addons)
    return judge(result, only_ours=bool(addons))
