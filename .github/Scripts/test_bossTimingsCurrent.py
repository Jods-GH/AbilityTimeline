"""Offline contracts for current-content discovery, freshness, budgets and publishing."""
import copy
from pathlib import Path
import tempfile
from types import SimpleNamespace
import unittest
from unittest.mock import Mock, patch

import bossTimingsCurrent as current
import bossTimingsHotfixes as hotfixes
import bossTimingsFetcher as core
from test_bossTimings import capture, sample


def args(**values):
    return SimpleNamespace(**dict({'max_requests': 20, 'max_points': 100, 'offline': False,
                                  'reserve_points': 100, 'request_interval': 1}, **values))


def catalog(dungeon=False):
    return {'worldData': {'zones': [{'id': 53, 'name': 'Zone', 'frozen': False,
        'expansion': {'id': 11}, 'partitions': [{'id': 1, 'default': True}],
        'encounters': [{'id': 999 if dungeon else 3445, 'name': 'Dungeon' if dungeon else 'Entombed Sentinels', 'journalID': 0}],
        'difficulties': [{'id': 3, 'name': 'Normal'}, {'id': 4, 'name': 'Heroic'},
                         {'id': 5, 'name': 'Mythic'}, {'id': 10, 'name': 'Dungeon'}]}]}}


def encounter():
    return dict(core.PILOT, name='Entombed Sentinels', instanceName='Dungeon', mapID=3004)


def response(cost=1, spent=1, remaining=3600):
    result = Mock(status_code=200)
    result.json.return_value = {'data': {'rateLimitData': {'currentRequest': {'total': cost},
        'pointsSpentThisHour': spent, 'limitPerHour': remaining, 'pointsResetIn': 3000,
        'databaseLimitPerHour': 100, 'databasePointsSpentThisHour': 0}}}
    return result


class CurrentTests(unittest.TestCase):
    def test_generated_current_roster(self):
        entries = current.current_encounters()
        self.assertIn(3445, entries)
        self.assertGreater(len(entries), 20)
        self.assertEqual(entries[3445]['journalID'], 2874)

    def test_raid_difficulties_and_mplus_only_dungeons(self):
        entries = {3445: encounter()}
        targets, missing = current.targets_from_catalog(entries, catalog(), {})
        self.assertFalse(missing)
        self.assertEqual([t['difficulty'] for t in targets], ['normal', 'heroic', 'mythic'])
        targets, missing = current.targets_from_catalog(entries, catalog(True), {})
        self.assertEqual(len(targets), 1)
        self.assertEqual((targets[0]['difficulty'], targets[0]['difficultyID']), ('mythic', 10))
        self.assertTrue(targets[0]['dungeon'])

    def test_ambiguous_zones_require_override(self):
        data = catalog()
        second = copy.deepcopy(data['worldData']['zones'][0]);second['id'] = 54
        data['worldData']['zones'].append(second)
        targets, missing = current.targets_from_catalog({3445: encounter()}, data, {})
        self.assertEqual(targets, [])
        self.assertEqual(missing[0]['candidateZones'], [53, 54])
        targets, missing = current.targets_from_catalog({3445: encounter()}, data, {'encounters': {'3445': {'zoneID': 54}}})
        self.assertEqual(targets[0]['zoneID'], 54)

    def test_fingerprint_changes_only_for_relevant_inputs(self):
        target = dict(encounter(), frozen=False, partition=1)
        original = current.fingerprint(target, {})
        self.assertEqual(current.fingerprint(dict(target, name='Localized', frozen=True), {}), original)
        self.assertNotEqual(current.fingerprint(dict(target, partition=2), {}), original)
        self.assertNotEqual(current.fingerprint(target, {'digest': 'hotfix'}), original)
        entry = {'version': original, 'sampleCount': 100, 'completedAt': 0}
        self.assertFalse(current.needs_refresh(entry, target, original, 100, 10**9, 0))
        self.assertTrue(current.needs_refresh(entry, target, original, 100, 10**9, 30))
        self.assertFalse(current.needs_refresh(entry, dict(target, frozen=True), original, 100, 10**9, 30))

    def test_hourly_budget_survives_restart(self):
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder)
            core.write_json(path/'budget.json', {'resetAt': 10**20, 'spent': 95})
            client = current.BudgetClient(path, args());client.token = 'synthetic'
            client.session = Mock()
            with self.assertRaises(current.BudgetStop):client.query(('', ''), {}, cache=False)
            client.session.post.assert_not_called()

    def test_pacing_actual_cost_and_cache_hit(self):
        with tempfile.TemporaryDirectory() as folder:
            client = current.BudgetClient(Path(folder), args());client.token='synthetic'
            client.session = Mock();client.session.post.side_effect=[response(1),response(3,4)]
            with patch.object(current.time, 'sleep') as sleep, patch.object(current.time,'monotonic',return_value=10):
                client.query(('', 'worldData { zones { id } }'), {})
                self.assertTrue(sleep.called)
            self.assertEqual(client.requests, 2)
            self.assertEqual(client.budget['spent'], 4)
            client.query(('', 'worldData { zones { id } }'), {})
            self.assertEqual(client.session.post.call_count, 2)

    def test_account_reserve_prevents_event_query(self):
        with tempfile.TemporaryDirectory() as folder:
            client=current.BudgetClient(Path(folder), args());client.token='synthetic'
            client.session=Mock();client.session.post.return_value=response(1,3510)
            with self.assertRaises(current.BudgetStop):client.query(('', 'worldData { zones { id } }'), {})
            self.assertEqual(client.session.post.call_count, 1)

    def test_429_persists_cooldown_and_does_not_retry(self):
        with tempfile.TemporaryDirectory() as folder:
            client=current.BudgetClient(Path(folder), args());client.token='synthetic'
            client.session=Mock();client.session.post.return_value=Mock(status_code=429,headers={'Retry-After':'120'})
            with self.assertRaises(current.BudgetStop):client.query(('', ''), {}, cache=False)
            next_client=current.BudgetClient(Path(folder),args());next_client.session=Mock()
            with self.assertRaises(current.BudgetStop):next_client.query(('', ''), {}, cache=False)
            next_client.session.post.assert_not_called()

    def test_exhausted_database_points_stop_without_failing(self):
        with tempfile.TemporaryDirectory() as folder:
            client=current.BudgetClient(Path(folder),args());client.token='synthetic';client.session=Mock()
            reply=response();reply.json.return_value['errors']=[{'message':'no database points remaining'}]
            client.session.post.side_effect=[response(),reply]
            with self.assertLogs('boss-timings','INFO') as logs, patch.object(current.time,'sleep'):
                with self.assertRaisesRegex(current.BudgetStop,'database points'):
                    client.query(('', 'worldData { zones { id } }'), {})
            self.assertIn('database 0.00/100',logs.output[0])
            self.assertEqual(client.session.post.call_count,2)
            self.assertFalse((Path(folder)/'cache').exists())

    def test_missing_rate_info_fails_closed(self):
        with tempfile.TemporaryDirectory() as folder:
            client=current.BudgetClient(Path(folder),args());client.token='synthetic';client.session=Mock()
            reply=response();reply.json.return_value={'data': {}};client.session.post.return_value=reply
            with self.assertRaisesRegex(current.requests.RequestException,'rate information'):client.query(('', ''), {}, cache=False)
            self.assertEqual(current.read_json(Path(folder)/'budget.json')['spent'],10)

    def test_private_report_is_skipped_not_fatal(self):
        with tempfile.TemporaryDirectory() as folder:
            client=current.BudgetClient(Path(folder),args());client.token='synthetic';client.session=Mock()
            reply=response();reply.json.return_value['errors']=[{'message':'You do not have permission to view this report.'}]
            client.session.post.return_value=reply
            with self.assertRaises(current.ReportUnavailable):client.query(('', 'reportData { report(code:"x") { code } }'), {})
            reply.json.return_value['errors']=[{'message':'This report has been archived. Subscribing users can access the report content via the /user API endpoint.'}]
            with self.assertRaises(current.ReportUnavailable):client.query(('', 'reportData { report(code:"a") { code } }'), {})
            reply.json.return_value['errors']=[{'message':'Something else broke'}]
            with self.assertRaises(current.requests.RequestException):client.query(('', 'reportData { report(code:"y") { code } }'), {})
            job={'version':'v','cacheGeneration':'g','refs':[['private',1],['synthetic',2],['synthetic',3],['synthetic',4]]}
            target=dict(encounter(),partition=1)
            with patch.object(current,'capture_target',side_effect=[current.ReportUnavailable('private'),sample(),sample(100000),sample(200000)]):
                current.collect_target(Mock(),target,job,Path(folder),3,1,{})
            self.assertEqual((job['status'],job['rejected'][0]['report']),('complete','private'))

    def test_target_stops_after_ten_same_rejections(self):
        with tempfile.TemporaryDirectory() as folder:
            target=dict(encounter(),partition=1)
            job={'version':'v','cacheGeneration':'g','refs':[['synthetic',i] for i in range(21)]}
            errors=[ValueError('other')]+[ValueError('No usable enemy NPC cast successes')]*9+[sample()]+[ValueError('No usable enemy NPC cast successes')]*10
            with patch.object(current,'capture_target',side_effect=errors):
                current.collect_target(Mock(),target,job,Path(folder),3,1,{})
            self.assertEqual((job['status'],job['stoppedEarly'],len(job['samples']),len(job['refs'])),('invalid',True,1,0))
            self.assertIn('10 consecutive fights rejected: No usable enemy',job['error'])
            state={'targets':{'3445-mythic':dict(job,name='Avatar of Sethraliss',instanceName='Temple of Sethraliss')}}
            text=current.summary([],current.stopped_targets(state))
            self.assertIn('- None',text)
            self.assertIn('- Avatar of Sethraliss (Temple of Sethraliss), Mythic, Retail: Stopped after 10',text)

    def test_target_stops_after_twenty_rejections_with_varying_reasons(self):
        with tempfile.TemporaryDirectory() as folder:
            target=dict(encounter(),partition=1)
            job={'version':'v','cacheGeneration':'g','refs':[['synthetic',i] for i in range(25)]}
            errors=[current.ReportUnavailable('archived'),ValueError('Report does not match the requested edition/zone')]*10
            with patch.object(current,'capture_target',side_effect=errors):
                current.collect_target(Mock(),target,job,Path(folder),3,1,{})
            self.assertEqual((job['status'],job['stoppedEarly'],len(job['refs'])),('invalid',True,5))
            self.assertIn('20 consecutive fights rejected for varying reasons; last: Report does not match',job['error'])

    def test_first_kill_fixes_the_caster_filter(self):
        with tempfile.TemporaryDirectory() as folder:
            target=dict(encounter(),partition=1,name='Galvazzt')
            named=sample();named['report']['masterData']['actors'][0].update(subType='NPC',name='Galvazzt')
            boss=sample(100000)
            job={'version':'v','cacheGeneration':'g','refs':[['synthetic',1],['synthetic',2],['synthetic',3]]}
            with patch.object(current,'capture_target',side_effect=[named,boss,sample(200000)]):
                current.collect_target(Mock(),target,job,Path(folder),3,1,{})
            self.assertEqual((job['actorFilter'],job['status']),('boss-or-name','complete'))
            self.assertEqual(current.read_json(Path(folder)/'capture.json')['actorFilter'],'boss-or-name')
            self.assertEqual(current.read_json(Path(folder)/'aggregate.json')['actorFilter'],'boss-or-name')

    def test_interrupted_target_resumes_without_losing_samples(self):
        with tempfile.TemporaryDirectory() as folder:
            folder=Path(folder);target=dict(encounter(),partition=1);client=Mock()
            job={'version':'v','cacheGeneration':'g','refs':[['synthetic',1],['synthetic',2],['synthetic',3]]}
            with patch.object(current,'capture_target',side_effect=[sample(),current.BudgetStop('stop')]):
                with self.assertRaises(current.BudgetStop):current.collect_target(client,target,job,folder,3,1,{})
            self.assertEqual(len(job['samples']),1)
            self.assertEqual(job['refs'][0][1],2)
            with patch.object(current,'capture_target',side_effect=[sample(100000),sample(200000)]):
                current.collect_target(client,target,job,folder,3,1,{})
            self.assertEqual(job['status'],'complete')
            self.assertEqual(job['sampleCount'],3)

    def test_publish_preserves_other_targets_and_existing_pilot(self):
        with tempfile.TemporaryDirectory() as folder:
            folder=Path(folder);data=folder/'data';data.mkdir();(data/'Current').mkdir()
            (data/'Current/123-normal.lua').write_text('-- existing')
            (data/'Retail.lua').write_text('-- pilot')
            target=dict(encounter(),partition=1);raw=capture();raw['target']=target
            core.write_json(folder/'job/capture.json',raw);core.write_json(folder/'job/aggregate.json',{})
            state={'targets':{'3445-mythic':{'status':'complete','folder':'job'}}}
            with patch.object(current,'DATA',data):current.publish(state,folder)
            self.assertIn('123-normal.lua',(data/'Current.xml').read_text())
            self.assertTrue((data/'Current/3445-mythic.lua').exists())
            self.assertEqual((data/'Retail.lua').read_text(),'-- pilot')

    def test_publish_lists_only_added_or_changed_datasets(self):
        with tempfile.TemporaryDirectory() as folder:
            folder=Path(folder);data=folder/'data';data.mkdir()
            target=dict(encounter(),partition=1);raw=capture();raw['target']=target
            core.write_json(folder/'job/capture.json',raw);core.write_json(folder/'job/aggregate.json',{})
            state={'targets':{'3445-mythic':{'status':'complete','folder':'job'}}}
            with patch.object(current,'DATA',data):
                self.assertEqual(current.publish(state,folder),['- Added: Entombed Sentinels (Dungeon), Mythic, Retail: 3 kills'])
                self.assertEqual(current.publish(state,folder),[])

    def test_publish_without_complete_targets_leaves_collection_unchanged(self):
        with tempfile.TemporaryDirectory() as folder:
            folder=Path(folder);data=folder/'data';data.mkdir()
            core.write_json(data/'collection.json',{'Retail':{}})
            before=(data/'collection.json').read_bytes()
            with patch.object(current,'DATA',data):
                self.assertEqual(current.publish({'targets':{'1107-normal':{'status':'invalid','folder':'job'}}},folder,'Wrath'),[])
            self.assertEqual((data/'collection.json').read_bytes(),before)

    def test_unlimited_local_budget_still_sends(self):
        with tempfile.TemporaryDirectory() as folder:
            path=Path(folder)
            core.write_json(path/'budget.json',{'resetAt':10**20,'spent':10**6})
            client=current.BudgetClient(path,args(max_requests=float('inf'),max_points=float('inf')));client.token='synthetic'
            client.session=Mock();client.session.post.return_value=response()
            client.query(('', ''), {}, cache=False)
            self.assertEqual(client.session.post.call_count,1)

    def test_invalid_targets_retry_after_collector_change(self):
        with tempfile.TemporaryDirectory() as folder:
            path=Path(folder);target=dict(encounter(),partition=1,frozen=False)
            now=current.time.time()
            core.write_json(path/'hotfixes.json',{'checkedAt':now,'encounters':{}})
            core.write_json(path/'catalog.json',{'checkedAt':now,'data':{}})
            old={'version':current.fingerprint(target,{}),'status':'invalid','lastAttempt':current.time.time()}
            for collector,calls in (('older code',1),(current.COLLECTOR,0)):
                core.write_json(path/'state.json',{'targets':{'3445-mythic':dict(old,collector=collector)}})
                with patch.object(current,'current_encounters',return_value={3445:encounter()}),\
                     patch.object(current,'targets_from_catalog',return_value=([target],[])),\
                     patch.object(current.core,'external_path',return_value=path),\
                     patch.object(current,'collect_target') as collect:
                    current.main(['--state',folder])
                self.assertEqual(collect.call_count,calls)

    def test_dungeon_casts_are_queried_only_within_boss_window(self):
        item=sample()
        run={'id':8,'encounterID':999,'difficulty':10,'kill':True,'startTime':0,'endTime':90000,
             'keystoneLevel':12,'phaseTransitions':[{'id':2,'startTime':30000}],'dungeonPulls':[
                 {'id':1,'encounterID':0,'kill':False,'startTime':1000,'endTime':20000},
                 {'id':2,'encounterID':3445,'kill':True,'startTime':30000,'endTime':60000}]}
        report=item['report'];report['fights']=[run];report['phases']=[{'encounterID':3445,'phases':[{'id':1}]}]
        client=Mock();client.query.side_effect=[{'reportData':{'report':report}},
            {'reportData':{'report':{'revision':1,'events':{'data':[], 'nextPageTimestamp':None}}}}]
        target=dict(encounter(),dungeon=True,rankingID=999,difficultyID=10)
        result=current.capture_target(client,'synthetic',8,target)
        variables=client.query.call_args_list[1].args[1]
        self.assertEqual((variables['start'],variables['end'],variables['ids']),(30000,60000,[8]))
        self.assertEqual(result['fight']['encounterID'],3445)
        self.assertEqual(result['fight']['phaseTransitions'],[])
        result['events'] = [{'type':'cast','timestamp':41000,'sourceID':2,'abilityGameID':123}]
        normalized = core.normalize(result, target)
        self.assertTrue(normalized['phaseFallback'])
        self.assertEqual(normalized['stages'][1]['casts'][0]['time'], 11)

    def test_state_lock_blocks_parallel_collectors(self):
        with tempfile.TemporaryDirectory() as folder:
            with current.state_lock(Path(folder)):
                with self.assertRaises(ValueError):
                    with current.state_lock(Path(folder)):pass
            self.assertFalse((Path(folder)/'collector.lock').exists())


class HotfixTests(unittest.TestCase):
    def test_retail_discovery_excludes_forever(self):
        page='<a href="/news/1/hotfixes-november-6-2026">Retail</a><a href="/en-us/news/2/wow-forever-hotfixes-november-16-2026">Forever</a>'
        self.assertTrue(hotfixes.discover_article(page).endswith('/1/hotfixes-november-6-2026'))

    def test_specific_boss_and_instance_changes(self):
        entries={3445:encounter(),123:dict(encounter(),encounterID=123,name='Other')}
        page='''<div class="detail"><p>November 6, 2026</p><p><strong>Dungeons and Raids</strong></p><ul>
        <li><strong>Dungeon</strong><ul><li><strong>Entombed Sentinels</strong><ul><li>Cast timer changed.</li></ul></li></ul></li></ul></div>'''
        notes=hotfixes.parse_notes(page,entries)
        self.assertEqual(set(notes),{'3445'})
        page=page.replace('<strong>Entombed Sentinels</strong>','<strong>General</strong>')
        self.assertEqual(set(hotfixes.parse_notes(page,entries)),{'3445','123'})

    def test_markup_drift_fails(self):
        with self.assertRaises(ValueError):hotfixes.parse_notes('<div>Changed</div>',{})
        with self.assertRaises(ValueError):hotfixes.parse_notes('<div class="detail"><p><strong>Classes</strong></p></div>',{})

    def test_article_without_dungeon_section_has_no_notes(self):
        page='''<div class="detail"><p><strong><span>December 2, 2026</span></strong></p><p><strong>Classes</strong></p>
        <ul><li>Fixed an issue.</li></ul><p><strong>World</strong></p><ul><li>Fixed an issue.</li></ul></div>'''
        self.assertEqual(hotfixes.parse_notes(page,{3445:encounter()}),{})

    def test_failed_refresh_keeps_existing_state(self):
        with tempfile.TemporaryDirectory() as folder:
            old={'checkedAt':1,'encounters':{'3445':{'date':100,'digest':'old'}}}
            core.write_json(Path(folder)/'hotfixes.json',old)
            with patch.object(current,'refresh_hotfixes',side_effect=ValueError('markup')),\
                 patch.object(current,'current_encounters',return_value={3445:encounter()}),\
                 patch.object(current.core,'external_path',return_value=Path(folder)),\
                 patch.object(current.BudgetClient,'query',side_effect=current.BudgetStop('stop')):
                current.main(['--state',folder])
            self.assertEqual(current.read_json(Path(folder)/'hotfixes.json'),old)

    def test_failed_first_refresh_is_fatal(self):
        with tempfile.TemporaryDirectory() as folder:
            with patch.object(current,'refresh_hotfixes',side_effect=ValueError('markup')),\
                 patch.object(current,'current_encounters',return_value={3445:encounter()}),\
                 patch.object(current.core,'external_path',return_value=Path(folder)):
                with self.assertRaisesRegex(ValueError,'markup'):current.main(['--state',folder])

    def test_article_rotation_keeps_old_fingerprints(self):
        old={'encounters':{'3445':{'date':100,'digest':'old'}}}
        reply=Mock(text='<a href="/news/1/hotfixes-november-6-2026">hotfix</a>')
        with patch.object(hotfixes.requests,'get',return_value=reply),patch.object(hotfixes,'parse_notes',return_value={}):
            result=hotfixes.refresh(old,{3445:encounter()})
        self.assertEqual(result['encounters'],old['encounters'])


if __name__=='__main__':unittest.main()
