"""Edition isolation, Classic freshness and Forever feed contracts."""
import copy
from pathlib import Path
import tempfile
import unittest
from unittest.mock import Mock, patch

import bossTimingsCurrent as current
import bossTimingsFetcher as core
import bossTimingsHotfixes as hotfixes
from bossTimingsEditions import EDITIONS
from test_bossTimings import capture
from test_bossTimingsCurrent import args, catalog, encounter, response


def edition_capture(edition):
    raw = capture()
    raw['target'] = dict(core.PILOT, edition=edition, fightEncounterID=9001)
    for sample in raw['samples']:
        sample.update(edition=edition, apiHost=EDITIONS[edition]['host'])
        sample['report']['masterData']['gameVersion'] = EDITIONS[edition].get('gameVersion', 99)
        sample['fight'].update(encounterID=9001, size=25)
    return raw


class EditionTests(unittest.TestCase):
    def test_all_maintained_rosters(self):
        for edition in EDITIONS:
            entries = current.current_encounters(edition)
            self.assertTrue(entries)
            self.assertEqual({e['edition'] for e in entries.values()}, {edition})

    def test_classic_name_mapping_requires_matching_expansion(self):
        entry = dict(encounter(), edition='Mists')
        data = catalog()
        zone = data['worldData']['zones'][0]
        zone['encounters'][0]['id'] = 9001
        zone['expansion']['name'] = 'The Burning Crusade'
        self.assertFalse(current.targets_from_catalog({3445: entry}, data, {})[0])
        zone['expansion']['name'] = 'Mists of Pandaria'
        targets, missing = current.targets_from_catalog({3445: entry}, data, {})
        self.assertFalse(missing)
        self.assertEqual(targets[0]['encounterID'], 3445)
        self.assertEqual(targets[0]['fightEncounterID'], 9001)
        self.assertFalse(targets[0]['dungeon'])

    def test_ambiguous_classic_sizes_need_override(self):
        entry = dict(encounter(), edition='Vanilla')
        data = catalog(); zone = data['worldData']['zones'][0]
        zone['difficulties'] = [{'id': 1, 'name': '10 Player'}, {'id': 2, 'name': '25 Player'}]
        self.assertFalse(current.targets_from_catalog({3445: entry}, data, {})[0])
        config = {'encounters': {'3445': {'difficulties': {'normal': 2}, 'size': 25}}}
        targets, missing = current.targets_from_catalog({3445: entry}, data, config)
        self.assertFalse(missing)
        self.assertEqual((targets[0]['difficulty'], targets[0]['difficultyID'], targets[0]['size']), ('normal', 2, 25))

    def test_classic_collect_once_but_revision_and_more_samples_are_explicit(self):
        entry = {'status': 'complete', 'version': 'old', 'sampleCount': 100, 'revision': 1,
                 'apiHost': 'titan.warcraftlogs.com'}
        target = dict(encounter(), edition='Wrath', frozen=False, revision=1)
        self.assertFalse(current.needs_refresh(entry, target, 'new', 100, 10**10, 1))
        self.assertTrue(current.needs_refresh(entry, dict(target, revision=2), 'new', 100, 10**10, 1))
        self.assertTrue(current.needs_refresh(dict(entry, sampleCount=3), target, 'new', 100, 10**10, 1))
        self.assertTrue(current.needs_refresh(entry, dict(target, edition='Forever'), 'new', 100, 10**10, 0))

    def test_every_edition_normalizes_and_rejects_foreign_provenance(self):
        for edition in EDITIONS:
            raw = edition_capture(edition)
            self.assertGreater(core.aggregate(raw)['sampleCount'], 0)
            if edition != 'Retail':
                raw['samples'][0]['edition'] = 'Retail'
                with self.assertRaisesRegex(ValueError, 'provenance'):
                    core.aggregate(raw)

    def test_mixed_versions_sizes_and_wrong_size_are_rejected(self):
        raw = edition_capture('Mists')
        raw['samples'][0]['report']['masterData']['gameVersion'] = 100
        with self.assertRaisesRegex(ValueError, 'game versions'): core.aggregate(raw)
        raw = edition_capture('Mists'); raw['samples'][0]['fight']['size'] = 10
        with self.assertRaisesRegex(ValueError, 'raid sizes'): core.aggregate(raw)
        raw = edition_capture('Mists'); raw['target']['size'] = 10
        with self.assertRaisesRegex(ValueError, 'raid size'): core.aggregate(raw)

    def test_edition_cache_isolation_shared_budget_and_endpoint(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            client = current.BudgetClient(root / 'editions/Mists', args(edition='Mists'), root)
            client.token = 'synthetic'; client.session = Mock(); client.session.post.return_value = response(5)
            client.query(('', ''), {}, cache=False)
            self.assertEqual(client.session.post.call_args.args[0], 'https://classic.warcraftlogs.com/api/v2/client')
            other = current.BudgetClient(root / 'editions/Forever', args(edition='Forever'), root)
            self.assertEqual(other.budget['spent'], 5)
            self.assertNotEqual(client.directory, other.directory)
            self.assertEqual(client.budget_path, other.budget_path)
            # Different endpoint reset clocks must not reset the shared local allowance.
            self.assertGreater(other.budget['resetAt'], current.time.time() + 3500)

    def test_anniversary_and_titan_endpoints(self):
        for edition, host in (('TBC', 'fresh.warcraftlogs.com'), ('Wrath', 'titan.warcraftlogs.com')):
            with self.subTest(edition=edition), tempfile.TemporaryDirectory() as tmp:
                client = current.BudgetClient(Path(tmp), args(edition=edition))
                client.token = 'synthetic'; client.session = Mock()
                client.session.post.return_value = response()
                client.query(('', ''), {}, cache=False)
                self.assertEqual(client.session.post.call_args.args[0], 'https://' + host + '/api/v2/client')
                raw = edition_capture(edition)
                raw['samples'][0]['apiHost'] = 'classic.warcraftlogs.com'
                with self.assertRaisesRegex(ValueError, 'provenance'):
                    core.aggregate(raw)

    def test_old_classic_publication_does_not_skip_new_sites(self):
        for edition in ('Wrath', 'TBC'):
            target = dict(encounter(), edition=edition, frozen=False)
            entry = {'status': 'complete', 'version': 'same', 'sampleCount': 100}
            for host in (None, 'classic.warcraftlogs.com'):
                self.assertTrue(current.needs_refresh(dict(entry, apiHost=host), target, 'same', 100, 0, 0))
            entry['apiHost'] = EDITIONS[edition]['host']
            self.assertFalse(current.needs_refresh(entry, target, 'same', 100, 0, 0))

    def test_new_sites_ignore_old_catalog_jobs_and_request_cache(self):
        for edition in ('Wrath', 'TBC'):
            with self.subTest(edition=edition), tempfile.TemporaryDirectory() as tmp:
                root = Path(tmp); old = root / 'editions' / edition
                core.write_json(old / 'catalog.json', {'checkedAt': 1, 'data': {'old': True}})
                core.write_json(old / 'state.json', {'targets': {'old': {'status': 'complete', 'folder': 'old'}}})
                core.write_json(old / 'cache' / (current.digest([current.CATALOG, {}]) + '.json'), {'old': True})
                data = catalog()
                data['worldData']['zones'][0]['expansion']['name'] = EDITIONS[edition]['expansion']
                with patch.object(current.core, 'external_path', return_value=root), \
                     patch.object(current, 'current_encounters', return_value={3445: dict(encounter(), edition=edition)}), \
                     patch.object(current, 'fetch_catalog', return_value=data) as query:
                    current.main(['--edition', edition, '--state', tmp, '--plan'])
                self.assertEqual(query.call_args.args[1], edition)
                new = old / EDITIONS[edition]['host']
                self.assertEqual(current.read_json(new / 'catalog.json')['data'], data)
                self.assertEqual(current.read_json(new / 'state.json')['targets'], {})
                self.assertTrue(current.read_json(old / 'catalog.json')['data']['old'])
                with patch.object(current.core, 'external_path', return_value=root), \
                     patch.object(current, 'publish', return_value=[]) as publish:
                    current.main(['--edition', edition, '--state', tmp, '--publish'])
                self.assertEqual(publish.call_args.args, ({'targets': {}}, new, edition))

    def test_publication_uses_edition_loader_and_preserves_retail(self):
        with tempfile.TemporaryDirectory() as tmp:
            folder = Path(tmp); data = folder / 'data'; data.mkdir()
            (data / 'Current.xml').write_text('retail')
            raw = edition_capture('Wrath')
            core.write_json(folder / 'job/capture.json', raw)
            core.write_json(folder / 'job/aggregate.json', {})
            state = {'targets': {'3445-mythic': {'status': 'complete', 'folder': 'job', 'revision': 2}}}
            with patch.object(current, 'DATA', data): current.publish(state, folder, 'Wrath')
            self.assertEqual((data / 'Current.xml').read_text(), 'retail')
            self.assertIn('Wrath\\3445-mythic.lua', (data / 'Wrath.xml').read_text())
            self.assertIn(core.PERMISSION_NOTICE, (data / 'Wrath/3445-mythic.lua').read_text())
            self.assertEqual(current.read_json(data / 'collection.json')['Wrath']['3445-mythic']['revision'], 2)
            self.assertEqual(current.read_json(data / 'collection.json')['Wrath']['3445-mythic']['apiHost'], 'titan.warcraftlogs.com')
            with patch.object(current, 'DATA', data):
                with self.assertRaisesRegex(ValueError, 'edition'): current.publish(state, folder, 'Vanilla')

    def test_dynamic_discovery_filters_archived_ptr_and_foreign_expansions(self):
        for edition in ('Wrath', 'TBC'):
            with self.subTest(edition=edition):
                zone = catalog()['worldData']['zones'][0]
                zone['expansion'] = {'id': 42, 'name': EDITIONS[edition]['expansion']}
                archived = dict(zone, id=900, frozen=True)
                ptr = dict(zone, id=901, name='New Raid (PTR)')
                new = copy.deepcopy(zone); new['id'] = 9999
                new['encounters'][0].update(id=9001, name='New boss')
                client = Mock()
                client.query.return_value = {'worldData': {'expansions': [
                    {'id': 1, 'name': 'Other expansion', 'zones': [archived]},
                    {'id': 42, 'name': EDITIONS[edition]['expansion'], 'zones': [zone, archived, ptr, new]}]}}
                data = current.fetch_catalog(client, edition)
                self.assertEqual([z['id'] for z in data['worldData']['zones']], [53, 9999])
                targets, missing = current.targets_from_catalog({123: dict(encounter(), encounterID=123, edition=edition, name='New boss')}, data, {})
                self.assertFalse(missing)
                self.assertEqual({t['zoneID'] for t in targets}, {9999})
                self.assertEqual({t['fightEncounterID'] for t in targets}, {9001})
                for excluded in (archived, ptr):
                    self.assertFalse(current.targets_from_catalog({3445: dict(encounter(), edition=edition)},
                        {'worldData': {'zones': [excluded]}}, {})[0])

    def test_dynamic_catalog_requires_unique_matching_expansion_and_live_zones(self):
        name = EDITIONS['Wrath']['expansion']
        zone = catalog()['worldData']['zones'][0]
        zone['expansion'] = {'id': 42, 'name': name}
        expansion = {'id': 42, 'name': name, 'zones': [zone]}
        for expansions in ([], [expansion, expansion], [dict(expansion, zones=[])],
                           [dict(expansion, zones=[dict(zone, frozen=True)])],
                           [dict(expansion, zones=[dict(zone, expansion={'id': 1, 'name': 'Wrong'})])]):
            client = Mock(); client.query.return_value = {'worldData': {'expansions': expansions}}
            with self.assertRaises(ValueError):
                current.fetch_catalog(client, 'Wrath')
            client.query.assert_called_once()

    def test_catalog_migration_daily_refresh_and_offline_reuse(self):
        for edition in ('Wrath', 'TBC'):
            with self.subTest(edition=edition), tempfile.TemporaryDirectory() as tmp:
                root = Path(tmp)
                folder = root / 'editions' / edition / EDITIONS[edition]['host']
                zone = catalog()['worldData']['zones'][0]
                zone['expansion'] = {'id': 42, 'name': EDITIONS[edition]['expansion']}
                payload = {'worldData': {'expansions': [dict(zone['expansion'], zones=[zone])]}}
                core.write_json(folder / 'catalog.json', {'checkedAt': current.time.time(), 'zoneIDs': [53], 'data': catalog()})
                with patch.object(current.core, 'external_path', return_value=root), \
                     patch.object(current, 'current_encounters', return_value={3445: dict(encounter(), edition=edition)}), \
                     patch.object(current.BudgetClient, 'query', return_value=payload) as query:
                    current.main(['--edition', edition, '--state', tmp, '--plan'])
                    self.assertEqual(query.call_count, 1)
                    saved = current.read_json(folder / 'catalog.json')
                    self.assertEqual(saved['source'], 'expansion-zones-v1')
                    current.main(['--edition', edition, '--state', tmp, '--plan', '--offline'])
                    self.assertEqual(query.call_count, 1)
                    saved['checkedAt'] = 0
                    core.write_json(folder / 'catalog.json', saved)
                    current.main(['--edition', edition, '--state', tmp, '--plan'])
                    self.assertEqual(query.call_count, 2)

    def test_forever_discovery_and_dungeons_are_separate(self):
        links = '<a href="/news/1/hotfixes-november-16-2026"></a><a href="/news/2/wow-forever-hotfixes-november-16-2026"></a>'
        self.assertIn('/2/', hotfixes.discover_article(links, 'Forever'))
        self.assertIn('/1/', hotfixes.discover_article(links, 'Retail'))
        html = '<div class="detail"><p>November 16, 2026</p><p><strong>Dungeons</strong></p><ul><li><strong>Dungeon</strong><ul><li>Boss timer changed</li></ul></li></ul></div>'
        self.assertEqual(set(hotfixes.parse_notes(html, {3445: encounter()}, 'Forever')), {'3445'})
        self.assertEqual(hotfixes.parse_notes(html, {3445: encounter()}, 'Retail'), {})


if __name__ == '__main__': unittest.main()
