local appName, app = ...
---@class AbilityTimeline
local private = app

-- the Warcraft Logs observations of Data/BossTimings as timers of the running encounter, counted from the pull. Only a
-- fallback: with the encounter timeline or a boss mod they never show
local SOURCE = private.manager.SOURCES.BossTimings
local variables = { lead = 30 }
local scheduledCasts = {}

---whether this client has observations and nothing else that gives boss timers
---@return boolean
private.canUseBossTimings = function()
    return private.BossTimings ~= nil and not private.initEncounterTimelineSource and not private.manager.hasBossMod()
end

---@return boolean
private.usesBossTimings = function()
    return private.canUseBossTimings() and private.db.profile.useBossTimings
end

---adds the bar of a cast that ends in duration seconds
---@param cast table
---@param duration number
local addCast = function(cast, duration)
    local spellInfo = C_Spell.GetSpellInfo(cast.spellId)
    local spellName = spellInfo and spellInfo.name or cast.name
    local eventinfo = {
        source = SOURCE,
        duration = duration,
        maxQueueDuration = 0,
        spellName = spellName,
        spellID = cast.spellId,
        iconFileID = spellInfo and spellInfo.iconID or 134400,
        severity = 1,
        isApproximate = true,
        paused = false,
    }
    local rule = private.GetTimerRule(cast.spellId, spellName)
    if rule then
        for key, value in pairs(private.GetTimerRuleOverrides(rule)) do
            eventinfo[key] = value
        end
    end
    local addedID = private.manager.addEvent(eventinfo)
    if rule then
        private.ScheduleTimerRuleSound(rule, duration, addedID, spellName)
    end
end

private.stopBossTimings = function()
    for _, timerObject in ipairs(scheduledCasts) do
        timerObject:Cancel()
    end
    scheduledCasts = {}
    private.manager.removeAllEvents(SOURCE)
end

---call it after createReminders, the boss timer rules follow the encounter set there
---@param encounterID number
---@param difficulty string
private.startBossTimings = function(encounterID, difficulty)
    private.stopBossTimings()
    if not private.usesBossTimings() then return end
    for _, cast in ipairs(private.GetReliableBossCasts(encounterID, difficulty)) do
        if cast.time <= variables.lead then
            addCast(cast, cast.time)
        else
            table.insert(scheduledCasts, C_Timer.NewTimer(cast.time - variables.lead, function()
                addCast(cast, variables.lead)
            end))
        end
    end
end
