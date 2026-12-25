"""Casts with names inside the events: conversion, privacy, game version and dungeon dates."""
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import Mock, patch

import bossTimingsCurrent as current
import bossTimingsFetcher as core
from test_bossTimings import sample
from test_bossTimingsCurrent import args, encounter, response

PLAYER = 'Secretplayer'


def named(item):
    """The same kill as WCL sends it with useActorIDs and useAbilityIDs off."""
    actors = {a['id']: a for a in item['report']['masterData']['actors']}
    abilities = {a['gameID']: a for a in item['report']['masterData']['abilities']}
    player = {'name': PLAYER, 'id': 7, 'guid': 98717481, 'type': 'Druid', 'server': 'Secretserver', 'region': 'EU'}
    events = []
    for event in item['events']:
        actor, ability = actors[event['sourceID']], abilities[event['abilityGameID']]
        converted = {k: v for k, v in event.items() if k not in ('sourceID', 'abilityGameID')}
        events.append(dict(converted, target=player, fight=1,
                           source={'name': actor['name'], 'id': actor['id'], 'guid': actor['gameID'], 'type': actor['subType'], 'icon': 'x'},
                           ability={'name': ability['name'], 'guid': ability['gameID'], 'type': 1, 'abilityIcon': 'x'}))
    # A mind-controlled player, a cast without source and the environment.
    events.append({'timestamp': 15000, 'type': 'cast', 'source': player, 'ability': {'name': 'Moonfire', 'guid': 8921}})
    events.append({'timestamp': 15000, 'type': 'cast', 'target': player, 'ability': {'name': 'Unknown', 'guid': 1}})
    events.append({'timestamp': 15000, 'type': 'cast', 'ability': {'name': 'Lava', 'guid': 145629},
                   'source': {'name': 'Environment', 'id': -1, 'guid': 0, 'type': 'NPC'}})
    return events


def rich_sample(offset=0):
    item = sample(offset)
    master = item['report']['masterData']
    master['actors'].append({'id': 3, 'gameID': 1000, 'type': 'NPC', 'subType': 'NPC', 'name': 'Storm Adept'})
    master['abilities'].append({'gameID': 456, 'name': 'Storm'})
    item['events'] += [{'timestamp': 12000, 'type': 'cast', 'sourceID': 3, 'sourceInstance': 2, 'abilityGameID': 456},
                       {'timestamp': 13000, 'type': 'cast', 'sourceID': 3, 'abilityGameID': 456, 'isMelee': True},
                       {'timestamp': 14000, 'type': 'cast', 'sourceID': 2, 'abilityGameID': 456, 'isFake': True}]
    return item


class FakeWcl:
    """Answers BudgetClient's HTTP requests for one kill and records the queries."""
    def __init__(self, item, pages=None):
        self.item, self.queries = item, []
        self.pages = pages or [named(item)]

    def post(self, url, json=None, **_):
        query = json['query']
        self.queries.append(query)
        reply = response()
        data = reply.json.return_value['data']
        if 'events(' in query:
            page = [q for q in self.queries if 'events(' in q]
            index = (len(page) - 1) % len(self.pages)
            data['reportData'] = {'report': {'revision': 1, 'events': {'data': self.pages[index],
                'nextPageTimestamp': 20000 + index if index + 1 < len(self.pages) else None}}}
        elif 'fights(' in query:
            report = {k: v for k, v in self.item['report'].items() if k != 'masterData'}
            if 'masterData' in query:
                report['masterData'] = {'gameVersion': self.item['report']['masterData']['gameVersion']}
            data['reportData'] = {'report': report}
        return reply

    def count(self, text):
        return sum(text in query for query in self.queries)


def dungeon_sample():
    item = rich_sample()
    item['report']['fights'] = [{'id': 8, 'encounterID': 999, 'difficulty': 10, 'kill': True, 'startTime': 0, 'endTime': 90000,
                                 'keystoneLevel': 12, 'phaseTransitions': [], 'dungeonPulls': [
                                     {'id': 2, 'encounterID': 3445, 'kill': True, 'startTime': 1000, 'endTime': 61000}]}]
    return item


class NamedEventTests(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.folder = Path(folder.name)
        sleep = patch.object(current.time, 'sleep')
        sleep.start()
        self.addCleanup(sleep.stop)

    def client(self, wcl):
        client = current.BudgetClient(self.folder, args(max_points=10**6, max_requests=1000, reserve_points=0))
        client.token, client.session = 'synthetic', wcl
        return client

    def files(self):
        return ''.join(p.read_text(encoding='utf-8') for p in self.folder.rglob('*.json'))

    def test_named_events_normalize_like_the_old_format(self):
        item = rich_sample()
        result = core.capture_fight(self.client(FakeWcl(item)), 'synthetic', 1)
        for actor_filter in (None,) + core.ACTOR_FILTERS:
            target = dict(core.PILOT, name='Storm Adept')
            self.assertEqual(core.normalize(result, target, actor_filter=actor_filter),
                             core.normalize(item, target, actor_filter=actor_filter))
        everyone = core.normalize(result, actor_filter='all-enemies')
        self.assertEqual([c['npcId'] for c in everyone['stages'][1]['casts']], [999, 1000])
        self.assertIn(2, [e.get('sourceInstance') for e in result['events']])

    def test_actors_and_spells_of_all_pages_are_kept(self):
        item = rich_sample()
        events = named(item)
        result = core.capture_fight(self.client(FakeWcl(item, [events[:2], events[2:]])), 'synthetic', 1)
        master = result['report']['masterData']
        self.assertEqual(sorted(a['gameID'] for a in master['actors']), [999, 1000])
        self.assertEqual(sorted(a['gameID'] for a in master['abilities']), [123, 456])
        self.assertEqual(core.normalize(result, actor_filter='all-enemies'), core.normalize(item, actor_filter='all-enemies'))

    def test_no_player_reaches_the_cache_or_the_sample(self):
        client = self.client(FakeWcl(rich_sample()))
        result = core.capture_fight(client, 'synthetic', 1)
        text = self.files() + json.dumps(result)
        self.assertIn('Storm Adept', text)
        for secret in (PLAYER, 'Secretserver', '98717481', 'target', 'Moonfire'):
            self.assertNotIn(secret, text)

    def test_converted_casts_are_reused_after_an_interruption(self):
        wcl = FakeWcl(rich_sample())
        first = core.capture_fight(self.client(wcl), 'synthetic', 1)
        requests = len(wcl.queries)
        self.assertEqual(core.capture_fight(self.client(wcl), 'synthetic', 1), first)
        self.assertEqual(len(wcl.queries), requests)

    def test_unknown_source_types_raise(self):
        item = rich_sample()
        events = named(item)
        events[0]['source']['type'] = 'Pet'
        with self.assertRaisesRegex(ValueError, 'source type.*Pet'):
            core.capture_fight(self.client(FakeWcl(item, [events])), 'synthetic', 1)
        self.assertNotIn(PLAYER, self.files())

    def test_casts_started_by_unclassified_npcs_do_not_reject_the_kill(self):
        item = rich_sample()
        events = named(item)
        tear = {'name': 'Dark Tear', 'id': 9, 'guid': 249478, 'type': 'Unknown', 'icon': 'x'}
        events.append({'timestamp': 15000, 'type': 'begincast', 'source': tear, 'ability': {'name': 'Void Rupture', 'guid': 1261249}})
        result = core.capture_fight(self.client(FakeWcl(item, [events])), 'synthetic', 1)
        for actor_filter in core.ACTOR_FILTERS:
            target = dict(core.PILOT, name='Storm Adept')
            self.assertEqual(core.normalize(result, target, actor_filter=actor_filter),
                             core.normalize(item, target, actor_filter=actor_filter))

    def test_finished_casts_of_unclassified_sources_raise(self):
        item = rich_sample()
        events = named(item)
        events.append({'timestamp': 15000, 'type': 'cast', 'ability': {'name': 'Moonfire', 'guid': 8921},
                       'source': {'name': PLAYER, 'id': 9, 'guid': 98717481, 'type': 'Unknown'}})
        with self.assertRaisesRegex(ValueError, 'source type.*Unknown'):
            core.capture_fight(self.client(FakeWcl(item, [events])), 'synthetic', 1)
        self.assertNotIn(PLAYER, self.files())

    def test_the_pilot_client_converts_before_caching(self):
        client = core.Client(self.folder / 'cache', 10, 100)
        client.token, client.session = 'synthetic', FakeWcl(rich_sample())
        core.capture_fight(client, 'synthetic', 1)
        self.assertIn('Storm Adept', self.files())
        self.assertNotIn(PLAYER, self.files())

    def test_dungeon_kills_use_named_events(self):
        item = dungeon_sample()
        target = dict(encounter(), dungeon=True, rankingID=999, difficultyID=10)
        wcl = FakeWcl(item)
        result = current.capture_target(self.client(wcl), 'synthetic', 8, target)
        self.assertEqual([c['spellId'] for c in core.normalize(result, target)['stages'][1]['casts']], [123])
        self.assertEqual((wcl.count('actors('), wcl.count('useActorIDs:false')), (0, 1))

    def test_outdated_dungeon_kill_requests_no_casts(self):
        target = dict(encounter(), dungeon=True, rankingID=999, difficultyID=10, partition=1)
        kill_time = 1000000 + 1000
        for cutoff_day, casts in ((kill_time // 1000 - 86400 + 1, 0), (kill_time // 1000 - 86400, 1)):
            wcl = FakeWcl(dungeon_sample())
            job = {'version': 'v', 'cacheGeneration': 'g', 'refs': [['synthetic', 8]]}
            with self.subTest(casts=casts), tempfile.TemporaryDirectory() as folder, patch.object(core, 'discover', return_value=[]):
                self.folder = Path(folder)
                current.collect_target(self.client(wcl), target, job, self.folder, 3, 1, {'date': cutoff_day})
            self.assertEqual((wcl.count('events('), len(job['samples'])), (casts, casts))
            if not casts:
                self.assertIn('hotfix', job['rejected'][0]['reason'])

    def collect(self, wcl, job, wanted):
        wcl.pages = [named(wcl.item)]
        original = wcl.post
        def post(url, json=None, **kwargs):
            # Each requested report is another kill, 100 seconds after the previous one.
            if 'fights(' in json['query']:
                wcl.item['report']['startTime'] += 100000
            return original(url, json=json, **kwargs)
        client = self.client(Mock(post=post))
        with patch.object(core, 'discover', return_value=[]):
            current.collect_target(client, dict(encounter(), partition=1), job, self.folder, wanted, 1, {})

    def test_game_version_is_requested_for_the_first_kill_only(self):
        wcl = FakeWcl(rich_sample())
        job = {'version': 'v', 'cacheGeneration': 'g', 'refs': [[f'code{i}', 1] for i in range(4)]}
        self.collect(wcl, job, 3)
        self.assertEqual((job['status'], job['gameVersion'], wcl.count('masterData')), ('complete', 1, 1))
        # Resume from the stored checkpoint.
        job = current.read_json(self.folder / 'job.json')
        self.assertEqual(job['gameVersion'], 1)
        self.collect(wcl, job, 4)
        self.assertEqual((len(job['samples']), wcl.count('masterData')), (4, 1))
        kills = [current.read_json(self.folder / name) for name in job['samples']]
        self.assertEqual({k['report']['masterData']['gameVersion'] for k in kills}, {1})

    def test_rejected_kill_does_not_store_its_game_version(self):
        wcl = FakeWcl(rich_sample())
        wcl.item['report']['masterData']['gameVersion'] = 3
        job = {'version': 'v', 'cacheGeneration': 'g', 'refs': [['a', 1], ['b', 1]]}
        self.collect(wcl, job, 3)
        self.assertNotIn('gameVersion', job)
        self.assertEqual((len(job['rejected']), wcl.count('masterData')), (2, 2))

    def test_fingerprints_are_unchanged(self):
        # Computed before casts were requested by name; a change recollects every target.
        self.assertEqual(current.fingerprint(dict(encounter(), frozen=False, partition=1), {}), '973476536aa03beae2c90253acebf839db22124f7d377413701390b19a089b3e')
        self.assertEqual(current.fingerprint(dict(encounter(), edition='Mists', fightEncounterID=9001, frozen=False, partition=2,
                                                  dungeon=False, revision=1), {'digest': 'hotfix'}), 'c270804fb0229234e7cf783b62d85e5c5d3260efdb78c82e00e6e48dc1f8161a')


if __name__ == '__main__': unittest.main()
