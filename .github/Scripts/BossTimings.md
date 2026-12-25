# Boss timing collection

The Retail collector reads `private.CurrentInstances` from the generated
`Data/Encounters/Retail.lua`. Raid targets use Normal, Heroic and Mythic where
WCL lists those difficulties. Dungeons use **Mythic+ only**, displayed in the
editor's Mythic bucket; normal/heroic dungeon observations are not collected.
The current catalog maps 48 of 52 current bosses to 88 difficulty targets.
The four current world bosses have no WCL ranking entry and are reported in
`coverage.json`, not silently substituted with unrelated encounters.

WCL has granted the maintainer permission to aggregate and store this data.
Raw reports, tokens and credentials are never shipped with the addon. Tokens
and credentials are never written to the collection state.

## Editions

Use `--current --edition Auto|Retail|Forever|Mists|Wrath|TBC|Vanilla` (default Retail).
`Auto` prepares every edition in the order Retail, Forever, Mists, Wrath, TBC,
Vanilla, brings all of them to 25 kills per target and then continues each to the
full sample count. Editions without missing kills cost at most their daily catalog
check. All editions share the point budget and the `--max-requests` limit of the
run. An edition that fails is logged as an error and dropped while the others
continue; the run fails only when every edition fails. With `--publish`, `Auto`
publishes every edition and writes one combined `--summary`.
Do not call the CLI with `--samples 25` and later with `--samples 50` to get the
same order: the first call completes its targets and the second starts them over.
Each reads its own maintained `Data/Encounters/<Edition>.lua` current roster.
Retail uses `www.warcraftlogs.com`, Forever `forever.warcraftlogs.com`, Vanilla
`vanilla.warcraftlogs.com`; Mists uses `classic.warcraftlogs.com`,
Wrath (WoW Titan) uses `titan.warcraftlogs.com`, and TBC Anniversary uses
`fresh.warcraftlogs.com`. Each uses `/api/v2/client` on its selected host;
OAuth still uses the shared `www.warcraftlogs.com/oauth/token` endpoint.
Mists, TBC and Forever match their named expansions; Wrath matches `Titan Reforged`.
The unfiltered `worldData.zones` response on Titan and Anniversary returns the
Classic progression catalog. These editions instead query
`worldData.expansions { id name zones { ... } }`, select the unique matching
expansion by name and validate each zone's expansion. Frozen zones and names
containing the word `PTR` are excluded; there is no archived catalog fallback.
Zone, encounter, difficulty and partition IDs come from the API, with no maintained
zone-ID list or captured-catalog fixture. Only bosses in the maintained edition
roster are mapped. Missing or ambiguous mappings remain explicit in coverage.
The nested query was verified by a maintainer-run authenticated probe.
Titan/Anniversary catalogs refresh daily or with `--refresh-metadata`, discovering
new raids without code changes. Existing catalogs without source
`expansion-zones-v1` refresh automatically online; offline planning requires a
refreshed catalog. Logs identify boss, difficulty, zone, ranking ID and partition.
Synthetic regression tests cover discovery of previously unknown zone IDs,
archive/PTR exclusion, expansion validation, migration and daily refresh.
Mists metadata discovery has been
validated: 43 rankable bosses map to 86 difficulty targets; the remaining entry
is a cosmetic test encounter. Forever's API is available to WCL apps opted into
the new point costs (checked on `https://forever.warcraftlogs.com/profile`). A
maintainer-run authenticated probe verified that the shared `www` token works on
`forever.warcraftlogs.com/api/v2/client`, that the unfiltered `worldData.zones`
lists only the live Forever raids (Onyxia, Hyjal Summit, Barrow Deeps, expansion
`Forever`) and that Forever reports carry `gameVersion` 7. WCL's Onyxia ranking
ID (251084) differs from the game's (1084) and maps by name. The maintained
Forever roster comes from wago.tools' `wowf` tables, which list the Hyjal Summit
and Barrow Deeps maps but none of their encounters, so only Onyxia is mapped;
the other roster raids have no Forever ranking and are reported in coverage.
Full Forever cast capture and publication still require a collection run. Wrath/TBC target
the Titan/Anniversary sites; authenticated direct-zone discovery, one ranking page and report metadata per
edition have been verified with a maintainer-run probe. Full cast capture and
publication still require a collection run in GitHub Actions. Missing or ambiguous
mappings are reported in coverage and never substituted across editions.

Wrath/TBC store catalogs, request caches and jobs under
`editions/<Edition>/<host>/` in the external state directory. Legacy
`editions/Wrath/` and `editions/TBC/` caches remain untouched and are not reused
or published. The root lock and hourly budget remain shared. Published collection
metadata records `apiHost`; completed Wrath/TBC targets with missing or different
hosts are recollected instead of being skipped by the Classic collect-once rule.
Existing addon datasets are retained until replacement captures are published.

Non-Retail mappings can match an exact boss name when WCL and Blizzard IDs differ;
the WCL fight ID remains separate from the addon's encounter ID. Captures record
the selected edition/site; publication verifies this provenance. Documented report
versions are checked for Retail, Vanilla, TBC and Wrath; Forever's version 7 comes
from the authenticated probe. WCL's published version reference does not
enumerate a Mists value: Mists relies on the selected site/catalog/zone and
rejects mixed report versions rather than guessing IDs.

WCL's zone catalog can list journal ID 0 while its encounter query returns the
real journal ID, so discovery accepts 0, the catalog's ID or the addon's own
journal ID. Where the addon's encounter data has no journal ID, the journal ID is
not compared; encounter ID and zone still are. Of the non-Retail clients only
Mists has journal entries, and those of its raids are not linked to a dungeon
encounter. A report's zone is its main zone: a Retail log that mixes raid and
dungeon pulls, or a Classic log covering several raids, can carry another zone
than the boss. Every edition therefore accepts any report zone, since every
fight is still checked by encounter, difficulty and kill, and the report by game
version.

The editor has one dataset per difficulty, not per raid size. WCL defaults to its
first valid ranking size. Captures must contain a single raid size; to choose a
specific one, set `size` in the edition's encounter override. If the catalog has
multiple size-based difficulty IDs mapping to Normal, collection waits for an
explicit `difficulties` override instead of merging them. Single size-based
raid difficulties map to Normal; unrecognized difficulty labels remain unmapped.

```json
{"editions":{"Wrath":{"encounters":{"123":{"zoneID":1000,"rankingID":2000,"size":25,"difficulties":{"normal":3,"heroic":4},"revision":1}}}}}
```

This is an illustrative config shape, not verified IDs. Use IDs from coverage
and the cached catalog. The legacy top-level `encounters` config remains Retail-only.

## Windows CMD

```bat
python -m pip install requests beautifulsoup4
set "WCL_CLIENT_ID=your-client-id"
set "WCL_CLIENT_SECRET=your-client-secret"
python -B .github\Scripts\bossTimingsFetcher.py --current --plan
python -B .github\Scripts\bossTimingsFetcher.py --current
python -B .github\Scripts\bossTimingsFetcher.py --current --publish
python -B .github\Scripts\bossTimingsFetcher.py --current --edition Auto
python -B .github\Scripts\bossTimingsFetcher.py --current --edition Auto --publish
python -B .github\Scripts\bossTimingsFetcher.py --current --edition Mists --plan
python -B .github\Scripts\bossTimingsFetcher.py --current --edition Mists --samples 3
python -B .github\Scripts\bossTimingsFetcher.py --current --edition Mists --publish
```

`--plan` checks current mappings without fetching fights. `--current` aims for
50 distinct kills per encounter/difficulty, resuming across bounded runs.
Targets that already have 50 or more kills of the current version are finished and
keep all of them.
Datasets are published from 25 kills on (`PUBLISH_SAMPLES`) and grow with later
runs until they reach the full sample count. A `--samples` below 25 publishes once
that count is complete.
Re-run the collection command after the hourly allowance resets to continue.
To test a smaller scope, add `--encounter 3445 --difficulty mythic --samples 3`.
Multiple `--encounter` and `--difficulty` arguments are supported.

The default persistent state directory is `%LOCALAPPDATA%\AbilityTimeline-WCL`
on Windows and `~/.local/share/AbilityTimeline-WCL` elsewhere. `--state PATH`
selects a different directory, outside the addon. Keep that directory across
runs: it contains shared budget state, metadata, coverage, raw captures and
per-target checkpoints. Use the same directory for collectors sharing a budget.
Retail retains its existing state paths. Other editions store their catalogs,
request caches, captures and coverage under `editions/<Edition>/`. All editions
share the root `budget.json` and `collector.lock`. Changing edition does not grant
another allowance. The local hourly reset is independent of endpoint reset clocks.
A lock prevents concurrent local collectors; after a crash, remove
`collector.lock` only after checking no collector is running.

`--offline` prohibits network access. `--publish` is always offline, revalidates
completed captures and partial ones with at least 25 kills, and writes generated `Data/BossTimings/Current/*.lua` files,
the `Current.xml` loader and `collection.json` freshness metadata. Each file holds its
dataset in a function, which `GetBossTimings` runs when it is first read. Non-Retail
publication writes `<Edition>/*.lua` and `<Edition>.xml` instead; TOC guards match
the existing encounter tables so only the current client's timings load. Targets
below 25 kills leave existing published data intact. A partial dataset replaces one
published for an earlier hotfix or partition, but never a larger one of the same version.
`collection.json` marks it `partial`. The original pilot stays
loaded, with any newer published target overriding its exact difficulty.
The tracked publication metadata lets unchanged published targets be skipped
even after a local cache is lost. `/reload` loads published observations.

## Refresh detection

- Current content membership comes from the existing encounter data collector.
- WCL metadata is checked at most daily (or with `--refresh-metadata`).
  Default partition, encounter mapping and configured revision changes invalidate
  the affected target. Frozen zones do not receive age-based refreshes.
- The credential-free hotfix detector adapts
  [Mythistone's collector](https://github.com/MythiStone/mythistone.github.io/blob/main/backend_scripts/fetchHotfixes.py).
  It discovers the latest **Retail** Blizzard hotfix article, matches dated
  Dungeons and Raids notes to current instances and bosses, and fingerprints
  the newest relevant notes. A bold heading invalidates the bosses it names, also
  shortened (`Nythus` for Nythus the Dreambound) or through `aliases` in
  `bossTimingsConfig.json`, for notes that call a boss differently than the encounter
  (`Anara Chillwind` for Priestess of the Eclipse). A heading that names no tracked
  boss is ignored with a warning, which asks for an alias if it is one. Notes without
  a heading, or headed `General`, invalidate the instance conservatively. A day whose
  notes only became fewer is no new hotfix.
  Prior notes are retained across article rotation. An article whose dated
  entries contain no Dungeons and Raids section announces no encounter hotfix.
  An article with no dated entries is treated as markup drift. Parse/fetch
  failures keep the previous hotfix state and log a warning, leaving its check
  time unchanged so the next run retries; without previous state they stop the run.
- The collector logs the edition, API host, state directory, chosen hotfix
  article and its newest sections, and the affected encounters. Failed HTTP
  responses log their status, URL and the start of the body. Under GitHub
  Actions, warnings and errors become run annotations and fatal errors include
  a traceback.
- Kills before the end of a relevant hotfix's UTC announcement date are excluded
  to avoid combining pre/post-change observations when Blizzard gives no exact
  deployment time. This can temporarily leave too few eligible samples.
  Raid rankings carry the exact kill time, so older kills are skipped without
  requesting their reports, and a page of only older kills continues with the next
  page. Mythic+ ranking dates can be days away from the boss pull, so dungeon kills
  are checked against the boss pull's start time in the report details, before their
  casts are requested.
- Unchanged targets with enough samples need no ranking/event requests.
  By default there is no age-based recollection. `--refresh-days 30` enables an
  optional fallback for active zones; unpublished/silent changes cannot be
  detected reliably from public notes alone.
- `.github/Scripts/bossTimingsConfig.json` supports per-encounter `zoneID` and
  `rankingID` mapping overrides, hotfix `aliases` and a `revision` bump for explicit
  invalidation. Aliases do not change fingerprints.
  No encounter-specific phase-detection rules are required.
  Collector algorithm changes also invalidate fingerprints.

Forever discovers only `wow-forever-hotfixes` articles and accepts their dated
Dungeons/Raids sections; its fingerprints and sampling cutoff are separate from
Retail. Mists, Wrath, TBC and Vanilla fetch no hotfix articles and reuse cached
catalogs unless `--refresh-metadata` is requested. Completed Classic targets are
collected once: partition/algorithm changes and `--refresh-days` do not refresh
them. Increasing the requested sample count or explicitly bumping the encounter
`revision` permits recollection. New targets are still collected normally.

## Budget and resume behavior

By default a run uses what the WCL account has left: there is no request cap or
local hourly point cap, and the run stops when WCL's reported remaining hourly
points fall below the next request's estimate. No account points are kept in reserve. Requests are at least one second apart. `--max-requests` and
`--max-points` set optional caps (the point cap is a shared local hourly budget
that survives restarts); `--reserve-points` keeps account points for other clients
and `--request-interval` sets the pacing. Separate computers must share durable state to share a local point cap.
Each budget stop logs which limit was reached and its numbers.

Before paid work the collector checks WCL's actual account usage. Each request
reserves at least ten points (or twice the highest observed cost), charges
before sending, then reconciles against `currentRequest.total`. Failed requests
remain conservatively charged. Cache hits spend nothing. WCL calculates cost
server-side: this is conservative headroom, **not a mathematically exact cost
ceiling for an unknown-cost request**. Concurrent unrelated API clients can
also change account usage between responses.

WCL also limits database points per hour, separately from the account points;
every request logs their usage. Their exhaustion (`no database points remaining`)
is a normal budget stop, possible while account points are left.

A kill costs about two points: one for the report details and one for its casts.
Any use of `masterData` would add a point, so casts are requested with
`useActorIDs:false, useAbilityIDs:false` and name their NPC and spell themselves:
`source.guid` is the NPC ID, `source.type` the NPC's subtype and `ability.guid` the
spell ID. `convert_casts` turns each page into the stored sample format, whose
`masterData` lists only the NPCs and spells that cast. The raw events also name the
players hit; the conversion drops targets and player casters before the page reaches
the request cache or the uploaded artifact. Casts without a source or from the
environment are dropped too. Sources of type `Boss` and `NPC` are kept, sources with
a class name are players, and any other type rejects the kill instead of guessing.
WCL cannot classify some NPCs (`Unknown`, such as Averzian's Dark Tear): their cast
starts are dropped, since only finished casts are timed, while a finished cast from
such a source still rejects the kill.
`gameVersion` exists only in `masterData`: it is requested until a target's first
kill is accepted, stored in the job and reused for its later kills. A later report of
another version in the same ranking would therefore go unnoticed.

`compareCastFormats.py` fetches a few kills per edition in the old and the new
format, compares their normalized casts and lists the source types it saw. It needs
the WCL credentials, costs about 50 points and changes no collected kills. A
maintainer run on Retail, Forever, Mists and Wrath found all kills identical, with
the source types `Boss` and `NPC`:

```bat
python -B .github\Scripts\compareCastFormats.py
```

A 429 saves a cooldown and stops without retrying. Budget exhaustion checkpoints
progress and exits normally. There are no reset sleeps or automatic retry loops.
A run first brings every target to 25 kills, then continues them to the full sample
count. With `Auto`, both passes cover every edition. In both passes, targets with kills of the current version go first, the ones
with the most kills leading; the rest follow by their last attempt, unstarted ones first.
Transport/schema/rate-data failures stop the edition, and with a single edition the invocation; the target keeps its kills
but loses its priority, so it cannot block the other targets. A ranked report WCL
refuses to show (`You do not have permission to view this report` for private
or deleted reports, `This report has been archived` for archived ones) is skipped like any other rejected fight. Individual invalid
reports are recorded in the target job. After 10 fights in a row are rejected
for the same reason, or 20 in a row for any reasons, the target stops as
`invalid` with `stoppedEarly`; this is
logged and listed in the data pull request of that run (`run.json` holds its start).
A target stopped this way keeps its kills when it is retried for the same version: it
reads the rankings again and skips the kills it already has. Missing phase support uses a single-stage fallback rather than rejecting reports. Invalid or insufficient-sample targets are retried no more than daily,
unless the collector code (`bossTimingsCurrent.py`, `bossTimingsFetcher.py`,
`bossTimingsEditions.py`) changed since the failed attempt; then they retry
on the next run.
`--max-pages` defaults to five ranking pages per attempt. This is a convenience
sample of speed rankings, not a representative population estimate.
Ranked kills from reports older than two years are dropped during discovery
without requesting the report: WCL archives such reports, and their fights
cannot be read without a subscription. A ranking page whose kills are all that
old leaves the target `insufficient-samples` after one request. The same cutoff
applies to Titan and Anniversary; neither falls back to archived Classic rankings.

## Stage model and Mythic+ boundaries

Each chronological source phase occurrence becomes a new stage: `1,2,1,2`
becomes `1,2,3,4`, with a separate time zero per stage. Matching occurrences must
have the same source phase ID; earlier kills may end at a shorter prefix.
If phase boundaries are absent, incomplete or disagree across samples, the
entire encounter/difficulty aggregate uses stage 1 measured from boss pull.
The dataset records `stageMode = "single-stage-fallback"`, distinguishing an
unknown phase structure from an observed single-phase encounter. Malformed
phase timestamps still fail validation.
Every observed NPC/spell occurrence is retained, using its median stage-relative
cast-success time plus minimum/maximum and contributing sample count.
Casters are chosen by the narrowest filter that yields casts, recorded as
`actorFilter`:
- `boss`: actors with WCL `type = NPC` and `subType = Boss`. Ordinary NPCs,
  trash and non-boss adds are excluded even if they cast the same spell.
  Multiple classified boss NPCs are retained.
- `boss-or-name`: also an NPC whose name equals the encounter name, for bosses
  WCL lists as plain NPCs (Galvazzt).
- `all-enemies`: every enemy NPC in the boss window, adds included, for fights
  where the boss never casts (Avatar of Sethraliss is friendly; its adds cast).

The first accepted kill fixes the filter for that target, and every later kill
and the aggregate use it, so one dataset never mixes filters. Kills that need a
wider filter than the target's are rejected. Captures without a recorded filter
use `boss`. Environment actors with game ID zero are always excluded. The pull
request names every dataset that uses a fallback filter. Cast starts are not casts.

Stage duration uses the median of samples ending at the next phase transition;
kill-truncated samples do not shorten it. If no stage completed, duration uses
the longest observed duration. Duration always includes the latest median cast.
Ranges describe the sample, not confidence intervals or cast probabilities.

Mythic+ rankings refer to whole dungeon runs. The collector selects the exact
successful `dungeonPulls` encounter window and queries only that window's enemy
casts. Trash and the rest of the run are excluded. Observed keystone level ranges
are stored with the dataset; no claim is made that all key levels have identical
timings. WCL dungeon phase metadata can describe boss order in the run, which is
not the same as a boss's own phases. `ReportDungeonPull` has no within-boss phase-transition field, so current
Mythic+ boss windows use stage 1. Whole-dungeon transitions are never applied
to an individual boss. This fallback does not claim the boss has no phases.

The Encounter Journal exposes a descriptive section hierarchy with titles,
spell IDs and descriptions (`EncounterJournalSectionInfo` in Blizzard's
API documentation). It does not supply log timestamps or deterministic
transition triggers. Phase headings can inform presentation, but do not safely
establish when a recorded cast belongs to a phase; the collector does not parse
localized prose or hardcode spell triggers to invent boundaries.

## Editor and replay

Boss casts share one compact row using the editor's existing collision lanes,
pins, ruler and theme. The ability dropdown next to difficulty controls toggles
individual spells and offers show-all/hide-all. Choices persist per encounter
and difficulty in editor settings, separate from saved reminders. All stages
use the same filter. Changing it stops an active editor replay; starting replay
uses that filter without shortening stages or filtering the user's reminders.

Hover uses the native localized spell tooltip, followed by WCL timing details.
Double-click adds an ordinary reminder through the existing undo/save path.
Reference entries are never included in reminder exports or SavedVariables.
Missing datasets retain reminder-only behavior on every edition.

Replay works without saved reminders and uses `BossReplay` manager events with
at most 30 seconds of preview lead; this is not an observed boss-mod bar duration.
Live BigWigs/DBM stage numbering remains a separate integration concern.

## Static-data workflow

`Gather Data` collects a WCL batch at 09:17 and 21:17 UTC when WCL secrets are
configured. Scheduled batches use edition `Auto` and the account's remaining points.
They never wait for an hourly reset. The weekly run on Wednesday only refreshes static
data. Manual runs can cap a run with `boss_timing_max_points` and
`boss_timing_max_requests` (empty means no cap). `--publish --summary PATH`
writes the added or updated datasets (boss, instance, difficulty, edition, kill
count) as a Markdown list, which the workflow puts into the data pull request body. Manual runs select the
edition through `boss_timing_edition` (`Auto` by default). The encounter/cooldown fetchers remain
weekly or manual. Manual WCL collection is opt-in. Workflow concurrency prevents
overlapping runs; cache restore/save retains state, including on failures, and
an artifact contains coverage/captures for review. Datasets with at least 25 kills enter the
existing data pull request. Cache eviction can discard unfinished captures but
tracked published metadata still prevents unnecessary completed-target refreshes.

## Legacy pilot and validation

Without `--current`, the Entombed Sentinels Mythic pilot CLI remains available:
`--samples 3`, `--report CODE:FIGHT_ID`, `--partition`, `--page`, `--capture`,
`--cache`, `--offline` and `--publish`. It uses its legacy per-run budget, not the
current-content shared hourly budget. Avoid mixing pilot and production runs
when measuring the shared allowance. The pilot accepts WCL journal ID zero as
unset while retaining the addon's journal ID 2874.

```bat
python -B -m unittest discover -s .github/Scripts -p "test_boss*.py"
```

Tests use synthetic data and Lua 5.1 through `lupa`; fixtures are never shipped.
Real metadata and hotfix parsing also require checking against current services.
Non-Retail loaders start empty; authenticated `--plan`, a small capture and
`--publish` are required before their editor/replay has observations.

API references: [authentication](https://www.warcraftlogs.com/api/docs),
[zones](https://www.warcraftlogs.com/v2-api-docs/warcraft/zone.doc.html),
[partitions](https://www.warcraftlogs.com/v2-api-docs/warcraft/partition.doc.html),
[reports](https://www.warcraftlogs.com/v2-api-docs/warcraft/report.doc.html),
[dungeon pulls](https://www.warcraftlogs.com/v2-api-docs/warcraft/reportdungeonpull.doc.html),
[rate limits](https://www.warcraftlogs.com/v2-api-docs/warcraft/ratelimitdata.doc.html).

Edition routing references: [Classic authentication](https://ko.classic.warcraftlogs.com/api/docs), [Anniversary schema](https://fresh.warcraftlogs.com/v2-api-docs/warcraft/query.doc.html), [Titan schema](https://titan.warcraftlogs.com/v2-api-docs/warcraft/query.doc.html), [Forever site](https://forever.warcraftlogs.com/), [Vanilla schema](https://vanilla.warcraftlogs.com/v2-api-docs/warcraft/encounter.doc.html), [report game versions](https://www.warcraftlogs.com/scripting-api-docs/warcraft/interfaces/RpgLogs.Report.html).
