"""Checks the addon's code with luacheck and wowlua-ls."""

import re
import shutil
from collections import Counter
from pathlib import Path

import downloads
from simulator import ROOT, WORK, CannotRun, docker_or_fail, mount

LUACHECK = "ghcr.io/lunarmodules/luacheck:latest"
SYSTEM = "debian:stable-slim"
# other rules of wowlua-ls are only counted, most of their findings are about the AceGUI widgets it doesn't know
BLOCKING = {"wrong-flavor-api", "undefined-global", "create-global", "cannot-call", "missing-parameter",
            "redundant-parameter", "unbalanced-assignments"}
LEFT_OUT = ("Media", "Libs", "tools", "openwiki", "docs", "work", "tests", "wow ui source", ".*")


def copy_code(addon: Path) -> Path:
    target = WORK / "checks" / "AbilityTimeline"
    shutil.rmtree(target, ignore_errors=True)
    shutil.copytree(addon, target, ignore=lambda folder, names: shutil.ignore_patterns(*LEFT_OUT)(folder, names)
                    if Path(folder) == addon else set())
    for name in (".luacheckrc", ".wowluarc.json"):
        shutil.copy(ROOT / name, target)
    return target


def luacheck(code: Path) -> bool:
    done = docker_or_fail("run", "--rm", "--network", "none", *mount(code, "/data"), LUACHECK, "--no-color", "--codes",
                          "--formatter", "plain", ".", timeout=300)
    if done.returncode not in (0, 1, 2) or done.returncode and not re.search(r"\([WE]\d+\)", done.stdout):
        raise CannotRun(f"luacheck didn't work:\n{done.stdout.strip()}")
    if done.returncode:
        print(done.stdout.strip())
    print(f"{'luacheck':32} {'FAILED' if done.returncode else 'passed'}", flush=True)
    return done.returncode == 0


def wowlua_ls(code: Path) -> bool:
    program = downloads.wowlua_ls()
    done = docker_or_fail("run", "--rm", "--network", "none", *mount(program, "/program"), *mount(code, "/AbilityTimeline"),
                          "-w", "/AbilityTimeline", SYSTEM, "sh", "-c",
                          "cp /program /tmp/ls && chmod +x /tmp/ls && /tmp/ls --version && "
                          "/tmp/ls check . --severity warning; echo \"exit $?\"", timeout=300)
    (WORK / "checks" / "wowlua-ls.log").write_text(done.stdout, encoding="utf-8")
    findings = re.findall(r"^(.+?:\d+:\d+: \w+\[([\w-]+)\].*)$", done.stdout, re.MULTILINE)
    code = re.search(r"^exit (\d+)$", done.stdout, re.MULTILINE)
    if not code or code[1] not in ("0", "1") or code[1] == "1" and not findings:
        raise CannotRun(f"wowlua-ls didn't work:\n{done.stdout.strip()[-2000:]}")
    print(done.stdout.splitlines()[0])
    blocking = [line for line, rule in findings if rule in BLOCKING or rule.startswith("secret-")]
    for line in blocking:
        print(line)
    others = Counter(rule for _, rule in findings if rule not in BLOCKING and not rule.startswith("secret-"))
    if others:
        print("not blocking: " + ", ".join(f"{count} {rule}" for rule, count in others.most_common()))
    print(f"{'wowlua-ls':32} {f'FAILED ({len(blocking)} findings)' if blocking else 'passed'}", flush=True)
    return not blocking


def run(addon: Path) -> bool:
    code = copy_code(addon)
    results = [luacheck(code), wowlua_ls(code)]
    return all(results)
