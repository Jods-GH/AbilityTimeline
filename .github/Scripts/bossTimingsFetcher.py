"""Small, resumable WCL pilot for Retail Entombed Sentinels (3445), Mythic (5).

Authentication: https://www.warcraftlogs.com/api/docs
Schema: https://www.warcraftlogs.com/v2-api-docs/warcraft/report.doc.html
The JSON event/ranking payloads are not frozen contracts. Capture first, review,
then publish explicitly. No network access is needed when publishing a capture.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import logging
import math
import os
from pathlib import Path
import re
import statistics
import sys
import tempfile

import requests

ROOT = Path(__file__).resolve().parents[2]
from bossTimingsEditions import EDITIONS, report_matches

OUTPUT = ROOT / "Data/BossTimings/Retail.lua"
API = "https://www.warcraftlogs.com/api/v2/client"
TOKEN = "https://www.warcraftlogs.com/oauth/token"
RATE = "rateLimitData { limitPerHour pointsSpentThisHour pointsResetIn }"
PILOT = {"edition": "Retail", "zoneID": 53, "encounterID": 3445,
         "journalID": 2874, "difficultyID": 5, "difficulty": "mythic"}
log = logging.getLogger("boss-timings")
PERMISSION_NOTICE = (
    '-- This project has written permission from Warcraft Logs to aggregate and store this data.\n'
    '-- Other projects wishing to use this data should contact Warcraft Logs first\n'
    '-- and obtain their own permission.\n'
)


def write_json(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_suffix(path.suffix + ".tmp")
    temporary.write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    temporary.replace(path)


def external_path(value):
    path = Path(value).expanduser().resolve()
    if path == ROOT or ROOT in path.parents:
        raise ValueError("Capture/cache paths must be outside the addon repository")
    return path


class Client:
    def __init__(self, cache, max_requests, max_points, offline=False):
        self.cache = cache
        self.max_requests = max_requests
        self.max_points = max_points
        self.offline = offline
        self.requests = 0
        self.spent = 0.0
        self.previous = None
        self.token = None
        self.session = requests.Session()

    def query(self, body, variables, cache=True, convert=None):
        query = "query(" + body[0] + "){ " + RATE + " " + body[1] + " }" if body[0] else "{ " + RATE + " " + body[1] + " }"
        payload = {"query": query, "variables": variables}
        digest = hashlib.sha256(json.dumps(payload, sort_keys=True).encode()).hexdigest()
        path = self.cache / (digest + ".json")
        if cache and path.exists():
            return json.loads(path.read_text(encoding="utf-8"))
        if self.offline:
            raise ValueError("Offline cache miss; rerun online to finish the capture")
        if self.requests >= self.max_requests or self.spent >= self.max_points:
            raise ValueError("Pilot request/point stop threshold reached; cached pages are reusable")
        if not self.token:
            client_id, secret = os.environ.get("WCL_CLIENT_ID"), os.environ.get("WCL_CLIENT_SECRET")
            if not client_id or not secret:
                raise ValueError("Set WCL_CLIENT_ID and WCL_CLIENT_SECRET in the environment")
            response = self.session.post(TOKEN, auth=(client_id, secret),
                                         data={"grant_type": "client_credentials"}, timeout=60)
            response.raise_for_status()
            self.token = response.json()["access_token"]
        self.requests += 1
        response = self.session.post(API, json=payload,
                                     headers={"Authorization": "Bearer " + self.token}, timeout=90)
        response.raise_for_status()
        result = response.json()
        if result.get("errors"):
            raise ValueError("WCL GraphQL: " + "; ".join(e.get("message", "unknown error") for e in result["errors"]))
        data = result["data"]
        rate = data.pop("rateLimitData")
        current = rate["pointsSpentThisHour"]
        if self.previous is not None:
            self.spent += current - self.previous if current >= self.previous else current
        self.previous = current
        log.info("Requests: %d/%d; measured points since baseline: %.2f; hourly usage: %.2f/%d",
                 self.requests, self.max_requests, self.spent, current, rate["limitPerHour"])
        if convert:
            data = convert(data)
        if cache:
            write_json(path, data)
        if current >= rate["limitPerHour"]:
            raise ValueError("Hourly allowance exhausted; rerun after the WCL reset")
        return data


def report_ref(value):
    match = re.fullmatch(r"([A-Za-z0-9]+):(\d+)", value)
    if not match:
        raise ValueError("Reports must use CODE:FIGHT_ID")
    return match[1], int(match[2])


def discover(client, partition, page, samples, target=None, newer_than=None, killed_after=0, outdated=None):
    target = target or PILOT
    data = client.query(("$id:Int!,$partition:Int,$page:Int!,$difficulty:Int!,$size:Int",
        "worldData { encounter(id:$id) { id name journalID zone { id } "
        "fightRankings(size:$size,difficulty:$difficulty,partition:$partition,page:$page,metric:speed) } }"),
        {"id": target.get("rankingID", target["encounterID"]), "partition": partition, "page": page,
         "difficulty": target["difficultyID"], "size": target.get("size")})
    encounter = data["worldData"]["encounter"]
    # WCL returns journalID 0 for this encounter; the addon still uses journal 2874.
    # Zone catalogs can list 0 while the encounter query returns the real journal ID.
    # Classic encounter data has no journal IDs to compare.
    if (encounter["id"] != target.get("rankingID", target["encounterID"]) or encounter["zone"]["id"] != target["zoneID"]
            or target["journalID"] and encounter["journalID"] not in (0, target.get("rankingJournalID", target["journalID"]), target["journalID"])):
        raise ValueError("WCL encounter mapping does not match the pilot: "
                         f'id={encounter["id"]}, zoneID={encounter["zone"]["id"]}, '
                         f'journalID={encounter["journalID"]}')
    rankings = encounter["fightRankings"]
    if not isinstance(rankings, dict) or not isinstance(rankings.get("rankings"), list):
        raise ValueError("Unrecognized ranking JSON; inspect the cached response or pass --report CODE:ID")
    candidates, old = [], 0
    for rank in rankings["rankings"]:
        report = rank.get("report") or {}
        if newer_than and isinstance(report.get("startTime"), (int, float)) and report["startTime"] < newer_than:
            old += 1
            continue
        if isinstance(report.get("code"), str) and isinstance(report.get("fightID"), int):
            ref = report_ref(f'{report["code"]}:{report["fightID"]}')
            # Outdated kills are reported, so callers can tell them from the end of the rankings.
            if killed_after and rank["startTime"] < killed_after:
                outdated.append(ref)
            elif ref not in candidates:
                candidates.append(ref)
    if old:
        log.info("Ranking page %d: skipped %d kills from reports WCL has archived", page, old)
    if outdated:
        log.info("Ranking page %d: skipped %d kills from before the latest hotfix", page, len(outdated))
    # Spread the pilot across the requested page, rather than taking its first kills.
    if len(candidates) > samples:
        candidates = [candidates[round(i * (len(candidates) - 1) / max(samples - 1, 1))]
                      for i in range(samples)]
    return candidates


# Cast events name their source directly. Its type is Boss or NPC for enemies and the class for players.
NPC_SOURCES = ("Boss", "NPC")
PLAYER_SOURCES = ("DeathKnight", "DemonHunter", "Druid", "Evoker", "Hunter", "Mage", "Monk", "Paladin",
                  "Priest", "Rogue", "Shaman", "Warlock", "Warrior")
EVENT_FIELDS = ("timestamp", "type", "isMelee", "isFake", "sourceInstance", "sourceInstanceID")


def convert_casts(data):
    """Reduce a page of named cast events to IDs plus lists of its NPCs and spells.

    Runs before the page is cached: the raw events also name the players hit."""
    report = data["reportData"]["report"]
    page = report["events"]
    if not isinstance(page["data"], list):
        raise ValueError("Unrecognized event JSON")
    events, actors, abilities = [], {}, {}
    for event in page["data"]:
        source = event.get("source")
        # The environment has no NPC ID; mind-controlled players can be hostile casters.
        if not source or source["guid"] == 0 or source["type"] in PLAYER_SOURCES:
            continue
        # WCL cannot classify some NPCs. Only finished casts are timed, so their cast starts can be dropped.
        if source["type"] == "Unknown" and event["type"] == "begincast":
            continue
        if source["type"] not in NPC_SOURCES:
            raise ValueError(f'Unknown cast source type {source["type"]!r}')
        ability = event["ability"]
        actors[source["id"]] = {"id": source["id"], "gameID": source["guid"], "name": source.get("name") or "",
                                "type": "NPC", "subType": source["type"]}
        abilities[ability["guid"]] = {"gameID": ability["guid"], "name": ability.get("name")}
        events.append(dict({key: event[key] for key in EVENT_FIELDS if key in event},
                           sourceID=source["id"], abilityGameID=ability["guid"]))
    return {"reportData": {"report": {"revision": report["revision"], "events": {
        "data": events, "actors": list(actors.values()), "abilities": list(abilities.values()),
        "nextPageTimestamp": page["nextPageTimestamp"]}}}}


def capture_casts(client, code, fight_id, report, start, end):
    """Fetch the enemy casts of a time window and add their NPCs and spells to the report."""
    events, actors, abilities, cursor = [], {}, {}, start
    while True:
        # Names inside the events avoid the actor and ability lists of masterData, which cost a point per report.
        page = client.query(("$code:String!,$ids:[Int]!,$start:Float!,$end:Float!",
            "reportData { report(code:$code) { revision events(fightIDs:$ids,startTime:$start,endTime:$end,"
            "dataType:Casts,hostilityType:Enemies,limit:1000,useAbilityIDs:false,useActorIDs:false) "
            "{ data nextPageTimestamp } } }"),
            {"code": code, "ids": [fight_id], "start": cursor, "end": end}, convert=convert_casts)
        part = page["reportData"]["report"]
        if part["revision"] != report["revision"]:
            raise ValueError("Report revision changed; use a fresh cache directory or refresh this target")
        paginator = part["events"]
        events.extend(paginator["data"])
        actors.update((a["id"], a) for a in paginator["actors"])
        abilities.update((a["gameID"], a) for a in paginator["abilities"])
        next_time = paginator["nextPageTimestamp"]
        if next_time is None:
            break
        if next_time <= cursor or next_time > end:
            raise ValueError("Invalid event pagination cursor")
        cursor = next_time
    report["masterData"].update(actors=list(actors.values()), abilities=list(abilities.values()))
    return events


def version_query(game_version):
    """Any use of masterData costs a point, so callers pass the version once they know it."""
    return "masterData { gameVersion } " if game_version is None else ""


def apply_version(report, game_version):
    if report and game_version is not None:
        report["masterData"] = {"gameVersion": game_version}


def capture_fight(client, code, fight_id, target=None, game_version=None):
    target = target or PILOT
    data = client.query(("$code:String!,$ids:[Int]!",
        "reportData { report(code:$code) { code revision startTime visibility zone { id } "
        + version_query(game_version) +
        "phases { encounterID phases { id } } "
        "fights(fightIDs:$ids) { id encounterID difficulty size kill startTime endTime phaseTransitions { id startTime } } } }"),
        {"code": code, "ids": [fight_id]})
    report = data["reportData"]["report"]
    apply_version(report, game_version)
    if not report or report["visibility"] != "public":
        raise ValueError("The pilot only collects public reports")
    if not report_matches(report, target):
        raise ValueError("Report does not match the requested edition/zone")
    fights = report["fights"]
    if len(fights) != 1:
        raise ValueError("Requested fight was not returned")
    fight = fights[0]
    if fight["id"] != fight_id or fight["encounterID"] != target.get("fightEncounterID", target["encounterID"]) or fight["difficulty"] != target["difficultyID"] or not fight["kill"]:
        raise ValueError("Requested fight does not match the encounter/difficulty target")
    if target.get("size") and fight.get("size") != target["size"]:
        raise ValueError("Requested fight does not match raid size")
    events = capture_casts(client, code, fight_id, report, fight["startTime"], fight["endTime"])
    return {"report": report, "fight": fight, "events": events, "edition": target["edition"],
            "apiHost": EDITIONS[target["edition"]]["host"]}


def finite(value):
    if isinstance(value, bool) or not isinstance(value, (int, float)) or not math.isfinite(value):
        raise ValueError("Invalid numeric timing in capture")
    return value


# Caster filters from narrowest to widest; each includes the previous one.
ACTOR_FILTERS = ("boss", "boss-or-name", "all-enemies")


def casters(report, target, actor_filter):
    """WCL Boss NPCs; plus an NPC named like the encounter; plus every enemy NPC."""
    name = re.sub(r"\s+", " ", target.get("name", "")).strip().casefold()
    return {a["id"]: a for a in report["masterData"]["actors"] if a["type"] == "NPC" and (
        a.get("subType") == "Boss" or actor_filter == "all-enemies"
        or actor_filter == "boss-or-name" and name and re.sub(r"\s+", " ", a.get("name", "")).strip().casefold() == name)}


def normalize(sample, target=None, force_phase_one=False, actor_filter=None):
    target = target or PILOT
    fight, report = sample["fight"], sample["report"]
    if report["visibility"] != "public" or not report_matches(report, target):
        raise ValueError("Capture does not match the public edition/zone target")
    if fight["encounterID"] != target.get("fightEncounterID", target["encounterID"]) or fight["difficulty"] != target["difficultyID"] or not fight["kill"]:
        raise ValueError("Capture contains a fight outside the target")
    if target["edition"] != "Retail" and (sample.get("edition") != target["edition"]
            or sample.get("apiHost") != EDITIONS[target["edition"]]["host"]):
        raise ValueError("Capture is missing matching edition provenance")
    if target.get("size") and fight.get("size") != target["size"]:
        raise ValueError("Capture contains another raid size")
    start, end = finite(fight["startTime"]), finite(fight["endTime"])
    if end <= start:
        raise ValueError("Invalid fight duration")
    transitions = sorted(fight.get("phaseTransitions") or [], key=lambda p: p["startTime"])
    for i, phase in enumerate(transitions):
        boundary = finite(phase["startTime"])
        if not start <= boundary < end or i and boundary <= transitions[i - 1]["startTime"]:
            raise ValueError("Invalid phase boundary in capture")
    phase_fallback = force_phase_one or not transitions or transitions[0]["startTime"] != start
    if phase_fallback:
        transitions = [{"id": 1, "startTime": start}]
    stages = {}
    sequence = []
    for i, phase in enumerate(transitions):
        stage = i + 1
        phase_start = finite(phase["startTime"])
        phase_end = finite(transitions[i + 1]["startTime"]) if i + 1 < len(transitions) else end
        if not start <= phase_start < phase_end <= end:
            raise ValueError("Phase boundaries are outside the fight")
        sequence.append(stage)
        stages[stage] = {"start": phase_start, "end": phase_end, "duration": (phase_end - phase_start) / 1000,
                         "sourcePhaseID": phase["id"], "completed": i + 1 < len(transitions), "casts": []}
    abilities = {int(a["gameID"]): a["name"] for a in report["masterData"]["abilities"]}
    # Without a fixed filter, use the narrowest one that yields casts.
    for chosen in ([actor_filter] if actor_filter else ACTOR_FILTERS):
        actors = casters(report, target, chosen)
        for item in stages.values():
            item["casts"] = []
        seen = set()
        for event in sorted(sample["events"], key=lambda e: e["timestamp"]):
            if event["type"] != "cast" or event.get("isMelee") or event.get("isFake"):
                continue
            # This adapter deliberately fails closed when WCL changes its JSON shape.
            timestamp = finite(event["timestamp"])
            spell = finite(event["abilityGameID"])
            if spell != int(spell):
                raise ValueError("Invalid spell ID")
            spell = int(spell)
            actor = actors.get(event["sourceID"])
            if not actor or actor["gameID"] == 0 or spell <= 0:
                continue
            if spell not in abilities:
                raise ValueError("Cast spell is missing from report master data")
            key = (timestamp, event["sourceID"], event.get("sourceInstanceID"), spell)
            if key in seen:
                continue
            seen.add(key)
            for stage in sequence:
                item = stages[stage]
                if item["start"] <= timestamp < item["end"]:
                    npc_id = finite(actor["gameID"])
                    if npc_id <= 0 or npc_id != int(npc_id):
                        raise ValueError("Invalid NPC ID")
                    item["casts"].append({"spellId": spell, "npcId": int(npc_id),
                                          "name": abilities[spell] or str(spell), "time": (timestamp - item["start"]) / 1000})
                    break
        if any(s["casts"] for s in stages.values()):
            break
    else:
        raise ValueError(f"No usable {actor_filter or 'enemy'} NPC cast successes; inspect actor classifications and cached events")
    return {"stages": stages, "sequence": sequence, "duration": (end - start) / 1000,
            "phaseFallback": bool(phase_fallback), "actorFilter": chosen}


def aggregate(capture):
    target = capture.get("target", capture.get("pilot"))
    if not target or target.get("edition") not in EDITIONS or capture.get("schemaVersion") != 1:
        raise ValueError("Unsupported capture format or edition")
    if target.get("difficulty") not in ("normal", "heroic", "mythic") or any(
            type(target.get(key)) is not int or target[key] <= 0 for key in ("encounterID", "zoneID", "difficultyID")):
        raise ValueError("Invalid encounter/difficulty target")
    if len({s["report"]["masterData"]["gameVersion"] for s in capture["samples"]}) != 1:
        raise ValueError("Capture mixes game versions")
    if target["edition"] != "Retail" and len({s["fight"].get("size") for s in capture["samples"]}) != 1:
        raise ValueError("Capture mixes raid sizes; configure an explicit size")
    # Captures without a recorded filter predate the fallback and used boss actors only.
    actor_filter = capture.get("actorFilter", "boss")
    observations = [normalize(sample, target, actor_filter=actor_filter) for sample in capture["samples"]]
    phase_fallback = any(sample["phaseFallback"] for sample in observations)
    phase_ids = {}
    for sample in observations:
        for stage, item in sample["stages"].items():
            phase_ids.setdefault(stage, set()).add(item["sourcePhaseID"])
    phase_fallback = phase_fallback or any(len(ids) > 1 for ids in phase_ids.values())
    if phase_fallback:
        observations = [normalize(sample, target, force_phase_one=True, actor_filter=actor_filter) for sample in capture["samples"]]
    samples, signatures = [], set()
    for sample, normalized in zip(capture["samples"], observations):
        # Coalesce identical observations of the same pull from multiple uploads.
        absolute_start = sample["report"]["startTime"] + sample["fight"]["startTime"]
        signature = (round(absolute_start / 1000), round(normalized["duration"], 1))
        if signature not in signatures:
            signatures.add(signature)
            samples.append(normalized)
    if len(samples) < 3:
        raise ValueError("At least three distinct kills are required to publish the pilot")
    sequence = range(1, max(len(s["sequence"]) for s in samples) + 1)
    result = {"schemaVersion": 2, "source": "Warcraft Logs", "eventType": "cast", "actorFilter": actor_filter,
              "stageMode": "single-stage-fallback" if phase_fallback else "occurrence",
              "sampleCount": len(samples), "partition": capture.get("partition"),
              "captureDigest": hashlib.sha256(json.dumps(capture, sort_keys=True).encode()).hexdigest(), "stages": {}}
    for stage in sequence:
        reached = [sample["stages"][stage] for sample in samples if stage in sample["stages"]]
        if len({item["sourcePhaseID"] for item in reached}) != 1:
            raise ValueError(f"Different phase sequences at stage {stage} must not be aggregated")
        groups, names = {}, {}
        for item in reached:
            occurrences = {}
            for cast in item["casts"]:
                identity = (cast["npcId"], cast["spellId"])
                occurrences[identity] = occurrences.get(identity, 0) + 1
                key = identity + (occurrences[identity],)
                groups.setdefault(key, []).append(cast["time"])
                names[key] = cast["name"]
        casts = []
        for key, times in sorted(groups.items()):
            npc, spell, occurrence = key
            median = statistics.median(times)
            casts.append({"npcId": npc, "spellId": spell, "name": names[key], "occurrence": occurrence,
                          "time": median, "minTime": min(times), "maxTime": max(times),
                          "medianTime": median, "sampleCount": len(times)})
        casts.sort(key=lambda cast: (cast["time"], cast["npcId"], cast["spellId"], cast["occurrence"]))
        # A kill truncates the final stage; only transitions measure a completed stage duration.
        completed = [item["duration"] for item in reached if item["completed"]]
        duration = statistics.median(completed) if completed else max(item["duration"] for item in reached)
        duration = max(duration, max((cast["time"] for cast in casts), default=0))
        result["stages"][stage] = {"duration": duration, "sourcePhaseID": reached[0]["sourcePhaseID"],
                                   "sampleCount": len(reached), "completedSampleCount": len(completed), "casts": casts}
    return result


def lua(value):
    if value is None:
        return "nil"
    if isinstance(value, str):
        escaped = value.replace("\\", "\\\\").replace('"', '\\"')
        escaped = re.sub(r"[\x00-\x1f\x7f]", lambda m: "\\" + format(ord(m[0]), "03d"), escaped)
        return '"' + escaped + '"'
    if isinstance(value, (int, float)):
        return format(finite(value), ".6f").rstrip("0").rstrip(".") if isinstance(value, float) else str(value)
    if isinstance(value, list):
        return "{\n" + ",\n".join(lua(v) for v in value) + "\n}"
    if isinstance(value, dict):
        return "{\n" + ",\n".join("[" + lua(k) + "] = " + lua(v) for k, v in value.items()) + "\n}"
    raise ValueError("Unsupported generated value")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--samples", type=int, default=3)
    parser.add_argument("--report", action="append", default=[], help="Explicit CODE:FIGHT_ID; otherwise sample one rankings page")
    parser.add_argument("--partition", type=int, help="WCL content partition; choose explicitly for repeatable production collection")
    parser.add_argument("--page", type=int, default=1)
    parser.add_argument("--max-requests", type=int, default=20)
    parser.add_argument("--max-points", type=float, default=100, help="Stop threshold checked between requests; one request can exceed it")
    parser.add_argument("--cache", default=str(Path(tempfile.gettempdir()) / "AbilityTimeline-WCL/cache"))
    parser.add_argument("--capture", default=str(Path(tempfile.gettempdir()) / "AbilityTimeline-WCL/entombed-sentinels.json"))
    parser.add_argument("--offline", action="store_true", help="Use cached requests only")
    parser.add_argument("--publish", action="store_true", help="Publish the existing reviewed capture without network requests")
    parser.add_argument("--current", action="store_true", help="Collect current edition content with persistent budgets and checkpoints")
    args, remaining = parser.parse_known_args()
    if args.current:
        from bossTimingsCurrent import main as current_main
        return current_main([a for a in sys.argv[1:] if a != "--current"])
    if remaining:
        parser.error("unrecognized arguments: " + " ".join(remaining))
    if not 1 <= args.samples <= 100 or args.max_requests < 1 or not 0 < args.max_points < float("inf") or args.page < 1:
        raise ValueError("Invalid sample count, page or request budget")
    capture_path, cache_path = external_path(args.capture), external_path(args.cache)
    if args.publish:
        capture = json.loads(capture_path.read_text(encoding="utf-8"))
        dataset = aggregate(capture)
        text = PERMISSION_NOTICE + "-- Generated by bossTimingsFetcher.py; reviewed WCL cast-success observations.\nlocal appName, app = ...\nlocal private = app\nprivate.BossTimings = " + lua({3445: {"mythic": dataset}}) + "\n"
        temporary = OUTPUT.with_suffix(".lua.tmp")
        temporary.write_text(text, encoding="utf-8", newline="\n")
        temporary.replace(OUTPUT)
        log.info("Published %d kills to %s", dataset["sampleCount"], OUTPUT)
        return
    client = Client(cache_path, args.max_requests, args.max_points, args.offline)
    if not args.offline:
        client.query(("", ""), {}, cache=False)
    refs = [report_ref(ref) for ref in args.report] if args.report else discover(client, args.partition, args.page, args.samples)
    refs = list(dict.fromkeys(refs))[:args.samples]
    if len(refs) < args.samples:
        raise ValueError("Not enough accessible ranking references; use --report CODE:FIGHT_ID")
    samples = [capture_fight(client, code, fight) for code, fight in refs]
    capture = {"schemaVersion": 1, "pilot": PILOT, "partition": args.partition, "samples": samples}
    write_json(capture_path, capture)
    phases = sorted({p["id"] for s in samples for p in s["fight"].get("phaseTransitions") or []})
    log.info("Captured %d kills to %s; observed phase IDs: %s", len(samples), capture_path, phases)
    log.info("Review the capture, then rerun --publish. Each phase occurrence becomes the next stage. No addon data changed.")


class ActionsFormatter(logging.Formatter):
    """Prefix warnings/errors with GitHub workflow commands so they appear as run annotations."""
    def format(self, record):
        return {"WARNING": "::warning::", "ERROR": "::error::"}.get(record.levelname, "") + super().format(record)


if __name__ == "__main__":
    handler = logging.StreamHandler()
    handler.setFormatter((ActionsFormatter if os.environ.get("GITHUB_ACTIONS") else logging.Formatter)("%(levelname)s: %(message)s"))
    logging.basicConfig(level=logging.INFO, handlers=[handler])
    try:
        main()
    except (ValueError, KeyError, TypeError, OSError, requests.RequestException) as error:
        log.error("%s: %s", type(error).__name__, error, exc_info=True)
        sys.exit(1)
