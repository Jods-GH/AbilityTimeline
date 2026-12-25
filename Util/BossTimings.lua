local appName, app = ...
local private = app

-- Observations are shipped data, never part of the user's reminders or undo history.
private.GetBossTimings = function(encounterID, difficulty)
    local encounters = private.BossTimings
    local encounter = encounters and encounters[encounterID]
    local timings = encounter and encounter[difficulty]
    -- published datasets are functions, each is built when it is first read
    if type(timings) == "function" then
        timings = timings()
        encounter[difficulty] = timings
    end
    return timings
end

-- a cast is reliable within maxSpread seconds over all kills and in at least the minSeen share of them, a spell coming
-- more often than every minGap seconds is only filler. Some abilities are logged under two spell IDs, the same name
-- again within mergeWindow seconds is the same cast
local variables = { maxSpread = 6, minSeen = 0.8, minGap = 5, mergeWindow = 1.5 }

---the casts of the first stage that come at nearly the same time in nearly every kill
---@param encounterID number
---@param difficulty string
---@return table[]
private.GetReliableBossCasts = function(encounterID, difficulty)
    local reliable = {}
    local timings = private.GetBossTimings(encounterID, difficulty)
    local stage = timings and timings.stages[1]
    if not stage then return reliable end
    local spells = {}
    for _, cast in ipairs(stage.casts) do
        local spell = spells[cast.spellId]
        if not spell then
            spell = { first = cast.time, last = cast.time, count = 0 }
            spells[cast.spellId] = spell
        end
        spell.first = math.min(spell.first, cast.time)
        spell.last = math.max(spell.last, cast.time)
        spell.count = spell.count + 1
    end
    local shown = {}
    for _, cast in ipairs(stage.casts) do
        local spell = spells[cast.spellId]
        if cast.maxTime - cast.minTime <= variables.maxSpread and
            cast.sampleCount / stage.sampleCount >= variables.minSeen and
            (spell.count == 1 or (spell.last - spell.first) / (spell.count - 1) >= variables.minGap) and
            not (shown[cast.name] and cast.time - shown[cast.name] <= variables.mergeWindow) then
            shown[cast.name] = cast.time
            table.insert(reliable, cast)
        end
    end
    return reliable
end
