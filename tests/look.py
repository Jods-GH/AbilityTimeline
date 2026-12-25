"""Takes pictures of AbilityTimeline's themes in wow-ui-sim, written to work/look. Needs Docker.

  python tests/look.py Classic Papercraft
  python tests/look.py WeatherRain --what windows --period Night
  python tests/look.py all --what alerts
  python tests/look.py Classic --client mists
"""

import argparse
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import downloads
import simulator
from simulator import CannotRun, Client

LOOK = simulator.WORK / "look"
SCENE = simulator.SUPPORT / "look.lua"
# scene: (made of copies next to each other, part of the 1600x1200 screen that is kept)
SCENES = {
    "timeline": {"timeline-vertical": (False, None), "timeline-horizontal": (False, None),
                 "timeline-tall": (False, None), "timeline-animation": (True, "1600x600+0+0")},
    "icons": {"icons": (True, "1600x600+0+0"), "icons-wide": (True, "1600x600+0+0")},
    "alerts": {"bigicon": (True, "1600x600+0+0"), "text": (True, "1600x600+0+0"), "countdown": (True, "1600x300+0+0")},
    "windows": {name: (False, "1160x700+220+250") for name in (
        "opening", "closing", "general", "theme", "options", "timelinepage", "spellicons", "bigicons", "highlights", "cooldown",
        "rules", "reminders", "profiles", "question", "picker", "editor", "import", "export", "tour")},
}
ENCOUNTER = "3176"
# the options the simulator needs for a client
CLIENTS = {"mists": [], "forever": ["--allow-ui-version-mismatch"]}


def find_game() -> Path | None:
    """The game this addon is installed in."""
    parents = simulator.ROOT.parents
    game = parents[3] if len(parents) > 3 else None
    return game if game and (game / ".build.info").is_file() and (game / "Data").is_dir() else None


def find_client(name: str, game: Path | None) -> Client:
    if not game:
        raise CannotRun(f"The simulator takes Blizzard's files for {name} from an installed game, and none is used.")
    simulator.prepare_clients()
    package = downloads.release_files("Osso/wow-ui-sim", f"wow-ui-sim-{{tag}}-{name}-linux-x86_64.tar.gz")
    cache = simulator.WORK / "tools" / f"cache-{name}"
    cache.mkdir(parents=True, exist_ok=True)
    print(f"{package.name}, the first run takes a few minutes", flush=True)
    return Client(package / package.name, cache, CLIENTS[name])


def take(theme: str, scene: str, period: str | None, game: Path | None, client: Client | None, addon: Path) -> tuple[Path, list[str]]:
    copies, crop = next(scenes[scene] for scenes in SCENES.values() if scene in scenes)
    args = {"theme": theme, "scene": scene, "encounter": ENCOUNTER}
    if copies:
        args["copies"] = "true"
    if period:
        args["period"] = period
    name = "-".join(filter(None, (client and client.cache.name.removeprefix("cache-"), theme, period, scene)))
    picture = simulator.WORK / "sim" / f"look-{name}.png"
    picture.unlink(missing_ok=True)
    command = ["screenshot", "--png", *(["--crop", crop] if crop else []), "-o", f"/out/{picture.name}"]
    addons = simulator.theme_addons(theme)
    result = simulator.run(f"look-{name}", simulator.with_support(SCENE, args), command, addon=addon, addons=addons,
                           game=game, client=client)
    # each is printed a second time as "Lua error: Lua Error: ..."
    errors = [line for line in result.output.splitlines() if line.startswith("Lua error: ")
              and not line.startswith("Lua error: Lua Error: Interface") and not line.startswith("Lua error: Lua Error: [")]
    finished = any("AT-LOOK finished" in error for error in errors)
    errors = [error for error in errors if "AT-LOOK finished" not in error]
    if addons or client:
        errors = [error for error in errors if simulator.is_ours(error)]
    if not finished:
        errors.append(result.reason or "the scene stopped early, the picture isn't complete")
    if not picture.is_file():
        return picture, errors or [result.reason or "no picture was written"]
    target = LOOK / f"{name}.png"
    picture.replace(target)
    return target, errors


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("themes", nargs="+", help="theme keys, or all")
    parser.add_argument("--what", nargs="+", metavar="WHAT", default=["all"],
                        choices=[*SCENES, *(scene for group in SCENES.values() for scene in group), "all"],
                        help=f"{', '.join(SCENES)}, one of their scenes or all")
    parser.add_argument("--period", choices=["Morning", "Midday", "Evening", "Night"], help="time of day of weather themes")
    parser.add_argument("--client", choices=["retail", *CLIENTS], default="retail", help="the game client to simulate")
    parser.add_argument("--no-game", action="store_true", help="without the installed game's icons and fonts")
    parser.add_argument("--jobs", type=int, default=1,
                        help="simulators running at once, they often hang forever with more than one")
    parser.add_argument("--addon", type=Path, default=simulator.ROOT, help="the addon's folder, with its libraries")
    options = parser.parse_args()
    addon = options.addon.resolve()
    simulator.prepare(simulator.IMAGE)
    game = None if options.no_game else find_game()
    if not game:
        print("No installed game is used: Blizzard's icons are missing in these pictures.")

    client = find_client(options.client, game) if options.client != "retail" else None
    keys = [theme.key for theme in simulator.themes(addon, game=game if client else None, client=client) if theme.available or theme.key in options.themes]
    unknown = [key for key in options.themes if key != "all" and key not in keys]
    if unknown:
        raise CannotRun(f"There is no theme {', '.join(unknown)}. There are: {', '.join(keys)}")
    themes = keys if "all" in options.themes else options.themes
    for theme in themes:
        if theme in simulator.ADDON_THEMES and not simulator.theme_addons(theme):
            raise CannotRun(f"{theme} needs its addon, which isn't installed. Check this theme in game.")

    LOOK.mkdir(parents=True, exist_ok=True)
    scenes = [scene for what, group in SCENES.items() for scene in group
              if {what, scene, "all"} & set(options.what)]
    jobs = [(theme, scene) for theme in themes for scene in scenes]
    success = True
    with ThreadPoolExecutor(options.jobs) as pool:
        for picture, errors in pool.map(lambda job: take(*job, options.period, game, client, addon), jobs):
            success = success and not errors
            print(f"{picture}{'' if not errors else '  WITH ERRORS'}", flush=True)
            for error in errors[:5]:
                print(f"    {error[:300]}")
    return 0 if success else 1


if __name__ == "__main__":
    try:
        sys.exit(main())
    except CannotRun as error:
        print(error, file=sys.stderr)
        sys.exit(2)
