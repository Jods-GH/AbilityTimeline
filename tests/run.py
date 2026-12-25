"""Tests AbilityTimeline: code checks, and tests in wow-ui-sim. Needs Docker.

  python tests/run.py                 everything
  python tests/run.py timers alerts   only these files of tests/sim
  python tests/run.py themes:Classic  one theme
  python tests/run.py rendering       whether the simulator draws as the game does
  python tests/run.py --selftest      whether broken tests are noticed
"""

import argparse
import sys
import time
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass, field
from pathlib import Path

import checks
import downloads
import rendering
import simulator
from simulator import CannotRun, Result

TESTS = Path(__file__).resolve().parent / "sim"
# test files that load a boss mod: the repository and file of its releases
BOSS_MODS = {"dbm": ("DeadlyBossMods/DeadlyBossMods", "DBM-Core-{tag}.zip"),
             "bigwigs": ("BigWigsMods/BigWigs", "BigWigs-{tag}.zip")}
# test files that take long, run in parts beside each other
PARTS = {"settings": ("SpellIcons", "BigIcon", "ThemeOptions", "others"),
         "tour": ("forward", "settings", "rules", "editor")}
SELFTESTS = simulator.SUPPORT / "selftest"


@dataclass
class Case:
    name: str
    file: Path
    args: dict[str, str] = field(default_factory=dict)
    addons: list[Path] = field(default_factory=list)


def find_cases(addon: Path, names: list[str]) -> list[Case]:
    cases = [Case("rendering", rendering.SCENE)] if not names or "rendering" in names else []
    for file in sorted(TESTS.glob("*.lua")):
        if names and not any(name.split(":")[0] == file.stem for name in names):
            continue
        if file.stem != "themes":
            boss_mod = BOSS_MODS.get(file.stem)
            folders = sorted(downloads.release_files(*boss_mod).iterdir()) if boss_mod else []
            addons = [folder for folder in folders if folder.is_dir()]
            if file.stem in PARTS:
                cases += [Case(f"{file.stem}:{part}", file, {"part": part}, addons) for part in PARTS[file.stem]]
            else:
                cases.append(Case(file.stem, file, addons=addons))
            continue
        for theme in simulator.themes(addon):
            name = f"themes:{theme.key}"
            addons = simulator.theme_addons(theme.key)
            if not theme.available and addons:
                cases += [Case(f"{name}:{part}", file, {"theme": theme.key, "part": part}, addons)
                          for part in ("displays", "windows", "switching")]
            elif not theme.available:
                print(f"not tested: {theme.key} needs its addon")
            elif theme.key.startswith("Weather"):
                # their rain and snow take the simulator several times as long
                cases += [Case(f"{name}:{part}", file, {"theme": theme.key, "part": part})
                          for part in ("displays", "windows", "switching", "weather")]
            else:
                cases.append(Case(name, file, {"theme": theme.key}))
    return cases


def run_case(case: Case, addon: Path) -> Result:
    if case.file == rendering.SCENE:
        return rendering.run(addon)
    return simulator.run_test(case.name, case.file, case.args, addon=addon, addons=case.addons)


def report(case: Case, result: Result, repeats: int = 0) -> None:
    after = f", after {repeats} repeat{'s' if repeats > 1 else ''}" if repeats else ""
    state = "passed" if result.passed else f"FAILED ({result.reason})"
    print(f"{case.name:32} {state} in {result.seconds:.0f} s{after}", flush=True)
    if result.passed:
        return
    if result.reason == simulator.TIME_LIMIT:
        print("    the simulator stopped an addon callback after 200 ms")
    failures = [line for line in result.output.splitlines() if line.startswith("AT-FAILED ")]
    for line in failures + result.errors[:10]:
        print("    " + line.replace("\n", "\n    "))
    print(f"    everything it printed: {simulator.WORK / 'sim'}", flush=True)


def run_cases(cases: list[Case], addon: Path, jobs: int) -> bool:
    success = True
    limited = []
    # alone, the simulator often hangs forever while it takes a picture beside others
    for case in [case for case in cases if case.file == rendering.SCENE]:
        cases = [other for other in cases if other is not case]
        result = run_case(case, addon)
        report(case, result)
        success = success and result.passed
    with ThreadPoolExecutor(jobs) as pool:
        for case, result in zip(cases, pool.map(lambda case: run_case(case, addon), cases)):
            if result.reason == simulator.TIME_LIMIT:
                limited.append((case, result))
                continue
            report(case, result)
            success = success and result.passed
    # alone, other simulators can't slow it down
    for case, result in limited:
        repeats = 0
        while result.reason == simulator.TIME_LIMIT and repeats < simulator.REPEATS:
            repeats += 1
            result = run_case(case, addon)
        report(case, result, repeats)
        success = success and result.passed
    return success


def run_selftest(addon: Path) -> bool:
    expected = [("assertion", "1 failed"), ("error", "Lua error"), ("unfinished", "did not finish"),
                ("late_error", "Lua error")]
    runs = [(name, SELFTESTS / f"{name}.lua", addon, reason) for name, reason in expected]
    runs.append(("no-addon", SELFTESTS / "unfinished.lua", None, "addon not loaded"))
    with ThreadPoolExecutor(3) as pool:
        results = list(pool.map(lambda r: simulator.run_test(f"selftest-{r[0]}", r[1], {}, addon=r[2]), runs))
    success = True
    for (name, _, _, reason), result in zip(runs, results):
        right = not result.passed and result.reason.startswith(reason)
        success = success and right
        wrong = f"WRONG: {result.reason or 'passed'}, not {reason}"
        print(f"{name:32} {'failed as expected' if right else wrong}")
    return success


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("names", nargs="*", help="files of tests/sim to run, without .lua")
    parser.add_argument("--checks", action="store_true", help="only the code checks")
    parser.add_argument("--sim", action="store_true", help="only the simulator tests")
    parser.add_argument("--selftest", action="store_true", help="only check that broken tests are noticed")
    parser.add_argument("--jobs", type=int, default=3, help="simulators running at once")
    parser.add_argument("--addon", type=Path, default=simulator.ROOT, help="the addon's folder, with its libraries")
    options = parser.parse_args()
    addon = options.addon.resolve()
    if not (addon / "AbilityTimeline.toc").is_file() or not (addon / "Libs").is_dir():
        raise CannotRun(f"{addon} isn't the addon with its libraries.")

    started = time.monotonic()
    success = True
    if options.selftest:
        simulator.prepare(simulator.IMAGE)
        success = run_selftest(addon)
    else:
        run_checks = options.checks or not options.sim and not options.names
        run_tests = options.sim or bool(options.names) or not options.checks
        simulator.prepare(*[checks.LUACHECK, checks.SYSTEM] * run_checks, *[simulator.IMAGE] * run_tests)
        cases = find_cases(addon, options.names) if run_tests else []
        if options.names:
            unknown = [name for name in options.names if not any(matches(case, name) for case in cases)]
            if unknown:
                raise CannotRun(f"There is no test {', '.join(unknown)}.")
            cases = [case for case in cases if any(matches(case, name) for name in options.names)]
        if run_checks:
            success = checks.run(addon)
        if run_tests:
            success = run_cases(cases, addon, options.jobs) and success
    print(f"{'Passed' if success else 'FAILED'} in {time.monotonic() - started:.0f} s")
    return 0 if success else 1


def matches(case: Case, name: str) -> bool:
    return case.name == name or case.name.startswith(name + ":")


if __name__ == "__main__":
    try:
        sys.exit(main())
    except CannotRun as error:
        print(error, file=sys.stderr)
        sys.exit(2)
