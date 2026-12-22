"""Fetch the same kills with and without WCL's masterData and compare the normalized casts.

Maintainer-run live check; needs WCL_CLIENT_ID and WCL_CLIENT_SECRET. Publishes nothing and
changes no collected kills. Uses the collector's state directory for its catalogs and point budget.
"""
import argparse
from collections import Counter
import logging
from pathlib import Path
import sys
import tempfile

import requests

import bossTimingsCurrent as current
import bossTimingsFetcher as core

# (edition, encounter ID, difficulty, kills, note). Encounter None uses the edition's first target.
CHECKS = (
    ('Retail', 3445, 'mythic', 1, 'raid boss'),
    ('Retail', 2124, 'mythic', 1, 'Mythic+ boss'),
    ('Retail', 2126, 'mythic', 1, 'Galvazzt, boss-or-name filter'),
    ('Retail', 2127, 'mythic', 1, 'Avatar of Sethraliss, all-enemies filter'),
    ('Forever', None, None, 1, 'first target'),
    ('Mists', None, None, 1, 'first target'),
    ('Wrath', None, None, 1, 'first target'),
)
ATTEMPTS = 5
MASTER_DATA = 'masterData { gameVersion actors(type:"NPC") { id gameID name type subType } abilities { gameID name } } '
log = logging.getLogger('boss-timings')


class CompareClient(current.BudgetClient):
    """Requests kills in the old format on demand and counts the source types of the new one."""
    old = False
    master = None

    def __init__(self, *args):
        super().__init__(*args)
        self.types = Counter()

    def query(self, body, variables, cache=True, convert=None):
        if self.old:
            text = body[1].replace('masterData { gameVersion } ', MASTER_DATA)
            text = text.replace('useAbilityIDs:false,useActorIDs:false', 'useAbilityIDs:true,useActorIDs:true')
            data = super().query((body[0], text), variables, cache, old_casts if convert else None)
            report = (data.get('reportData') or {}).get('report') or {}
            if 'masterData' in report:
                # The capture code replaces the NPC and spell lists, so keep the ones WCL sent.
                self.master = dict(report['masterData'])
            return data
        return super().query(body, variables, cache, self.counted(convert) if convert else None)

    def counted(self, convert):
        def count_and_convert(data):
            for event in data['reportData']['report']['events']['data']:
                source = event.get('source')
                self.types[source['type'] if source else 'no source'] += 1
            return convert(data)
        return count_and_convert


def old_casts(data):
    """The capture code expects lists of NPCs and spells; the old format has them in the report instead."""
    data['reportData']['report']['events'].update(actors=[], abilities=[])
    return data


def capture_old(client, code, fight_id, target):
    client.old = True
    try:
        sample = current.capture_target(client, code, fight_id, target)
    finally:
        client.old = False
    sample['report']['masterData'] = client.master
    core.normalize(sample, target)
    return sample


def outcome(sample, target, actor_filter):
    try:
        return core.normalize(sample, target, actor_filter=actor_filter)
    except (ValueError, KeyError, TypeError) as error:
        return f'{type(error).__name__}: {error}'


def compare(old, new, target):
    """The automatic filter must agree, and every fixed one too, since they depend on NPC types and names."""
    return [actor_filter or 'automatic' for actor_filter in (None,) + core.ACTOR_FILTERS
            if outcome(old, target, actor_filter) != outcome(new, target, actor_filter)]


def check(client, target, kills):
    """Returns the number of kills compared and of those that differ."""
    compared = differing = 0
    client.namespace = 'rankings'
    refs = core.discover(client, target['partition'], 1, ATTEMPTS + kills, target,
                         (current.time.time() - current.ARCHIVE_AGE) * 1000)
    client.namespace = 'events'
    for code, fight_id in refs:
        if compared == kills:
            break
        try:
            old = capture_old(client, code, fight_id, target)
        except current.BudgetStop:
            raise
        except (ValueError, KeyError, TypeError) as error:
            log.info('  %s:%s skipped, not usable in the old format either: %s', code, fight_id, error)
            continue
        compared += 1
        try:
            new = current.capture_target(client, code, fight_id, target)
        except current.BudgetStop:
            raise
        except (ValueError, KeyError, TypeError) as error:
            log.error('  %s:%s DIFFERENT: the new format failed: %s: %s', code, fight_id, type(error).__name__, error)
            differing += 1
            continue
        different = compare(old, new, target)
        if different:
            differing += 1
            log.error('  %s:%s DIFFERENT with filters: %s', code, fight_id, ', '.join(different))
        else:
            result = core.normalize(new, target)
            log.info('  %s:%s identical: %d casts, filter %s', code, fight_id,
                     sum(len(s['casts']) for s in result['stages'].values()), result['actorFilter'])
    return compared, differing


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--state', default=current.DEFAULT_STATE)
    parser.add_argument('--max-points', type=float, default=float('inf'))
    parser.add_argument('--edition', choices=sorted({c[0] for c in CHECKS}), action='append', help='Only run the checks of this edition')
    args = parser.parse_args()
    args.edition, selected = 'Retail', args.edition
    vars(args).update(max_requests=float('inf'), reserve_points=0, request_interval=1, offline=False, refresh_metadata=False)
    root = core.external_path(args.state)
    problems, prepared = [], {}
    # The cache is temporary, so every run counts the source types again.
    with current.state_lock(root), tempfile.TemporaryDirectory() as cache:
        client = CompareClient(root, args)
        try:
            for edition, encounter, difficulty, kills, note in CHECKS:
                if selected and edition not in selected:
                    continue
                log.info('%s, %s', edition, note)
                try:
                    if edition not in prepared:
                        prepared[edition] = current.prepare(client, root, edition, args)['targets']
                    client.use(edition, Path(cache) / edition)
                    target = next((t for t in prepared[edition] if encounter in (None, t['encounterID'])
                                   and difficulty in (None, t['difficulty'])), None)
                    if not target:
                        raise ValueError('no such target in the current catalog')
                    log.info('  %s, %s', target['name'], target['difficulty'])
                    compared, differing = check(client, target, kills)
                    if differing or compared < kills:
                        problems.append(f'{edition}, {note}: {differing} different, {compared} of {kills} compared')
                except current.BudgetStop:
                    raise
                except (ValueError, KeyError, TypeError, requests.RequestException) as error:
                    problems.append(f'{edition}, {note}: {type(error).__name__}: {error}')
        except current.BudgetStop as error:
            problems.append(f'Stopped before all checks ran: {error}')
    log.info('Source types seen: %s', dict(client.types))
    for problem in problems:
        log.error('%s', problem)
    log.info('RESULT: %s', 'FAILED' if problems else 'all checked kills are identical')
    return 1 if problems else 0


if __name__ == '__main__':
    logging.basicConfig(level=logging.INFO, format='%(levelname)s: %(message)s')
    sys.exit(main())
