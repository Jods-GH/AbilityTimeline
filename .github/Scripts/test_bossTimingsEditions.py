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
        entry = dict(encounter(), edition='Wrath')
        data = catalog()
        zone = data['worldData']['zones'][0]
        zone['encounters'][0]['id'] = 9001
        zone['expansion']['name'] = 'Mists of Pandaria'
        self.assertFalse(current.targets_from_catalog({3445: entry}, data, {})[0])
        zone['expansion']['name'] = 'Wrath of the Lich King'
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
        entry = {'status': 'complete', 'version': 'old', 'sampleCount': 100, 'revision': 1}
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
            with patch.object(current, 'DATA', data):
                with self.assertRaisesRegex(ValueError, 'edition'): current.publish(state, folder, 'Vanilla')

    def test_forever_discovery_and_dungeons_are_separate(self):
        links = '<a href="/news/1/hotfixes-november-16-2026"></a><a href="/news/2/wow-forever-hotfixes-november-16-2026"></a>'
        self.assertIn('/2/', hotfixes.discover_article(links, 'Forever'))
        self.assertIn('/1/', hotfixes.discover_article(links, 'Retail'))
        html = '<div class="detail"><p>November 16, 2026</p><p><strong>Dungeons</strong></p><ul><li><strong>Dungeon</strong><ul><li>Boss timer changed</li></ul></li></ul></div>'
        self.assertEqual(set(hotfixes.parse_notes(html, {3445: encounter()}, 'Forever')), {'3445'})
        with self.assertRaises(ValueError): hotfixes.parse_notes(html, {3445: encounter()}, 'Retail')


if __name__ == '__main__': unittest.main()
