"""The live comparison of the old and new cast format, against synthetic responses."""
import copy
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

import bossTimingsCurrent as current
import compareCastFormats as compare
from test_bossTimingsCurrent import args, encounter
from test_bossTimingsNamedEvents import FakeWcl, rich_sample


class BothFormats(FakeWcl):
    def post(self, url, json=None, **kwargs):
        reply, query = super().post(url, json=json, **kwargs), json['query']
        data = reply.json.return_value['data']
        if 'fightRankings' in query:
            data['worldData'] = {'encounter': {'id': 3445, 'zone': {'id': 53}, 'journalID': 0,
                                               'fightRankings': {'rankings': [{'report': {'code': 'a', 'fightID': 1}}]}}}
        if 'useActorIDs:true' in query:
            data['reportData']['report']['events']['data'] = copy.deepcopy(self.item['events'])
        if 'actors(' in query:
            data['reportData']['report']['masterData'] = copy.deepcopy(self.item['report']['masterData'])
        return reply


class CompareTests(unittest.TestCase):
    def check(self, wcl):
        with tempfile.TemporaryDirectory() as folder, patch.object(current.time, 'sleep'):
            client = compare.CompareClient(Path(folder), args(max_points=10**6, reserve_points=0))
            client.token, client.session = 'synthetic', wcl
            return compare.check(client, dict(encounter(), partition=1), 1), client.types

    def test_matching_kills_are_identical(self):
        wcl = BothFormats(rich_sample())
        result, types = self.check(wcl)
        self.assertEqual(result, (1, 0))
        self.assertEqual((wcl.count('actors('), wcl.count('useActorIDs:true'), wcl.count('useActorIDs:false')), (1, 1, 1))
        self.assertEqual(set(types), {'Boss', 'NPC', 'Druid', 'no source'})

    def test_differences_and_unknown_types_are_reported(self):
        for field, value in (('name', 'Entombed Sentinels'), ('type', 'Creature'), ('guid', 5)):
            wcl = BothFormats(rich_sample())
            for event in wcl.pages[0]:
                if event.get('source', {}).get('id') == 3:
                    event['source'][field] = value
            with self.subTest(field=field), self.assertLogs('boss-timings', 'ERROR'):
                self.assertEqual(self.check(wcl)[0], (1, 1))


if __name__ == '__main__': unittest.main()
