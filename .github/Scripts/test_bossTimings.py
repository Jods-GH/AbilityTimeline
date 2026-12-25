"""Offline synthetic contracts; these are not captured WCL fixtures."""
import copy
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

import bossTimingsFetcher as fetcher


def sample(offset=0, cast_time=11000):
    fight = {"id": 1, "encounterID": 3445, "difficulty": 5, "kill": True,
             "startTime": 1000, "endTime": 61000, "phaseTransitions": [{"id": 1, "startTime": 1000}]}
    report = {"code": "synthetic", "startTime": 1000000 + offset, "revision": 1,
              "visibility": "public", "zone": {"id": 53}, "fights": [fight],
              "masterData": {"gameVersion": 1,
                             "actors": [{"id": 2, "gameID": 999, "type": "NPC", "subType": "Boss", "name": "Synthetic NPC"}],
                             "abilities": [{"gameID": 123, "name": "Synthetic spell"}]}}
    events = [{"timestamp": cast_time - 2000, "type": "begincast", "sourceID": 2, "abilityGameID": 123},
              {"timestamp": cast_time, "type": "cast", "sourceID": 2, "abilityGameID": 123}]
    return {"fight": fight, "report": report, "events": events}


def capture():
    return {"schemaVersion": 1, "pilot": fetcher.PILOT.copy(), "partition": 1,
            "samples": [sample(0, 11000), sample(100000, 12000), sample(200000, 13000)]}


class CollectorTests(unittest.TestCase):
    def test_discovery_accepts_unset_wcl_journal_but_rejects_conflicts(self):
        # Encounter metadata matches the pilot's cached WCL response; report ref is synthetic.
        encounter = {"id": 3445, "name": "Entombed Sentinels", "journalID": 0,
                     "zone": {"id": 53}, "fightRankings": {
                         "rankings": [{"report": {"code": "synthetic", "fightID": 1}}]}}
        class CachedClient:
            def query(self, body, variables):
                return {"worldData": {"encounter": encounter}}
        client = CachedClient()
        for journal_id in (0, 2874):
            encounter["journalID"] = journal_id
            self.assertEqual(fetcher.discover(client, None, 1, 1), [("synthetic", 1)])
        for field, value in (("journalID", 123), ("id", 123), ("zone", {"id": 123})):
            encounter["journalID"] = 0
            original = encounter[field]
            encounter[field] = value
            with self.subTest(field=field), self.assertRaisesRegex(ValueError, "id=.*zoneID=.*journalID="):
                fetcher.discover(client, None, 1, 1)
            encounter[field] = original

    def test_report_from_another_main_zone_is_accepted(self):
        item = sample()
        item["report"]["zone"] = {"id": 46}
        self.assertEqual(len(fetcher.normalize(item)["stages"][1]["casts"]), 1)
        item["report"]["masterData"]["gameVersion"] = 4
        self.assertTrue(fetcher.report_matches(item["report"], dict(fetcher.PILOT, edition="Wrath")))
        item["fight"]["encounterID"] = 3306
        with self.assertRaises(ValueError):
            fetcher.normalize(item)

    def test_discovery_skips_kills_from_archived_reports(self):
        encounter = {"id": 3445, "name": "Entombed Sentinels", "journalID": 0,
                     "zone": {"id": 53}, "fightRankings": {"rankings": [
                         {"report": {"code": "old", "fightID": 1, "startTime": 1000}},
                         {"report": {"code": "new", "fightID": 2, "startTime": 5000}}]}}
        class CachedClient:
            def query(self, body, variables):
                return {"worldData": {"encounter": encounter}}
        self.assertEqual(fetcher.discover(CachedClient(), None, 1, 2, newer_than=2000), [("new", 2)])
        self.assertEqual(len(fetcher.discover(CachedClient(), None, 1, 2)), 2)

    def test_discovery_skips_and_reports_kills_before_the_hotfix(self):
        encounter = {"id": 3445, "name": "Entombed Sentinels", "journalID": 0,
                     "zone": {"id": 53}, "fightRankings": {"rankings": [
                         {"startTime": 1999, "report": {"code": "before", "fightID": 1, "startTime": 1000}},
                         {"startTime": 2000, "report": {"code": "after", "fightID": 2, "startTime": 1000}}]}}
        class CachedClient:
            def query(self, body, variables):
                return {"worldData": {"encounter": encounter}}
        outdated = []
        self.assertEqual(fetcher.discover(CachedClient(), None, 1, 2, killed_after=2000, outdated=outdated), [("after", 2)])
        self.assertEqual(outdated, [("before", 1)])

    def test_discovery_accepts_addon_journal_when_catalog_lists_zero(self):
        encounter = {"id": 3306, "name": "Chimaerus", "journalID": 2795, "zone": {"id": 46},
                     "fightRankings": {"rankings": [{"report": {"code": "synthetic", "fightID": 1}}]}}
        class CachedClient:
            def query(self, body, variables):
                return {"worldData": {"encounter": encounter}}
        target = dict(fetcher.PILOT, encounterID=3306, rankingID=3306, zoneID=46, journalID=2795, rankingJournalID=0)
        self.assertEqual(fetcher.discover(CachedClient(), None, 1, 1, target), [("synthetic", 1)])

    def test_discovery_skips_journal_check_when_addon_has_none(self):
        encounter = {"id": 1409, "name": "Protectors of the Endless", "journalID": 683, "zone": {"id": 1040},
                     "fightRankings": {"rankings": [{"report": {"code": "synthetic", "fightID": 1}}]}}
        class CachedClient:
            def query(self, body, variables):
                return {"worldData": {"encounter": encounter}}
        target = dict(fetcher.PILOT, edition="Mists", encounterID=1409, rankingID=1409, zoneID=1040, journalID=0, rankingJournalID=0)
        self.assertEqual(fetcher.discover(CachedClient(), None, 1, 1, target), [("synthetic", 1)])
        with self.assertRaises(ValueError):
            fetcher.discover(CachedClient(), None, 1, 1, dict(target, zoneID=1038))

    def test_aggregate_keeps_observed_sequence_and_range(self):
        result = fetcher.aggregate(capture())
        cast = result["stages"][1]["casts"][0]
        self.assertEqual((cast["time"], cast["minTime"], cast["maxTime"]), (11, 10, 12))
        # the time already is the median, a ninth field would double the size of every cast in the game's memory
        self.assertNotIn("medianTime", cast)
        self.assertEqual(cast["sampleCount"], 3)
        self.assertEqual(result["stages"][1]["duration"], 60)

    def test_duplicate_pages_do_not_duplicate_casts(self):
        item = sample()
        item["events"].append(copy.deepcopy(item["events"][-1]))
        self.assertEqual(len(fetcher.normalize(item)["stages"][1]["casts"]), 1)

    def test_duplicate_uploads_do_not_inflate_sample_count(self):
        data = capture()
        data["samples"].append(copy.deepcopy(data["samples"][0]))
        self.assertEqual(fetcher.aggregate(data)["sampleCount"], 3)

    def test_repeated_phases_become_sequential_stages(self):
        item = sample(cast_time=51000)
        item["fight"]["phaseTransitions"] += [{"id": 2, "startTime": 31000}, {"id": 1, "startTime": 41000}]
        result = fetcher.normalize(item)
        self.assertEqual(result["sequence"], [1, 2, 3])
        self.assertEqual(result["stages"][3]["sourcePhaseID"], 1)
        self.assertEqual(result["stages"][3]["casts"][0]["time"], 10)

    def test_environment_is_not_a_boss_cast(self):
        item = sample()
        item["report"]["masterData"]["actors"].append({"id": -1, "gameID": 0, "type": "NPC", "name": "Environment"})
        item["events"].append({"type": "cast", "timestamp": 15000, "sourceID": -1, "abilityGameID": 145629})
        self.assertEqual(len(fetcher.normalize(item)["stages"][1]["casts"]), 1)

    def test_only_boss_actors_contribute_even_when_trash_uses_same_spell(self):
        item = sample()
        item["report"]["masterData"]["actors"] += [
            {"id": 3, "gameID": 1000, "type": "NPC", "subType": "NPC"},
            {"id": 4, "gameID": 1001, "type": "NPC", "subType": "Boss"},
        ]
        item["events"] += [
            {"type": "cast", "timestamp": 12000, "sourceID": 3, "abilityGameID": 123},
            {"type": "cast", "timestamp": 13000, "sourceID": 4, "abilityGameID": 123},
        ]
        casts = fetcher.normalize(item)["stages"][1]["casts"]
        self.assertEqual([cast["npcId"] for cast in casts], [999, 1001])

    def test_fixed_boss_filter_does_not_include_other_enemies(self):
        item = sample()
        del item["report"]["masterData"]["actors"][0]["subType"]
        with self.assertRaisesRegex(ValueError, "boss NPC"):
            fetcher.normalize(item, actor_filter="boss")

    def test_caster_fallback_prefers_name_match_over_all_enemies(self):
        item = sample()
        actors = item["report"]["masterData"]["actors"]
        actors[0].update(subType="NPC", name="Galvazzt")
        actors.append({"id": 3, "gameID": 1000, "type": "NPC", "subType": "NPC", "name": "Storm Adept"})
        item["events"].append({"type": "cast", "timestamp": 12000, "sourceID": 3, "abilityGameID": 123})
        target = dict(fetcher.PILOT, name="Galvazzt")
        named = fetcher.normalize(item, target)
        self.assertEqual((named["actorFilter"], [c["npcId"] for c in named["stages"][1]["casts"]]), ("boss-or-name", [999]))
        everyone = fetcher.normalize(item, dict(target, name="Avatar of Sethraliss"))
        self.assertEqual((everyone["actorFilter"], [c["npcId"] for c in everyone["stages"][1]["casts"]]), ("all-enemies", [999, 1000]))
        self.assertEqual(fetcher.normalize(sample())["actorFilter"], "boss")

    def test_aggregate_uses_capture_filter_and_old_captures_stay_boss_only(self):
        raw = capture()
        self.assertEqual(fetcher.aggregate(raw)["actorFilter"], "boss")
        for item in raw["samples"]:
            del item["report"]["masterData"]["actors"][0]["subType"]
        with self.assertRaises(ValueError):
            fetcher.aggregate(raw)
        raw["actorFilter"] = "all-enemies"
        self.assertEqual(fetcher.aggregate(raw)["actorFilter"], "all-enemies")

    def test_missing_phase_evidence_uses_stage_one(self):
        item = sample()
        item["fight"]["phaseTransitions"] = []
        result = fetcher.normalize(item)
        self.assertEqual(result["sequence"], [1])
        self.assertTrue(result["phaseFallback"])

    def test_mixed_phase_coverage_uses_pull_relative_times_for_every_sample(self):
        data = capture()
        data["samples"][0]["fight"]["phaseTransitions"] = []
        for item in data["samples"][1:]:
            item["fight"]["phaseTransitions"].append({"id": 2, "startTime": 31000})
            item["events"].append({"type": "cast", "timestamp": 41000, "sourceID": 2, "abilityGameID": 123})
        result = fetcher.aggregate(data)
        self.assertEqual(result["stageMode"], "single-stage-fallback")
        self.assertEqual(list(result["stages"]), [1])
        self.assertEqual(result["stages"][1]["casts"][1]["time"], 40)

    def test_invalid_phase_times_are_not_hidden_by_fallback(self):
        item = sample()
        item["fight"]["phaseTransitions"] = [{"id": 1, "startTime": -1}]
        with self.assertRaisesRegex(ValueError, "Invalid phase"):
            fetcher.normalize(item)

    def test_stage_relative_times(self):
        item = sample(cast_time=41000)
        item["fight"]["phaseTransitions"].append({"id": 2, "startTime": 31000})
        result = fetcher.normalize(item)
        self.assertEqual(result["stages"][2]["casts"][0]["time"], 10)
        self.assertEqual(result["stages"][1]["duration"], 30)

    def test_wrong_difficulty_and_small_samples_fail(self):
        data = capture()
        data["samples"][0]["fight"]["difficulty"] = 4
        with self.assertRaises(ValueError):
            fetcher.aggregate(data)
        data = capture()
        data["samples"] = data["samples"][:2]
        with self.assertRaisesRegex(ValueError, "three"):
            fetcher.aggregate(data)

    def test_early_kill_does_not_remove_later_stages(self):
        data = capture()
        # Two kills end in stage 1; the third reaches stages 2 and 3.
        last = data["samples"][2]
        last["fight"]["phaseTransitions"] += [{"id": 2, "startTime": 31000}, {"id": 1, "startTime": 41000}]
        last["events"].append({"type": "cast", "timestamp": 51000, "sourceID": 2, "abilityGameID": 123})
        result = fetcher.aggregate(data)
        self.assertEqual(list(result["stages"]), [1, 2, 3])
        self.assertEqual(result["stages"][1]["sampleCount"], 3)
        self.assertEqual(result["stages"][1]["completedSampleCount"], 1)
        self.assertEqual(result["stages"][1]["duration"], 30)
        self.assertEqual(result["stages"][3]["sampleCount"], 1)
        self.assertEqual(result["stages"][3]["casts"][0]["time"], 10)
        self.assertEqual(result["stages"][3]["casts"][0]["sampleCount"], 1)

    def test_conflicting_phase_sequences_use_explicit_single_stage_fallback(self):
        data = capture()
        data["samples"][0]["fight"]["phaseTransitions"][0]["id"] = 2
        result = fetcher.aggregate(data)
        self.assertEqual(result["stageMode"], "single-stage-fallback")
        self.assertEqual(list(result["stages"]), [1])

    def test_late_casts_survive_shorter_kills(self):
        data = capture()
        data["samples"][2]["events"].append({"type": "cast", "timestamp": 51000, "sourceID": 2, "abilityGameID": 123})
        result = fetcher.aggregate(data)
        late = result["stages"][1]["casts"][1]
        self.assertEqual((late["occurrence"], late["time"], late["sampleCount"]), (2, 50, 1))

    def test_invalid_event_schema_fails_closed(self):
        item = sample()
        del item["events"][-1]["abilityGameID"]
        with self.assertRaises(KeyError):
            fetcher.normalize(item)

    def test_empty_page_still_follows_cursor(self):
        item = sample()
        source, ability = {"id": 2, "guid": 999, "type": "Boss", "name": "NPC"}, {"guid": 123, "name": "Spell"}
        named = [{"timestamp": e["timestamp"], "type": e["type"], "source": source, "ability": ability} for e in item["events"]]
        class FakeClient:
            def __init__(self):
                self.calls = []
            def query(self, body, variables, convert=None):
                self.calls.append(variables)
                if len(self.calls) == 1:
                    report = item["report"]
                else:
                    report = {"revision": 1, "events": {"data": [] if len(self.calls) == 2 else named,
                              "nextPageTimestamp": 10000 if len(self.calls) == 2 else None}}
                data = {"reportData": {"report": report}}
                return convert(data) if convert else data
        client = FakeClient()
        result = fetcher.capture_fight(client, "synthetic", 1)
        self.assertEqual(len(client.calls), 3)
        self.assertEqual(client.calls[-1]["start"], 10000)
        self.assertEqual(result["events"], item["events"])

    def test_offline_and_request_budget_prevent_network(self):
        with tempfile.TemporaryDirectory() as folder:
            client = fetcher.Client(Path(folder), 0, 100)
            with self.assertRaisesRegex(ValueError, "threshold"):
                client.query(("", ""), {})
            client = fetcher.Client(Path(folder), 20, 100, offline=True)
            with self.assertRaisesRegex(ValueError, "cache miss"):
                client.query(("", ""), {})

    def test_cache_must_be_outside_addon(self):
        with self.assertRaises(ValueError):
            fetcher.external_path(fetcher.ROOT / "tools/cache")

    def test_failed_publish_keeps_previous_file(self):
        with tempfile.TemporaryDirectory() as folder:
            directory = Path(folder)
            output = directory / "Retail.lua"
            output.write_text("previous dataset", encoding="utf-8")
            data = capture()
            data["samples"] = data["samples"][:1]
            fetcher.write_json(directory / "capture.json", data)
            fetcher.write_json(directory / "phases.json", {"1": 1})
            args = ["collector", "--publish", "--capture", str(directory / "capture.json")]
            with patch.object(fetcher, "OUTPUT", output), patch("sys.argv", args):
                with self.assertRaises(ValueError):
                    fetcher.main()
            self.assertEqual(output.read_text(encoding="utf-8"), "previous dataset")

    def test_lua_output_round_trip(self):
        from lupa.lua51 import LuaRuntime
        result = fetcher.aggregate(capture())
        decoded = LuaRuntime().execute("return " + fetcher.lua(result))
        self.assertEqual(decoded["stages"][1]["casts"][1]["spellId"], 123)
        special = 'Quote" slash\\ newline\n nul\0 followed by 1'
        self.assertEqual(LuaRuntime().execute("return " + fetcher.lua(special)), special)


if __name__ == "__main__":
    unittest.main()
