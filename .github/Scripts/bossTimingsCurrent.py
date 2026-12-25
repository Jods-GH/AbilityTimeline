"""Resumable current-content WCL collection. Run via bossTimingsFetcher.py --current."""
import argparse
from contextlib import contextmanager
import hashlib
import json
import logging
import os
from pathlib import Path
import re
import time

import requests
import bossTimingsFetcher as core
from bossTimingsEditions import EDITIONS
from bossTimingsHotfixes import name_key, refresh as refresh_hotfixes

log = logging.getLogger('boss-timings')
ALGORITHM = 3
DATA = core.ROOT / 'Data/BossTimings'
CONFIG = Path(__file__).with_name('bossTimingsConfig.json')
DEFAULT_STATE = str(Path(os.environ.get('LOCALAPPDATA', Path.home() / '.local/share')) / 'AbilityTimeline-WCL')
# Failed targets wait a day before retrying, unless the collector code changed since.
COLLECTOR = hashlib.sha256(b''.join(Path(__file__).with_name(name).read_bytes().replace(b'\r\n', b'\n') for name in
    ('bossTimingsCurrent.py', 'bossTimingsFetcher.py', 'bossTimingsEditions.py'))).hexdigest()
ZONE_FIELDS = ('id name frozen expansion { id name } partitions { id default } '
               'difficulties { id name } encounters { id name journalID }')
CATALOG = ('', 'worldData { zones { ' + ZONE_FIELDS + ' } }')


# A target stops once this many fights in a row are rejected for the same reason,
# or REJECT_ANY_LIMIT in a row for any reasons.
REJECT_STREAK_LIMIT = 10
REJECT_ANY_LIMIT = 20
# Targets are published from this many kills on, while collection continues to the full sample count.
PUBLISH_SAMPLES = 25
# Collects every edition in one run, sharing the request and point limits.
AUTO = 'Auto'
# WCL archives reports after two years; their fights can no longer be read without a subscription.
ARCHIVE_AGE = 2 * 365 * 86400
FILTER_NOTES = {
    'boss-or-name': ' (WCL classifies no caster as Boss; uses the NPC named like the encounter)',
    'all-enemies': ' (WCL classifies no caster as Boss and no NPC is named like the encounter; uses casts from all enemy NPCs, adds included)',
}


class BudgetStop(ValueError):
    pass


class ReportUnavailable(ValueError):
    """A ranked report that is private, deleted or archived; skip that fight, not the run."""



def read_json(path, default=None):
    return json.loads(path.read_text(encoding='utf-8-sig')) if path.exists() else default


def check_response(response, what):
    if not response.ok:
        log.error('%s failed: HTTP %d from %s: %s', what, response.status_code, response.url, response.text[:500])
    response.raise_for_status()


def digest(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True).encode()).hexdigest()


@contextmanager
def state_lock(directory):
    directory.mkdir(parents=True, exist_ok=True)
    path = directory / 'collector.lock'
    try:
        handle = path.open('x', encoding='utf-8')
    except FileExistsError:
        raise ValueError(f'Another collector owns {path}; after a crash remove it only when no collector is running')
    try:
        with handle:
            handle.write(str(os.getpid()))
        yield
    finally:
        path.unlink()


class BudgetClient(core.Client):
    """Shared durable hourly allowance plus account headroom; no automatic retries."""
    def __init__(self, directory, args, budget_directory=None):
        super().__init__(directory / 'cache', args.max_requests, args.max_points, args.offline)
        self.args = args
        self.budget_path = (budget_directory or directory) / 'budget.json'
        edition = getattr(args, 'edition', 'Retail')
        self.use('Retail' if edition == AUTO else edition, directory)
        self.budget = read_json(self.budget_path, {})
        self.last_request = 0
        self.initialized = False
        self.namespace = ''

    def use(self, edition, directory):
        """Send the next requests to this edition's site and cache them in its directory."""
        self.host = EDITIONS[edition]['host']
        self.directory = directory

    def query(self, body, variables, cache=True, convert=None):
        payload = [body, variables]
        path = self.directory / 'cache' / self.namespace / (digest(payload) + '.json')
        if cache and path.exists():
            return read_json(path)
        if self.offline:
            raise ValueError('Offline cache miss')
        if not self.initialized and body != ('', ''):
            self.query(('', ''), {}, cache=False)
        # Another edition's client may have spent points since the last request.
        self.budget = read_json(self.budget_path, {})
        now = time.time()
        if now < self.budget.get('blockedUntil', 0):
            raise BudgetStop('WCL cooldown active; rerun after ' + time.ctime(self.budget['blockedUntil']))
        if now >= self.budget.get('resetAt', 0):
            self.budget = {'resetAt': now + 3600, 'spent': 0, 'estimate': 10}
        estimate = max(10, self.budget.get('estimate', 10))
        if self.requests >= self.max_requests:
            raise BudgetStop(f'Request limit {self.max_requests} reached; progress saved')
        if self.budget.get('spent', 0) + estimate > self.max_points:
            raise BudgetStop(f'Shared hourly budget reached ({self.budget.get("spent", 0):.2f} spent + {estimate:.2f} reserved > {self.max_points}); progress saved, resume after the reset')
        if self.initialized and self.budget.get('remaining', float('inf')) < self.args.reserve_points + estimate:
            raise BudgetStop(f'WCL account points used up ({self.budget["remaining"]:.2f} points left, next request reserves {estimate:.2f}, keeping {self.args.reserve_points}); progress saved')
        delay = max(0, self.args.request_interval - (time.monotonic() - self.last_request))
        if delay:
            time.sleep(delay)
        if not self.token:
            client_id, secret = os.environ.get('WCL_CLIENT_ID'), os.environ.get('WCL_CLIENT_SECRET')
            if not client_id or not secret:
                raise ValueError('Set WCL_CLIENT_ID and WCL_CLIENT_SECRET in the environment')
            response = self.session.post(core.TOKEN, auth=(client_id, secret),
                                         data={'grant_type': 'client_credentials'}, timeout=30)
            check_response(response, 'WCL token request')
            self.token = response.json()['access_token']
        # Charge before sending so crashes, timeouts and errors cannot bypass the budget.
        self.budget['spent'] = self.budget.get('spent', 0) + estimate
        core.write_json(self.budget_path, self.budget)
        self.requests += 1
        self.last_request = time.monotonic()
        rate_fields = core.RATE[:-2] + ' currentRequest databaseLimitPerHour databasePointsSpentThisHour }'
        query = 'query(' + body[0] + '){ ' + rate_fields + ' ' + body[1] + ' }' if body[0] else '{ ' + rate_fields + ' ' + body[1] + ' }'
        response = self.session.post("https://" + self.host + "/api/v2/client", json={'query': query, 'variables': variables},
                                     headers={'Authorization': 'Bearer ' + self.token}, timeout=60)
        if response.status_code == 429:
            retry = response.headers.get('Retry-After', '')
            self.budget['blockedUntil'] = time.time() + (max(60, float(retry)) if retry.isdigit() else 3600)
            core.write_json(self.budget_path, self.budget)
            raise BudgetStop('WCL returned 429; cooldown saved without retrying')
        check_response(response, 'WCL query on ' + self.host)
        result = response.json()
        rate = (result.get('data') or {}).get('rateLimitData')
        if rate:
            cost = core.finite(rate['currentRequest']['total'])
            self.budget['spent'] += max(cost, 0) - estimate
            self.budget['estimate'] = max(estimate, cost * 2)
            self.budget['remaining'] = rate['limitPerHour'] - rate['pointsSpentThisHour']
            core.write_json(self.budget_path, self.budget)
            log.info('WCL requests %d/%s; shared hourly budget %.2f/%.2f; account %.2f/%d; database %.2f/%d',
                     self.requests, self.max_requests, self.budget['spent'], self.max_points,
                     rate['pointsSpentThisHour'], rate['limitPerHour'],
                     rate['databasePointsSpentThisHour'], rate['databaseLimitPerHour'])
        if result.get('errors'):
            messages = [e.get('message', 'unknown error') for e in result['errors']]
            # WCL limits database points per hour separately from the account points.
            if any('no database points remaining' in m for m in messages):
                raise BudgetStop('WCL database points exhausted; progress saved, resume after the reset')
            if all('permission to view this report' in m or 'report has been archived' in m for m in messages):
                raise ReportUnavailable('WCL report unavailable: ' + '; '.join(messages))
            raise requests.RequestException('WCL GraphQL on ' + self.host + ': ' + '; '.join(messages))
        if not rate:
            raise requests.RequestException('Missing WCL rate information from ' + self.host + '; refusing further requests')
        self.initialized = True
        data = result['data']
        data.pop('rateLimitData', None)
        if convert:
            data = convert(data)
        if cache:
            core.write_json(path, data)
        return data


def current_encounters(edition="Retail"):
    """Read the maintained generated Lua format without executing addon code."""
    text = (core.ROOT / f'Data/Encounters/{edition}.lua').read_text(encoding='utf-8')
    instances, rest = text.split('private.Encounters = {', 1)
    encounter_text, current = rest.split('private.CurrentInstances = {', 1)
    names = {int(i): json.loads('"' + name + '"') for i, name in
             re.findall(r'\[(\d+)\] = \{ name = "((?:\\.|[^"\\])*)"', instances)}
    entries = {}
    for line in encounter_text.splitlines():
        match = re.search(r'\[(\d+)\] = \{ name = "((?:\\.|[^"\\])*)", map = (\d+)', line)
        if match:
            encounter, name, map_id = match.groups()
            journal = re.search(r'journalEncounterID = (\d+)', line)
            entries[int(encounter)] = {'edition': edition, 'encounterID': int(encounter),
                'name': json.loads('"' + name + '"'), 'mapID': int(map_id),
                'journalID': int(journal[1]) if journal else 0, 'instanceName': names[int(map_id)]}
    ids = [int(i) for group in re.findall(r'encounters = \{ ([\d, ]+) \}', current)
           for i in re.findall(r'\d+', group)]
    if not ids or any(i not in entries for i in ids):
        raise ValueError('Unrecognized current encounter data')
    return {i: entries[i] for i in ids}


def live_edition_zone(zone):
    return not zone['frozen'] and not re.search(r'\bPTR\b', zone['name'], re.IGNORECASE)


def fetch_catalog(client, edition):
    if edition not in ('Wrath', 'TBC'):
        return client.query(CATALOG, {}, cache=False)
    # Nested expansion zones include the current sites omitted by worldData.zones.
    data = client.query(('', 'worldData { expansions { id name zones { ' + ZONE_FIELDS + ' } } }'),
                        {}, cache=False)['worldData']
    name = EDITIONS[edition]['expansion']
    expansions = [e for e in data['expansions'] or [] if name_key(e['name']) == name_key(name)]
    if len(expansions) != 1:
        raise ValueError(f'{edition}: no unique WCL expansion {name}; refusing archived catalog fallback')
    expansion = expansions[0]
    zones = []
    for zone in expansion['zones'] or []:
        if zone['expansion']['id'] != expansion['id'] or name_key(zone['expansion']['name']) != name_key(name):
            raise ValueError(f'{edition}: WCL returned a zone from another expansion')
        if not live_edition_zone(zone):
            continue
        zones.append(zone)
        log.info('%s catalog: %s (zone %d), default partitions %s', edition, zone['name'], zone['id'],
                 [p['id'] for p in zone['partitions'] or [] if p['default']])
    if not zones:
        raise ValueError(f'{edition}: no active non-PTR zones in {name}; refusing archived catalog fallback')
    return {'worldData': {'zones': zones}}


def targets_from_catalog(encounters, catalog, config):
    targets, missing = [], []
    for encounter in encounters.values():
        override = config.get('encounters', {}).get(str(encounter['encounterID']), {})
        edition = encounter['edition']
        settings = EDITIONS[edition]
        matches = []
        for zone in catalog['worldData']['zones']:
            if edition in ('Wrath', 'TBC') and not live_edition_zone(zone):
                continue
            if settings.get('expansion') and name_key((zone.get('expansion') or {}).get('name', '')) != name_key(settings['expansion']):
                continue
            if override.get('zoneID') and zone['id'] != override['zoneID']:
                continue
            for ranked in zone['encounters'] or []:
                direct = ranked['id'] == encounter['encounterID'] and ranked['journalID'] in (0, encounter['journalID'])
                if edition != 'Retail':
                    direct = direct or name_key(ranked['name']) == name_key(encounter['name'])
                dungeon = edition == 'Retail' and name_key(ranked['name']) == name_key(encounter['instanceName'])
                if override.get('rankingID') == ranked['id']:
                    dungeon = override.get('dungeon', dungeon)
                    direct = not dungeon
                if direct or dungeon:
                    matches.append((zone, ranked, dungeon and not direct))
        # Multiple seasonal rankings need an explicit choice, never arbitrary cross-season mixing.
        active = [m for m in matches if not m[0]['frozen']]
        matches = active or matches
        if len(matches) != 1:
            missing.append({'encounterID': encounter['encounterID'], 'name': encounter['name'],
                            'reason': 'no unique WCL mapping', 'candidateZones': sorted({m[0]['id'] for m in matches})})
            continue
        zone, ranked, dungeon = matches[0]
        partitions = [p['id'] for p in zone['partitions'] or [] if p['default']]
        if len(partitions) != 1:
            missing.append({'encounterID': encounter['encounterID'], 'reason': 'no unique default partition'})
            continue
        difficulties = []
        for difficulty in zone['difficulties'] or []:
            name = name_key(difficulty['name'])
            mythic_plus = dungeon and difficulty['id'] == 10 and name in ('dungeon', 'mythic+', 'mythic plus', 'challenge mode')
            key = 'mythic' if mythic_plus else name
            if edition != 'Retail' and re.fullmatch(r'(10|20|25|40) player', name):
                key = 'normal'
            selected = override.get('difficulties', {})
            if selected and selected.get(key) != difficulty['id']:
                continue
            if key in ('normal', 'heroic', 'mythic') and (not dungeon or mythic_plus):
                difficulties.append((difficulty['id'], key))
        if not difficulties:
            missing.append({'encounterID': encounter['encounterID'], 'reason': 'no supported difficulty'})
        ambiguous = {key for _, key in difficulties if sum(k == key for _, k in difficulties) > 1}
        if ambiguous:
            missing.append({'encounterID': encounter['encounterID'], 'reason': 'ambiguous difficulty variants; configure difficulties override'})
        for difficulty, key in difficulties:
            if key in ambiguous:
                continue
            target = dict(encounter, zoneID=zone['id'], rankingID=ranked['id'], rankingJournalID=ranked['journalID'],
                          difficultyID=difficulty, difficulty=key, partition=partitions[0],
                          frozen=zone['frozen'], dungeon=dungeon, revision=override.get('revision', 1))
            if edition != 'Retail':
                target['fightEncounterID'] = ranked['id']
                if override.get('size'):
                    target['size'] = int(override['size'])
            targets.append(target)
    return targets, missing


def fingerprint(target, hotfix):
    fields = {k: v for k, v in target.items() if k not in ('frozen', 'name', 'instanceName')}
    return digest([ALGORITHM, fields, hotfix.get('digest', '')])


def needs_refresh(entry, target, version, samples, now, refresh_days):
    if target['edition'] in ('Wrath', 'TBC') and entry.get('apiHost') != EDITIONS[target['edition']]['host']:
        return True
    if target['edition'] not in ('Retail', 'Forever') and entry.get('status') == 'complete' and entry.get('revision', 1) == target.get('revision', 1) and entry.get('sampleCount', 0) >= samples:
        return False
    if entry.get('version') != version or entry.get('sampleCount', 0) < samples:
        return True
    return bool(not target['frozen'] and refresh_days and now - entry.get('completedAt', 0) >= refresh_days * 86400)


def collection_order(targets, state, hotfixes):
    """Finish partially collected targets first, then the longest untouched ones."""
    def order(target):
        job = state['targets'].get(f"{target['encounterID']}-{target['difficulty']}", {})
        version = fingerprint(target, hotfixes['encounters'].get(str(target['encounterID']), {}))
        if job.get('status') == 'pending' and job.get('samples') and job.get('version') == version:
            return 0, -len(job['samples'])
        return 1, job.get('lastAttempt', 0)
    return sorted(targets, key=order)


def check_cutoff(report, fight, cutoff):
    if report['startTime'] + fight['startTime'] < cutoff:
        raise ValueError('Kill predates the hotfix sampling cutoff')


def capture_target(client, code, fight_id, target, cutoff=0, game_version=None):
    if not target.get('dungeon'):
        return core.capture_fight(client, code, fight_id, target, game_version)
    body = ('$code:String!,$ids:[Int]!',
        'reportData { report(code:$code) { code revision startTime visibility zone { id } '
        + core.version_query(game_version) +
        'phases { encounterID phases { id } } '
        'fights(fightIDs:$ids) { id encounterID difficulty kill startTime endTime keystoneLevel '
        'phaseTransitions { id startTime } dungeonPulls { id encounterID kill startTime endTime } } } }')
    report = client.query(body, {'code': code, 'ids': [fight_id]})['reportData']['report']
    core.apply_version(report, game_version)
    if not report or report['visibility'] != 'public' or report['masterData']['gameVersion'] != 1:
        raise ValueError('Not a public Retail dungeon report')
    run = next((f for f in report['fights'] if f['id'] == fight_id), None)
    if not run or not run['kill'] or run['encounterID'] != target['rankingID'] or run['difficulty'] != target['difficultyID']:
        raise ValueError('Dungeon run does not match ranking target')
    pulls = [p for p in run['dungeonPulls'] or [] if p['encounterID'] == target['encounterID'] and p['kill']]
    if len(pulls) != 1:
        raise ValueError('Dungeon run must contain one successful pull for the requested boss')
    pull = pulls[0]
    check_cutoff(report, pull, cutoff)
    # Run-level phases describe dungeon boss order, not this boss's internal stages.
    # ReportDungeonPull has no phase-transition field; normalization uses stage 1.
    fight = dict(pull, difficulty=run['difficulty'], phaseTransitions=[])
    events = core.capture_casts(client, code, fight_id, report, pull['startTime'], pull['endTime'])
    return {'report': report, 'fight': fight, 'events': events, 'keystoneLevel': run['keystoneLevel']}


def save_dataset(target, job, folder, hotfix):
    capture = {'schemaVersion': 1, 'target': target, 'partition': target['partition'],
               'actorFilter': job.get('actorFilter', 'boss'),
               'samples': [read_json(folder / name) for name in job['samples']]}
    aggregate = core.aggregate(capture)
    aggregate['collectionFingerprint'] = job['version']
    aggregate['hotfix'] = hotfix
    if target.get('dungeon'):
        levels = [s['keystoneLevel'] for s in capture['samples']]
        aggregate['keystoneLevels'] = {'min': min(levels), 'max': max(levels)}
    core.write_json(folder / 'capture.json', capture)
    core.write_json(folder / 'aggregate.json', aggregate)
    job['sampleCount'] = aggregate['sampleCount']


def save_partial_datasets(directory, state, targets, hotfixes):
    """Prepare unfinished targets with enough kills of the current version for publication."""
    for target in targets:
        key = f"{target['encounterID']}-{target['difficulty']}"
        job = state['targets'].get(key, {})
        hotfix = hotfixes['encounters'].get(str(target['encounterID']), {})
        samples = len(job.get('samples', []))
        if job.get('status') == 'complete' or samples < PUBLISH_SAMPLES or samples == job.get('sampleCount') or job['version'] != fingerprint(target, hotfix):
            continue
        folder = directory / job['folder']
        try:
            save_dataset(target, job, folder, hotfix)
            core.write_json(folder / 'job.json', job)
        except (ValueError, KeyError, TypeError) as error:
            log.warning('%s: partial dataset not published: %s', key, error)


def collect_target(client, target, job, folder, wanted, max_pages, hotfix):
    samples = job.setdefault('samples', [])
    rejected = job.setdefault('rejected', [])
    refs = job.setdefault('refs', [])
    client.namespace = 'events'
    # Day-only hotfix timestamps: require kills after the whole UTC date,
    # avoiding mixed pre/post-hotfix samples from the announced day.
    cutoff = (hotfix['date'] + 86400) * 1000 if hotfix else 0
    while len(samples) < wanted:
        if not refs:
            page = job.get('page', 0) + 1
            if page > max_pages:
                job['status'] = 'insufficient-samples'
                return
            client.namespace = job['cacheGeneration']
            outdated = []
            # Raid rankings carry the exact kill time; Mythic+ ones can be days away from the boss pull.
            refs.extend([list(ref) for ref in core.discover(client, target['partition'], page, 100, target,
                                                            (time.time() - ARCHIVE_AGE) * 1000,
                                                            0 if target.get('dungeon') else cutoff, outdated)])
            client.namespace = 'events'
            job['page'] = page
            core.write_json(folder / 'job.json', job)
            if not refs and outdated:
                continue
            if not refs:
                job['status'] = 'insufficient-samples'
                return
        code, fight_id = refs[0]
        sample_path = folder / (f'{code}-{fight_id}.json')
        # A resumed target reads the rankings again, which list the kills it already has.
        if sample_path.name in samples:
            refs.pop(0)
            continue
        try:
            sample = capture_target(client, code, fight_id, target, cutoff, job.get('gameVersion'))
            check_cutoff(sample['report'], sample['fight'], cutoff)
            # The first accepted kill fixes the caster filter; later kills must fit it.
            normalized = core.normalize(sample, target, actor_filter=job.get('actorFilter'))
            # All kills of a target come from the same site, zone and ranking, so one version check is enough.
            job.setdefault('gameVersion', sample['report']['masterData']['gameVersion'])
            signature = [round((sample['report']['startTime'] + sample['fight']['startTime']) / 1000), round(normalized['duration'], 1)]
            if signature not in job.setdefault('signatures', []):
                core.write_json(sample_path, sample)
                samples.append(sample_path.name)
                job['signatures'].append(signature)
                if 'actorFilter' not in job:
                    job['actorFilter'] = normalized['actorFilter']
                    if job['actorFilter'] != 'boss':
                        log.warning('%s: WCL classifies no caster as Boss; using %s casts', target['name'], job['actorFilter'])
            job['rejectStreak'] = {'reason': '', 'count': 0, 'any': 0}
        except BudgetStop:
            raise
        except (ValueError, KeyError, TypeError) as error:
            rejected.append({'report': code, 'fight': fight_id, 'reason': str(error)})
            log.warning('%s: skipping fight: %s', target['name'], error)
            streak = job.get('rejectStreak') or {'reason': '', 'count': 0}
            streak = {'reason': str(error), 'count': streak['count'] + 1 if streak['reason'] == str(error) else 1,
                      'any': streak.get('any', 0) + 1}
            job['rejectStreak'] = streak
            if streak['count'] >= REJECT_STREAK_LIMIT or streak['any'] >= REJECT_ANY_LIMIT:
                refs.pop(0)
                job.update(status='invalid', stoppedEarly=True, error=(
                    f'Stopped after {REJECT_STREAK_LIMIT} consecutive fights rejected: {error}'
                    if streak['count'] >= REJECT_STREAK_LIMIT else
                    f'Stopped after {REJECT_ANY_LIMIT} consecutive fights rejected for varying reasons; last: {error}'))
                log.warning('%s: %s', target['name'], job['error'])
                return
        refs.pop(0)
        core.write_json(folder / 'job.json', job)
    save_dataset(target, job, folder, hotfix)
    job.update(status='complete', completedAt=time.time())


def publish(state, directory, edition="Retail"):
    loader = 'Current' if edition == 'Retail' else edition
    output = DATA / loader
    output.mkdir(parents=True, exist_ok=True)
    count, changes = 0, []
    published = read_json(DATA / 'collection.json', {'Retail': {}})
    for key, entry in state.get('targets', {}).items():
        folder = directory / entry['folder']
        if entry.get('status') != 'complete' and not entry.get('sampleCount'):
            continue
        old = published.get(edition, {}).get(key, {})
        # A recollection of the same version only replaces its published dataset once it has as many kills.
        if old.get('version') == entry.get('version') and old.get('sampleCount', 0) > entry.get('sampleCount', 0):
            continue
        capture = read_json(folder / 'capture.json')
        dataset = core.aggregate(capture)
        target = capture['target']
        if target['edition'] != edition:
            raise ValueError('Publication edition does not match capture')
        saved = read_json(folder / 'aggregate.json')
        for field in ('collectionFingerprint', 'hotfix', 'keystoneLevels'):
            if field in saved:
                dataset[field] = saved[field]
        encounter, difficulty = target['encounterID'], target['difficulty']
        text = core.PERMISSION_NOTICE + ('-- Generated WCL cast-success observations.\nlocal _, private = ...\n'
                'private.BossTimings = private.BossTimings or {}\n'
                f'private.BossTimings[{encounter}] = private.BossTimings[{encounter}] or {{}}\n'
                # a function, so the game only builds the datasets that are read (Util/BossTimings.lua)
                f'private.BossTimings[{encounter}]["{difficulty}"] = function() return ' + core.lua(dataset) + ' end\n')
        path = output / f'{encounter}-{difficulty}.lua'
        if not path.exists() or path.read_bytes() != text.encode('utf-8'):
            name = target.get('name', str(encounter)) + (f" ({target['instanceName']})" if target.get('instanceName') else '')
            changes.append(f"- {'Added' if not path.exists() else 'Updated'}: {name}, "
                           f"{difficulty.capitalize()}, {edition}: {dataset['sampleCount']} kills"
                           + FILTER_NOTES.get(dataset['actorFilter'], ''))
        temporary = path.with_suffix('.lua.tmp')
        temporary.write_text(text, encoding='utf-8', newline='\n')
        temporary.replace(path)
        published.setdefault(edition, {})[key] = {k: entry[k] for k in ('version', 'sampleCount', 'completedAt', 'revision') if k in entry}
        published[edition][key]['status'] = 'complete' if entry['status'] == 'complete' else 'partial'
        published[edition][key]['apiHost'] = EDITIONS[edition]['host']
        count += 1
    core.write_json(DATA / 'collection.json', published)
    # Keep previous published targets even after cache loss or partial collection.
    files = sorted(p.name for p in output.glob('*.lua') if re.fullmatch(r'\d+-(normal|heroic|mythic)\.lua', p.name))
    text = '<Ui xmlns="http://www.blizzard.com/wow/ui/">\n' + ''.join(f'  <Script file="{loader}\\{f}"/>\n' for f in files) + '</Ui>\n'
    temporary = DATA / (loader + '.xml.tmp')
    temporary.write_text(text, encoding='utf-8', newline='\n')
    temporary.replace(DATA / (loader + '.xml'))
    log.info('Published %d targets; retained %d total datasets', count, len(files))
    for line in changes:
        log.info('%s', line[2:])
    return changes


def stopped_targets(state, edition="Retail", since=0):
    lines = []
    for key, entry in state.get('targets', {}).items():
        if entry.get('stoppedEarly') and entry.get('status') == 'invalid' and entry.get('lastAttempt', 0) >= since:
            name = entry.get('name', key) + (f" ({entry['instanceName']})" if entry.get('instanceName') else '')
            lines.append(f"- {name}, {key.split('-')[1].capitalize()}, {edition}: {entry['error']}")
    return lines


def summary(changes, stopped):
    text = 'Boss timing datasets added or updated:\n' + ''.join(line + '\n' for line in changes or ['- None'])
    if stopped:
        text += (f'\nBoss timing targets stopped early in this run ({REJECT_STREAK_LIMIT} fights in a row rejected for the same reason '
                 f'or {REJECT_ANY_LIMIT} for any reasons; retried after a day or a collector change):\n' + ''.join(line + '\n' for line in stopped))
    return text


def edition_directory(root, edition):
    if edition == 'Retail':
        return root
    directory = root / 'editions' / edition
    return directory / EDITIONS[edition]['host'] if edition in ('Wrath', 'TBC') else directory


def prepare(client, root, edition, args):
    """Load one edition's saved state and refresh its hotfixes, catalog and targets."""
    directory = edition_directory(root, edition)
    directory.mkdir(parents=True, exist_ok=True)
    log.info('Collecting %s boss timings via %s; state %s', edition, EDITIONS[edition]['host'], directory)
    client.use(edition, directory)
    state = read_json(directory / 'state.json', {'targets': {}})
    encounters = current_encounters(edition)
    config = read_json(CONFIG, {})
    config = config.get('editions', {}).get(edition, config if edition == 'Retail' else {})
    published = read_json(DATA / 'collection.json', {}).get(edition, {})
    hotfix_path = directory / 'hotfixes.json'
    hotfixes = read_json(hotfix_path, {})
    if edition not in ('Retail', 'Forever'):
        hotfixes = {'encounters': {}}
    elif not args.offline and (args.refresh_metadata or time.time() - hotfixes.get('checkedAt', 0) >= 86400):
        try:
            # Aliases stay out of the encounters, whose fields decide if a target must be collected again.
            aliases = {int(i): e.get('aliases', []) for i, e in config.get('encounters', {}).items()}
            hotfixes = refresh_hotfixes(hotfixes, {i: dict(e, aliases=aliases.get(i, [])) for i, e in encounters.items()}, edition)
            hotfixes['checkedAt'] = time.time()
            core.write_json(hotfix_path, hotfixes)
        except (ValueError, requests.RequestException) as error:
            if not hotfixes:
                raise
            # checkedAt stays old, so the next run retries the refresh.
            log.warning('Hotfix refresh failed, keeping state from %s: %s', time.ctime(hotfixes.get('checkedAt', 0)), error)
    else:
        log.info('Using %s hotfix state checked %s', edition, time.ctime(hotfixes.get('checkedAt', 0)) if hotfixes.get('checkedAt') else 'never')
    if not hotfixes:
        raise ValueError('No hotfix state; first run must be online')
    catalog_path = directory / 'catalog.json'
    catalog = read_json(catalog_path, {})
    catalog_source = 'expansion-zones-v1' if edition in ('Wrath', 'TBC') else None
    if catalog_source and catalog.get('source') != catalog_source:
        if args.offline:
            raise ValueError('Edition catalog changed; run online once to refresh metadata')
        catalog = {}
    if not catalog or (not args.offline and (args.refresh_metadata or edition in ('Retail', 'Forever', 'Wrath', 'TBC') and time.time() - catalog['checkedAt'] >= 86400)):
        catalog = {'checkedAt': time.time(), 'source': catalog_source, 'data': fetch_catalog(client, edition)}
        core.write_json(catalog_path, catalog)
    targets, missing = targets_from_catalog(encounters, catalog['data'], config)
    core.write_json(directory / 'coverage.json', {'targets': targets, 'unmapped': missing})
    log.info('Current %s: %d encounters, %d mapped difficulty targets, %d unmapped; see coverage.json', edition, len(encounters), len(targets), len(missing))
    for issue in missing:
        log.warning('%s: %s', issue.get('name', issue['encounterID']), issue['reason'])
    return {'edition': edition, 'directory': directory, 'state': state, 'published': published,
            'hotfixes': hotfixes, 'targets': targets}


def collect(client, run, args, goal):
    """Bring every target of one prepared edition to the goal; finished ones need no requests."""
    edition, directory, state, hotfixes = run['edition'], run['directory'], run['state'], run['hotfixes']
    client.use(edition, directory)
    for target in collection_order(run['targets'], state, hotfixes):
        if args.encounter and target['encounterID'] not in args.encounter or args.difficulty and target['difficulty'] not in args.difficulty:
            continue
        key = f"{target['encounterID']}-{target['difficulty']}"
        log.info('%s: %s, %s; zone %d, ranking %d, partition %d', edition, target['name'],
                 target['difficulty'], target['zoneID'], target.get('rankingID', target['encounterID']), target['partition'])
        old = state['targets'].get(key) or run['published'].get(key, {})
        hotfix = hotfixes['encounters'].get(str(target['encounterID']), {})
        version = fingerprint(target, hotfix)
        if not needs_refresh(old, target, version, goal, time.time(), args.refresh_days):
            log.info('%s: unchanged, skipping', key)
            continue
        if old.get('version') == version and old.get('status') in ('insufficient-samples', 'invalid') and old.get('collector') == COLLECTOR and time.time() - old.get('lastAttempt', 0) < 86400:
            log.info('%s: %s on %s, retrying after a day', key, old['status'], time.ctime(old.get('lastAttempt', 0)))
            continue
        # A target stopped by rejections keeps its kills; its rankings are read again, since they may be outdated.
        resumed = old.get('version') == version and old.get('status') == 'invalid' and old.get('stoppedEarly')
        fresh = not resumed and (old.get('version') != version or old.get('status') in ('complete', 'insufficient-samples', 'invalid'))
        generation = str(int(time.time())) if fresh else old.get('generation', str(int(time.time())))
        folder = directory / 'targets' / key / version / generation
        job = read_json(folder / 'job.json', {'version': version, 'generation': generation, 'cacheGeneration': 'rankings/' + version + '/' + generation})
        if resumed:
            for field in ('stoppedEarly', 'error', 'rejectStreak', 'rejected', 'refs', 'page'):
                job.pop(field, None)
            job['cacheGeneration'] = 'rankings/' + version + '/' + str(int(time.time()))
        job.update(apiHost=client.host, revision=target.get('revision', 1), folder=str(folder.relative_to(directory)), lastAttempt=time.time(), status='pending', collector=COLLECTOR,
                   name=target['name'], instanceName=target['instanceName'])
        state['targets'][key] = job
        try:
            collect_target(client, target, job, folder, goal, args.max_pages, hotfix)
            if job['status'] == 'complete' and goal < args.samples:
                job['status'] = 'pending'
        except BudgetStop:
            raise
        except requests.RequestException:
            # Fatal for the edition; keeps the samples but lets other targets go first next time.
            job['status'] = 'failed'
            raise
        except (ValueError, KeyError, TypeError) as error:
            job.update(status='invalid', error=str(error))
            log.warning('%s: %s', key, error)
        finally:
            core.write_json(folder / 'job.json', job)
            core.write_json(directory / 'state.json', state)


def save(run):
    save_partial_datasets(run['directory'], run['state'], run['targets'], run['hotfixes'])
    core.write_json(run['directory'] / 'state.json', run['state'])


class Editions:
    """The editions of one run. With Auto, an edition that fails is dropped and the others continue."""
    def __init__(self, selected):
        self.names = list(EDITIONS) if selected == AUTO else [selected]
        self.isolated = selected == AUTO
        self.failed = set()

    def attempt(self, edition, step, *args):
        try:
            return step(*args)
        except BudgetStop:
            raise
        except (ValueError, KeyError, TypeError, requests.RequestException) as error:
            if not self.isolated:
                raise
            self.failed.add(edition)
            log.error('%s dropped for this run: %s: %s', edition, type(error).__name__, error, exc_info=True)

    def finish(self):
        if len(self.failed) == len(self.names):
            raise ValueError('Every edition failed')


def publish_editions(root, editions, summary_path):
    changes, stopped = [], []
    since = read_json(root / 'run.json', {}).get('startedAt', 0)

    def publish_edition(edition):
        directory = edition_directory(root, edition)
        log.info('Publishing %s boss timings; state %s', edition, directory)
        state = read_json(directory / 'state.json', {'targets': {}})
        changes.extend(publish(state, directory, edition))
        stopped.extend(stopped_targets(state, edition, since))

    for edition in editions.names:
        editions.attempt(edition, publish_edition, edition)
    for line in stopped:
        log.warning('Stopped early: %s', line[2:])
    if summary_path:
        path = core.external_path(summary_path)
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(summary(changes, stopped), encoding='utf-8')
    editions.finish()


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--edition', choices=[AUTO] + list(EDITIONS), default='Retail', help='Auto collects or publishes every edition in one run')
    parser.add_argument('--state', default=DEFAULT_STATE)
    parser.add_argument('--samples', type=int, default=50)
    # Unlimited by default: the account limit stops the run.
    parser.add_argument('--max-requests', type=int, default=float('inf'))
    parser.add_argument('--max-points', type=float, default=float('inf'))
    parser.add_argument('--reserve-points', type=float, default=0)
    parser.add_argument('--request-interval', type=float, default=1)
    parser.add_argument('--max-pages', type=int, default=5)
    parser.add_argument('--refresh-days', type=int, default=0, help='Optional active-content fallback refresh; 0 means changes only')
    parser.add_argument('--encounter', type=int, action='append')
    parser.add_argument('--difficulty', choices=['normal','heroic','mythic'], action='append')
    parser.add_argument('--offline', action='store_true')
    parser.add_argument('--publish', action='store_true')
    parser.add_argument('--summary', help='With --publish, write a Markdown list of added/updated datasets to this file')
    parser.add_argument('--plan', action='store_true', help='Refresh metadata and show coverage without collecting fights')
    parser.add_argument('--refresh-metadata', action='store_true')
    args = parser.parse_args(argv)
    if not 3 <= args.samples <= 100 or args.max_requests < 1 or not 10 <= args.max_points or not 0 <= args.reserve_points < float('inf') or not 1 <= args.request_interval <= 60 or args.max_pages < 1 or args.refresh_days < 0:
        parser.error('Invalid sample count or budget parameters')
    root = core.external_path(args.state)
    editions = Editions(args.edition)
    with state_lock(root):
        if args.publish:
            return publish_editions(root, editions, args.summary)
        # One client for all editions, so they share the request limit, pacing and token.
        client = BudgetClient(root, args)
        if not args.plan:
            # Lets publication report only what this run stopped.
            core.write_json(root / 'run.json', {'startedAt': time.time()})
        runs = []
        try:
            for edition in editions.names:
                run = editions.attempt(edition, prepare, client, root, edition, args)
                if run:
                    runs.append(run)
            # Every target becomes publishable before any continues to the full sample count.
            for goal in [] if args.plan else sorted({min(PUBLISH_SAMPLES, args.samples), args.samples}):
                for run in runs:
                    if run['edition'] not in editions.failed:
                        editions.attempt(run['edition'], collect, client, run, args, goal)
        except BudgetStop as error:
            log.info('%s', error)
        finally:
            for run in runs:
                editions.attempt(run['edition'], save, run)
        editions.finish()
