"""Collecting and publishing every edition in one run."""
from pathlib import Path
import tempfile
import unittest
from unittest.mock import Mock, patch

import bossTimingsCurrent as current
import bossTimingsFetcher as core
from bossTimingsEditions import EDITIONS
from test_bossTimings import sample
from test_bossTimingsCurrent import args, encounter, response


def broken(*editions):
    def roster(edition):
        if edition in editions:
            raise ValueError(edition + ' roster broken')
        return {3445: dict(encounter(), edition=edition)}
    return roster


class AutoTests(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.root = Path(folder.name)
        self.now = current.time.time()
        self.calls = []
        for edition in EDITIONS:
            source = 'expansion-zones-v1' if edition in ('Wrath', 'TBC') else None
            core.write_json(self.directory(edition) / 'hotfixes.json', {'checkedAt': self.now, 'encounters': {}})
            core.write_json(self.directory(edition) / 'catalog.json', {'checkedAt': self.now, 'source': source, 'data': {}})
        self.patch(current, 'DATA', self.root / 'data')
        self.patch(core, 'external_path', side_effect=Path)
        self.roster = self.patch(current, 'current_encounters', side_effect=broken())
        self.patch(current, 'targets_from_catalog', side_effect=lambda encounters, *_: (
            [dict(e, partition=1, frozen=False) for e in encounters.values()], []))

    def patch(self, *patch_args, **kwargs):
        patcher = patch.object(*patch_args, **kwargs)
        self.addCleanup(patcher.stop)
        return patcher.start()

    def directory(self, edition):
        folder = self.root if edition == 'Retail' else self.root / 'editions' / edition
        return folder / EDITIONS[edition]['host'] if edition in ('Wrath', 'TBC') else folder

    def finish(self, *editions, kills=50):
        for edition in editions:
            version = current.fingerprint(dict(encounter(), edition=edition, partition=1, frozen=False), {})
            core.write_json(self.directory(edition) / 'state.json', {'targets': {'3445-mythic': {
                'status': 'complete', 'version': version, 'sampleCount': kills, 'folder': 'job', 'apiHost': EDITIONS[edition]['host']}}})

    def collect(self, errors=None):
        def collect(client, target, job, folder, wanted, max_pages, hotfix):
            edition = target['edition']
            self.calls.append((edition, wanted))
            # The shared client must serve the edition whose turn it is.
            self.assertEqual((client.host, client.directory), (EDITIONS[edition]['host'], self.directory(edition)))
            if (errors or {}).get((edition, wanted)):
                raise errors[edition, wanted]
            job.update(status='complete', samples=['a'] * wanted, sampleCount=wanted, completedAt=self.now)
        self.patch(current, 'collect_target', side_effect=collect)

    def run_auto(self, *extra, edition='Auto'):
        current.main(['--edition', edition, '--state', str(self.root), *extra])

    def test_finished_editions_are_skipped_and_all_reach_25_before_50(self):
        self.finish('Retail', 'TBC', 'Vanilla')
        self.collect()
        self.run_auto()
        self.assertEqual(self.calls, [('Forever', 25), ('Mists', 25), ('Wrath', 25), ('Forever', 50), ('Mists', 50), ('Wrath', 50)])
        for edition in EDITIONS:
            job = current.read_json(self.directory(edition) / 'state.json')['targets']['3445-mythic']
            self.assertEqual((job['status'], job['sampleCount']), ('complete', 50))

    def test_datasets_with_more_than_50_kills_stay_finished(self):
        self.finish(*EDITIONS, kills=100)
        self.collect()
        self.run_auto()
        self.assertEqual(self.calls, [])

    def test_broken_editions_do_not_stop_the_others(self):
        self.finish('Retail', 'TBC', 'Vanilla')
        self.roster.side_effect = broken('Forever')
        self.collect({('Mists', 25): current.requests.RequestException('host down')})
        with self.assertLogs('boss-timings', 'ERROR') as logs:
            self.run_auto()
        self.assertEqual(self.calls, [('Mists', 25), ('Wrath', 25), ('Wrath', 50)])
        self.assertEqual(len(logs.output), 2)
        self.assertEqual(current.read_json(self.directory('Mists') / 'state.json')['targets']['3445-mythic']['status'], 'failed')

    def test_budget_stop_ends_the_run_normally_and_saves(self):
        self.collect({('Forever', 25): current.BudgetStop('stop')})
        self.run_auto()
        self.assertEqual(self.calls, [('Retail', 25), ('Forever', 25)])
        self.assertEqual(current.read_json(self.root / 'state.json')['targets']['3445-mythic']['sampleCount'], 25)
        self.assertIn('3445-mythic', current.read_json(self.directory('Forever') / 'state.json')['targets'])

    def test_failed_save_does_not_lose_the_other_editions(self):
        self.collect()
        save = current.save_partial_datasets
        def failing(directory, *rest):
            if directory == self.root:
                raise KeyError('folder')
            save(directory, *rest)
        with patch.object(current, 'save_partial_datasets', side_effect=failing), self.assertLogs('boss-timings', 'ERROR'):
            self.run_auto()
        self.assertEqual(len(current.read_json(self.directory('Vanilla') / 'state.json')['targets']), 1)

    def test_run_fails_when_every_edition_fails(self):
        self.roster.side_effect = broken(*EDITIONS)
        with self.assertLogs('boss-timings', 'ERROR'), self.assertRaisesRegex(ValueError, 'Every edition failed'):
            self.run_auto()

    def test_a_single_named_edition_still_raises_its_own_error(self):
        self.roster.side_effect = broken('Mists')
        with self.assertRaisesRegex(ValueError, 'Mists roster broken'):
            self.run_auto(edition='Mists')

    def stop(self, **values):
        """A Retail target that stopped after repeated rejections, with one kill collected."""
        version = current.fingerprint(dict(encounter(), partition=1, frozen=False), {})
        folder = 'targets/3445-mythic/' + version + '/1'
        job = dict({'version': version, 'generation': '1', 'cacheGeneration': 'old', 'folder': folder, 'status': 'invalid',
                    'stoppedEarly': True, 'error': 'Stopped', 'lastAttempt': 1, 'collector': 'old', 'samples': ['kept-1.json'],
                    'signatures': [[1, 1]], 'rejected': [{'report': 'rejected', 'fight': 1, 'reason': 'x'}],
                    'rejectStreak': {'reason': 'x', 'count': 10, 'any': 10}, 'refs': [['outdated', 1]], 'page': 1}, **values)
        core.write_json(self.root / folder / 'kept-1.json', sample())
        core.write_json(self.root / folder / 'job.json', job)
        core.write_json(self.root / 'state.json', {'targets': {'3445-mythic': job}})

    def retry(self, captures):
        ranking = [('kept', 1), ('rejected', 1), ('new', 1), ('new', 2)]
        discover = self.patch(core, 'discover', side_effect=lambda *_: list(ranking))
        capture = self.patch(current, 'capture_target', side_effect=captures)
        self.run_auto('--samples', '3', edition='Retail')
        self.assertNotEqual(discover.call_args.args[0].namespace, 'old')
        return [c.args[1:3] for c in capture.call_args_list], current.read_json(self.root / 'state.json')['targets']['3445-mythic']

    def test_a_stopped_target_keeps_its_kills_and_reads_the_rankings_again(self):
        self.stop()
        # One more rejection must not stop it again right away.
        fights, job = self.retry([ValueError('x'), sample(100000), sample(200000)])
        self.assertEqual(fights, [('rejected', 1), ('new', 1), ('new', 2)])
        self.assertEqual((job['status'], job['samples']), ('complete', ['kept-1.json', 'new-1.json', 'new-2.json']))
        self.assertEqual(len(job['rejected']), 1)
        self.assertNotIn('stoppedEarly', job)
        self.assertNotIn('error', job)
        self.assertNotEqual(job['cacheGeneration'], 'old')

    def test_a_stopped_target_of_another_version_starts_over(self):
        self.stop(version='other')
        fights, job = self.retry([sample(), sample(100000), sample(200000)])
        self.assertEqual((fights[0], len(job['samples'])), (('kept', 1), 3))
        self.assertNotEqual(job['generation'], '1')

    def test_only_targets_stopped_in_the_last_run_are_reported(self):
        self.stop(lastAttempt=self.now - 86400, collector=current.COLLECTOR, name='Old stop')
        def collect(client, target, job, *_):
            job.update(status='invalid', stoppedEarly=True, error='Stopped now')
        self.patch(current, 'collect_target', side_effect=collect)
        # Retail does not get a turn.
        self.run_auto(edition='Forever')
        self.patch(current, 'publish', side_effect=lambda *_: [])
        summary = self.root / 'summary.md'
        self.run_auto('--publish', '--summary', str(summary))
        text = summary.read_text(encoding='utf-8')
        self.assertIn('Forever: Stopped now', text)
        self.assertNotIn('Old stop', text)

    def test_editions_share_points_and_request_limits(self):
        def query_all(client, target, job, *_):
            self.calls.append(target['edition'])
            for i in range(3):
                client.query(('', f'worldData {{ zone(id:{i}) {{ id }} }}'), {}, cache=False)
            job.update(status='insufficient-samples')
        self.patch(current, 'collect_target', side_effect=query_all)
        self.patch(current.time, 'sleep')
        for limit, editions, posts in ((('--max-requests', '6'), ['Retail', 'Forever'], 6),
                                       (('--max-points', '32'), ['Retail', 'Forever'], 5)):
            for path in list(self.root.rglob('state.json')) + list(self.root.rglob('budget.json')):
                path.unlink()
            self.calls.clear()
            session = Mock()
            def post(url, **kwargs):
                if url == core.TOKEN:
                    return Mock(ok=True, json=lambda: {'access_token': 'synthetic'})
                return response(5, 5)
            session.post.side_effect = post
            with self.subTest(limit=limit), patch.object(core.requests, 'Session', return_value=session), \
                 patch.dict('os.environ', {'WCL_CLIENT_ID': 'x', 'WCL_CLIENT_SECRET': 'y'}):
                self.run_auto(*limit)
            urls = [c.args[0] for c in session.post.call_args_list]
            self.assertEqual(urls.count(core.TOKEN), 1)
            self.assertEqual((self.calls, len(urls) - 1), (editions, posts))
            self.assertEqual({u for u in urls if 'forever' in u}, {'https://forever.warcraftlogs.com/api/v2/client'})

    def test_two_clients_see_each_others_spending(self):
        first = current.BudgetClient(self.root / 'a', args(edition='Mists', max_points=12, reserve_points=0), self.root)
        second = current.BudgetClient(self.root / 'b', args(edition='Forever', max_points=12, reserve_points=0), self.root)
        for client in (first, second):
            client.token, client.session = 'synthetic', Mock()
            client.session.post.return_value = response(5, 5)
        first.query(('', ''), {}, cache=False)
        with self.assertRaises(current.BudgetStop):
            second.query(('', ''), {}, cache=False)
        second.session.post.assert_not_called()

    def test_publish_covers_every_edition_in_one_summary(self):
        self.finish('Retail', 'Mists')
        def publish(state, directory, edition):
            self.assertEqual(directory, self.directory(edition))
            if edition == 'Forever':
                raise KeyError('folder')
            return [f'- Added: {edition}'] if state['targets'] else []
        summary = self.root / 'summary.md'
        with patch.object(current, 'publish', side_effect=publish) as published, self.assertLogs('boss-timings', 'ERROR'):
            self.run_auto('--publish', '--summary', str(summary))
        self.assertEqual([c.args[2] for c in published.call_args_list], list(EDITIONS))
        text = summary.read_text(encoding='utf-8')
        self.assertEqual((text.count('- Added'), text.count('Boss timing datasets')), (2, 1))


if __name__ == '__main__': unittest.main()
