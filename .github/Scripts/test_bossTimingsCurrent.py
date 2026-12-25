"""Offline contracts for current-content discovery, freshness, budgets and publishing."""
import copy
from pathlib import Path
import tempfile
from types import SimpleNamespace
import unittest
from unittest.mock import Mock, patch

from lupa.lua51 import LuaRuntime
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
            text=(data/'Current/3445-mythic.lua').read_text()
            self.assertIn('private.BossTimings[3445]["mythic"] = function() return {\n',text)
            self.assertTrue(text.endswith('} end\n'))
            private=LuaRuntime().execute('local private = {} assert(loadstring(...))("AbilityTimeline", private) return private',text)
            self.assertEqual(private.BossTimings[3445]['mythic']()['stages'][1]['casts'][1]['spellId'],123)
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
                    current.main(['--state',folder,'--samples','25'])
                self.assertEqual(collect.call_count,calls)

    def test_no_account_points_are_reserved_by_default(self):
        with tempfile.TemporaryDirectory() as folder:
            with patch.object(current,'refresh_hotfixes',return_value={'encounters':{}}),\
                 patch.object(current,'current_encounters',return_value={3445:encounter()}),\
                 patch.object(current.core,'external_path',return_value=Path(folder)),\
                 patch.object(current,'BudgetClient',side_effect=current.BudgetStop('stop')) as client:
                with self.assertRaises(current.BudgetStop):current.main(['--state',folder])
            self.assertEqual(client.call_args.args[1].reserve_points,0)

    def test_partial_targets_are_collected_first(self):
        targets=[dict(encounter(),encounterID=i,partition=1) for i in range(1,7)]
        version=lambda i:current.fingerprint(targets[i-1],{})
        jobs={'1-mythic':{'status':'complete','version':version(1),'samples':['a']*100,'lastAttempt':5},
              '3-mythic':{'status':'pending','version':version(3),'samples':['a']*20,'lastAttempt':9},
              '4-mythic':{'status':'pending','version':version(4),'samples':['a']*40,'lastAttempt':8},
              '5-mythic':{'status':'pending','version':'before hotfix','samples':['a']*90,'lastAttempt':7},
              '6-mythic':{'status':'failed','version':version(6),'samples':['a']*50,'lastAttempt':10}}
        ordered=current.collection_order(targets,{'targets':jobs},{'encounters':{}})
        self.assertEqual([t['encounterID'] for t in ordered],[4,3,2,1,5,6])

    def test_every_target_reaches_25_kills_before_any_continues(self):
        with tempfile.TemporaryDirectory() as folder:
            path=Path(folder);now=current.time.time();calls=[]
            targets=[dict(encounter(),encounterID=i,partition=1,frozen=False) for i in (1,2,3)]
            job=lambda i,kills:{'status':'pending','version':current.fingerprint(targets[i-1],{}),'generation':'1','samples':['a']*kills,'sampleCount':kills,'folder':'job'}
            core.write_json(path/'hotfixes.json',{'checkedAt':now,'encounters':{}})
            core.write_json(path/'catalog.json',{'checkedAt':now,'data':{}})
            state={'targets':{'1-mythic':job(1,43),'2-mythic':job(2,20)}}
            for i in (1,2):
                entry=state['targets'][f'{i}-mythic']
                core.write_json(path/'targets'/f'{i}-mythic'/entry['version']/'1/job.json',entry)
            core.write_json(path/'state.json',state)
            def collect(client,target,job,folder,wanted,max_pages,hotfix):
                calls.append((target['encounterID'],len(job.get('samples',[])),wanted))
                job.update(status='complete',samples=['a']*wanted,sampleCount=wanted,completedAt=now)
            with patch.object(current,'current_encounters',return_value={3445:encounter()}),\
                 patch.object(current,'targets_from_catalog',return_value=(targets,[])),\
                 patch.object(current.core,'external_path',return_value=path),\
                 patch.object(current,'collect_target',side_effect=collect):
                current.main(['--state',folder])
            self.assertEqual(calls,[(2,20,25),(3,0,25),(1,43,50),(2,25,50),(3,25,50)])
            self.assertEqual({j['status'] for j in current.read_json(path/'state.json')['targets'].values()},{'complete'})

    def test_failed_request_does_not_keep_its_target_first(self):
        with tempfile.TemporaryDirectory() as folder:
            path=Path(folder);target=dict(encounter(),partition=1,frozen=False);now=current.time.time()
            core.write_json(path/'hotfixes.json',{'checkedAt':now,'encounters':{}})
            core.write_json(path/'catalog.json',{'checkedAt':now,'data':{}})
            with patch.object(current,'current_encounters',return_value={3445:encounter()}),\
                 patch.object(current,'targets_from_catalog',return_value=([target],[])),\
                 patch.object(current.core,'external_path',return_value=path),\
                 patch.object(current,'collect_target',side_effect=current.requests.RequestException('broken')):
                with self.assertRaises(current.requests.RequestException):current.main(['--state',folder])
            self.assertEqual(current.read_json(path/'state.json')['targets']['3445-mythic']['status'],'failed')

    def test_outdated_ranking_page_continues_with_the_next_page(self):
        with tempfile.TemporaryDirectory() as folder:
            def discover(client,partition,page,samples,target,newer_than,killed_after,outdated):
                self.assertEqual(killed_after,(1000+86400)*1000)
                if page==1:
                    outdated.append(('old',1))
                    return []
                return [('new',1),('new',2),('new',3)]
            job={'version':'v','cacheGeneration':'g'}
            kills=[sample(),sample(100000),sample(200000)]
            for kill in kills:kill['report']['startTime']+=10**9
            with patch.object(current.core,'discover',side_effect=discover),patch.object(current,'capture_target',side_effect=kills):
                current.collect_target(Mock(),dict(encounter(),partition=1),job,Path(folder),3,5,{'date':1000,'digest':'d'})
            self.assertEqual((job['status'],job['page'],job['rejected']),('complete',2,[]))

    def test_dungeon_rankings_are_not_skipped_by_date(self):
        # WCL dates a Mythic+ ranking up to days away from the boss pull.
        with tempfile.TemporaryDirectory() as folder:
            job={'version':'v','cacheGeneration':'g'}
            with patch.object(current.core,'discover',return_value=[]) as discover:
                current.collect_target(Mock(),dict(encounter(),partition=1,dungeon=True),job,Path(folder),3,5,{'date':1000,'digest':'d'})
            self.assertEqual(discover.call_args.args[6],0)
            self.assertEqual(job['status'],'insufficient-samples')

    def partial_job(self,path,kills,status='pending'):
        target=dict(encounter(),partition=1);version=current.fingerprint(target,{});folder=path/'job'
        for i in range(kills):core.write_json(folder/f'kill-{i}.json',sample(i*100000))
        state={'targets':{'3445-mythic':{'status':status,'version':version,'folder':'job','samples':[f'kill-{i}.json' for i in range(kills)]}}}
        return target,state

    def test_partial_targets_publish_from_25_kills(self):
        for kills,status,published in ((24,'pending',False),(25,'pending',True),(25,'invalid',True),(40,'insufficient-samples',True)):
            with self.subTest(kills=kills,status=status),tempfile.TemporaryDirectory() as folder:
                path=Path(folder);data=path/'data';data.mkdir()
                target,state=self.partial_job(path,kills,status)
                current.save_partial_datasets(path,state,[target],{'encounters':{}})
                with patch.object(current,'DATA',data):changes=current.publish(state,path)
                self.assertEqual(changes,[f'- Added: Entombed Sentinels (Dungeon), Mythic, Retail: {kills} kills'] if published else [])
                if published:
                    entry=current.read_json(data/'collection.json')['Retail']['3445-mythic']
                    self.assertEqual((entry['status'],entry['sampleCount']),('partial',kills))
                    self.assertTrue(current.needs_refresh(entry,dict(target,frozen=False),entry['version'],100,0,0))

    def test_partial_kills_from_before_a_hotfix_are_not_published(self):
        with tempfile.TemporaryDirectory() as folder:
            path=Path(folder);target,state=self.partial_job(path,30)
            current.save_partial_datasets(path,state,[target],{'encounters':{'3445':{'digest':'new','date':1}}})
            self.assertNotIn('sampleCount',state['targets']['3445-mythic'])

    def test_recollection_does_not_replace_a_larger_dataset_of_the_same_version(self):
        with tempfile.TemporaryDirectory() as folder:
            path=Path(folder);data=path/'data';data.mkdir()
            target,state=self.partial_job(path,30);version=state['targets']['3445-mythic']['version']
            current.save_partial_datasets(path,state,[target],{'encounters':{}})
            core.write_json(data/'collection.json',{'Retail':{'3445-mythic':{'version':version,'sampleCount':60}}})
            with patch.object(current,'DATA',data):self.assertEqual(current.publish(state,path),[])
            core.write_json(data/'collection.json',{'Retail':{'3445-mythic':{'version':'before hotfix','sampleCount':100}}})
            with patch.object(current,'DATA',data):self.assertEqual(len(current.publish(state,path)),1)

    def test_budget_stop_saves_partial_dataset(self):
        with tempfile.TemporaryDirectory() as folder:
            path=Path(folder);now=current.time.time()
            target,state=self.partial_job(path,25);target['frozen']=False
            core.write_json(path/'state.json',state)
            core.write_json(path/'hotfixes.json',{'checkedAt':now,'encounters':{}})
            core.write_json(path/'catalog.json',{'checkedAt':now,'data':{}})
            with patch.object(current,'current_encounters',return_value={3445:encounter()}),\
                 patch.object(current,'targets_from_catalog',return_value=([target],[])),\
                 patch.object(current.core,'external_path',return_value=path),\
                 patch.object(current,'needs_refresh',side_effect=current.BudgetStop('stop')):
                current.main(['--state',folder])
            self.assertEqual(current.read_json(path/'state.json')['targets']['3445-mythic']['sampleCount'],25)

    def test_dungeon_casts_are_queried_only_within_boss_window(self):
        item=sample()
        run={'id':8,'encounterID':999,'difficulty':10,'kill':True,'startTime':0,'endTime':90000,
             'keystoneLevel':12,'phaseTransitions':[{'id':2,'startTime':30000}],'dungeonPulls':[
                 {'id':1,'encounterID':0,'kill':False,'startTime':1000,'endTime':20000},
                 {'id':2,'encounterID':3445,'kill':True,'startTime':30000,'endTime':60000}]}
        report=item['report'];report['fights']=[run];report['phases']=[{'encounterID':3445,'phases':[{'id':1}]}]
        client=Mock();client.query.side_effect=[{'reportData':{'report':report}},
            {'reportData':{'report':{'revision':1,'events':{'data':[], 'actors':[], 'abilities':[], 'nextPageTimestamp':None}}}}]
        target=dict(encounter(),dungeon=True,rankingID=999,difficultyID=10)
        result=current.capture_target(client,'synthetic',8,target)
        variables=client.query.call_args_list[1].args[1]
        self.assertEqual((variables['start'],variables['end'],variables['ids']),(30000,60000,[8]))
        self.assertEqual(result['fight']['encounterID'],3445)
        self.assertEqual(result['fight']['phaseTransitions'],[])
        result['events'] = [{'type':'cast','timestamp':41000,'sourceID':2,'abilityGameID':123}]
        result['report']['masterData'] = sample()['report']['masterData']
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

    def affected(self, bullets, label='Hyjal Summit', edition='Forever'):
        names={3337:'Bandalar, Summit Guardian',3341:'Priestess of the Eclipse',3348:'Nythus the Dreambound',3349:'The Wild King'}
        entries={i:dict(encounter(),encounterID=i,name=name,instanceName='Hyjal Summit') for i,name in names.items()}
        entries[3341]['aliases']=['Anara Chillwind']
        entries[3490]=dict(encounter(),encounterID=3490,name='Sonya Darkhallow',instanceName='The Barrow Deeps')
        page=f'''<div class="detail"><p>December 17, 2026</p><p><strong>Dungeons and Raids</strong></p><ul>
        <li><strong>{label}</strong><ul>{bullets}</ul></li></ul></div>'''
        return sorted(int(key) for key in hotfixes.parse_notes(page,entries,edition))

    def test_short_boss_names_and_aliases_affect_only_their_boss(self):
        self.assertEqual(self.affected('<li><strong>Bandalar</strong><ul><li>Changed.</li></ul></li>'),[3337])
        self.assertEqual(self.affected('<li><strong>Anara Chillwind</strong><ul><li>Changed.</li></ul></li>'),[3341])

    def test_partial_words_are_not_short_boss_names(self):
        with self.assertLogs('boss-timings','WARNING'):
            self.assertEqual(self.affected('<li><strong>Band</strong><ul><li>Changed.</li></ul></li>'),[])

    def test_bosses_nested_below_another_boss_are_affected_too(self):
        self.assertEqual(self.affected('<li><strong>Nythus</strong><ul><li>Reverted.</li><li><strong>The Wild King</strong><ul><li>Health.</li></ul></li></ul></li>'),[3348,3349])

    def test_unrecognized_names_are_reported_instead_of_resetting_the_raid(self):
        with self.assertLogs('boss-timings','WARNING') as logs:
            self.assertEqual(self.affected('<li><strong>Jereman</strong><ul><li>No longer despawns.</li></ul></li>'),[])
        self.assertIn('Jereman',logs.output[0])

    def test_notes_without_a_name_still_affect_the_whole_raid(self):
        self.assertEqual(self.affected('<li>All enemies deal less damage.</li>'),[3337,3341,3348,3349])

    def test_keystone_notes_can_name_a_dungeon(self):
        self.assertEqual(self.affected('<li><strong>The Barrow Deeps</strong><ul><li>Changed.</li></ul></li>','Mythic+','Retail'),[3490])

    def refreshed(self, old, notes):
        reply=Mock(text='<a href="/news/1/hotfixes-november-6-2026">hotfix</a>')
        with patch.object(hotfixes.requests,'get',return_value=reply),patch.object(hotfixes,'parse_notes',return_value={'3445':[{'date':100,'text':t} for t in notes]}):
            return hotfixes.refresh({'encounters':{'3445':old}},{3445:encounter()})['encounters']['3445']

    def test_fewer_notes_on_the_same_day_are_no_new_hotfix(self):
        old={'date':100,'digest':'old','notes':['mine','other boss']}
        self.assertEqual(self.refreshed(old,['Mine']),old)
        self.assertNotEqual(self.refreshed(old,['Mine','Added later'])['digest'],'old')

    def test_configured_aliases_reach_the_hotfixes_but_not_the_targets(self):
        with tempfile.TemporaryDirectory() as folder:
            config=Path(folder)/'config.json';core.write_json(config,{'encounters':{'3445':{'aliases':['Sentinel']}}})
            with patch.object(current,'CONFIG',config),patch.object(current,'refresh_hotfixes',return_value={'encounters':{}}) as refresh,\
                 patch.object(current,'current_encounters',return_value={3445:encounter()}),patch.object(current,'fetch_catalog',return_value=catalog()):
                run=current.prepare(Mock(),Path(folder),'Retail',SimpleNamespace(offline=False,refresh_metadata=True))
            self.assertEqual(refresh.call_args.args[1][3445]['aliases'],['Sentinel'])
            self.assertTrue(run['targets'])
            self.assertFalse([t for t in run['targets'] if 'aliases' in t])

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
