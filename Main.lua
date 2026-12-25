local appName, app = ...
---@class AbilityTimeline
local private = app
local AceConfig = LibStub("AceConfig-3.0")
local AceConfigDialog = LibStub("AceConfigDialog-3.0")
local AceDBOptions = LibStub("AceDBOptions-3.0")
local CustomNames = C_AddOns.IsAddOnLoaded("CustomNames") and LibStub("CustomNames")
local issecretvalue = issecretvalue or function() return false end
local InChatMessagingLockdown = C_ChatInfo.InChatMessagingLockdown or function() return false end
local IsEncounterInProgress = C_InstanceEncounter and C_InstanceEncounter.IsEncounterInProgress or IsEncounterInProgress
-- the prefix of DBM, BigWigs sends its break timers with it as well
local BREAK_PREFIX = "D5"
---@class MyAddon : AceAddon-3.0, AceConsole-3.0, AceConfig-3.0, AceGUI-3.0, AceConfigDialog-3.0
local AbilityTimeline = LibStub("AceAddon-3.0"):NewAddon("AbilityTimeline", "AceConsole-3.0", "AceEvent-3.0")

---without the encounter timeline of retail every boss timer comes from a boss mod or the Warcraft Logs timers
---@return boolean
local function needsBossModWarning()
    return not private.isRetail and not private.manager.hasBossMod() and not private.usesBossTimings() and
        not private.db.profile.disableBossModWarning
end

function AbilityTimeline:OnInitialize()
    -- Called when the addon is loaded
    AbilityTimeline:RegisterEvent("ENCOUNTER_START")
    AbilityTimeline:RegisterEvent("ENCOUNTER_END")
    AbilityTimeline:RegisterEvent("PLAYER_REGEN_ENABLED")
    AbilityTimeline:RegisterEvent("PLAYER_ENTERING_WORLD")
    AbilityTimeline:RegisterEvent("READY_CHECK")
    AbilityTimeline:RegisterEvent("READY_CHECK_FINISHED")
    AbilityTimeline:RegisterEvent("START_PLAYER_COUNTDOWN")
    AbilityTimeline:RegisterEvent("CANCEL_PLAYER_COUNTDOWN")
    AbilityTimeline:RegisterEvent("ZONE_CHANGED_NEW_AREA")
    AbilityTimeline:RegisterEvent("PLAYER_SPECIALIZATION_CHANGED")
    AbilityTimeline:RegisterEvent("PLAYER_TALENT_UPDATE")
    AbilityTimeline:RegisterEvent("GROUP_ROSTER_UPDATE")
    -- clients before C_Weather don't know the event
    if C_Weather then
        AbilityTimeline:RegisterEvent("WEATHER_CHANGED")
    end
    if private.isRetail then
        AbilityTimeline:RegisterEvent("CHALLENGE_MODE_COMPLETED")
        AbilityTimeline:RegisterEvent("CHALLENGE_MODE_RESET")
        AbilityTimeline:RegisterEvent("CHALLENGE_MODE_START")
    end
    private.db = LibStub("AceDB-3.0"):New("AbilityTimeline", private.OptionDefaults, true) -- Generates Saved Variables with default Values (if they don't already exist)
    local onProfileChanged = function()
        -- the editor still has the reminders of the profile before, its next change would save them to the new one
        if private.TIMINGS_EDITOR_WINDOW then
            private.TIMINGS_EDITOR_WINDOW.frame.atReturnToSettings = false
            private.closeTimingsEditor()
        end
        private.stopReminderReplay()
        private.modernize()
        private.RestoreSavedTheme()
        -- the profile has the timeline's time scale and how many icons each group shows
        private.TimelineFrame.applyLayout(private.ACTIVE_EDITMODE_LAYOUT)
        private.evaluateBigIconPositions()
        private.evaluateTextPositions()
        private.manager.refreshBossModBars()
        if private.refreshEncounterTimelineVisibility then
            private.refreshEncounterTimelineVisibility()
        end
    end
    private.db.RegisterCallback(private, "OnDatabaseShutdown", function()
        private.saveOpenWindows()
        if private.restoreDbmBars then
            private.restoreDbmBars()
        end
    end)
    private.db.RegisterCallback(private, "OnProfileChanged", onProfileChanged)
    private.db.RegisterCallback(private, "OnProfileCopied", onProfileChanged)
    private.db.RegisterCallback(private, "OnProfileReset", onProfileChanged)
    -- the time of day has no event, nor has every change of the weather's intensity
    C_Timer.NewTicker(30, private.CheckThemeConditions)
    private.Debug(private, "AT_Options")
    if not private.db.profile.disableLoginMessage then
        AbilityTimeline:Print(private.getLocalisation("AccessOptionsMessage"))
    end
    if needsBossModWarning() then
        AbilityTimeline:Print(private.getLocalisation(private.canUseBossTimings() and "NoBossModTimingsMessage" or
            "NoBossModClassicMessage"))
    end
    local category = private.RegisterOptionsPage()
    AceConfig:RegisterOptionsTable(private.PROFILES_OPTIONS, AceDBOptions:GetOptionsTable(private.db))
    AceConfigDialog:AddToBlizOptions(private.PROFILES_OPTIONS, private.getLocalisation("SettingsPageProfiles"), category)
    self:RegisterChatCommand("at", "SlashCommand")
    self:RegisterChatCommand("AT", "SlashCommand")
    if not private.manager.hasBossMod() then
        self:RegisterChatCommand("pull", "PullCommand")
        C_ChatInfo.RegisterAddonMessagePrefix(BREAK_PREFIX)
        AbilityTimeline:RegisterEvent("CHAT_MSG_ADDON")
        self:RegisterChatCommand("break", "BreakCommand")
    end
    if not private.TIMELINE_FRAME then
        private.createTimelineFrame()
    end
    if private.initEncounterTimelineSource then
        private.initEncounterTimelineSource()
    end
    -- SetCVar("encounterWarningsEnabled", "1")

    --init
    private.manager.refreshBossModBars()
end

function AbilityTimeline:OnEnable()
    -- Called when the addon is enabled
end

function AbilityTimeline:OnDisable()
    -- Called when the addon is disabled
end

private.Print = function(...)
    AbilityTimeline:Print(...)
end

function AbilityTimeline_AddonCompartmentFunction()
    AbilityTimeline:SlashCommand("AddonCompartmentFrame")
end

-- different icons so merged test events can be told apart
private.TEST_ICONS = { 135127, 136197, 135808, 132090, 136116, 237538 }
local testEventIDs = {}

---@param duration number
---@param queue number|nil seconds it stays queued after reaching 0, as long as its duration plus 5 without
local function createTestBars(duration, queue)
    local spellId = 376864
    local index = #testEventIDs + 1

    local eventinfo = {
        source = private.manager.SOURCES.Addon,
        duration = duration,
        maxQueueDuration = queue or duration + 5,
        spellName = "Test Spell " .. index,
        spellID = spellId,
        iconFileID = private.TEST_ICONS[(index - 1) % #private.TEST_ICONS + 1],
        severity = 1,
        paused = false

    }


    local eventId = private.manager.addEvent(eventinfo)
    table.insert(testEventIDs, eventId)
    private.Debug("Creating test bar with duration: " .. duration .. " seconds")
    return eventId
end

---creates all test events in the same frame, so equal durations end at exactly the same time
---@param durations number[]
local function createTestBarList(durations)
    local eventIDs = {}
    for _, duration in ipairs(durations) do
        table.insert(eventIDs, createTestBars(duration))
    end
    return eventIDs
end

-- predefined sets of test events for the timeline layout
local TEST_SCENARIOS = {
    -- three identical timers and one inside the default merge window
    merge = { durations = { 12, 12, 12, 12.1 } },
    -- timers close enough to overlap but too far apart to merge
    overlap = { durations = { 12, 12.4, 12.8, 13.2, 13.6 } },
    -- merged and pushed icons together with waiting icons
    mixed = { durations = { 11, 11, 11.5, 12, 16, 16, 25 } },
    -- many icons reaching 0 at once for the queued group and its limit
    queue = { durations = { 3, 3, 3, 3.5, 4, 4, 4.5, 5 } },
    -- some timers get paused shortly after starting
    pause = { durations = { 8, 14, 20, 30 }, pause = { 2, 3 }, pauseDelay = 1.5 },
    -- a lot of random timers
    stress = { random = 20, min = 4, max = 40 },
}

-- /at test weather and /at test time: every weather or period of the day in turn, each faded in and held, while a test
-- timer starts every few seconds and crosses the timeline without being queued, then the real one again
local TOUR_TIMER_EVERY = 3
local TOUR_TIMER_DURATIONS = { 10, 13, 16 }
local tour

local function stopTour()
    if tour then
        tour.steps:Cancel()
        tour.timers:Cancel()
        tour.apply(nil)
        tour = nil
    end
end

---@param name string what the tour shows, for the chat
---@param values string[] shown one after the other
---@param step number seconds each is shown
---@param apply fun(value: string|nil): string shows value, nil the real one again, returns the theme key shown
local function startTour(name, values, step, apply)
    if tour then
        tour.steps:Cancel()
        tour.timers:Cancel()
    end
    local spawned = 0
    local spawn = function()
        spawned = spawned + 1
        createTestBars(TOUR_TIMER_DURATIONS[(spawned - 1) % #TOUR_TIMER_DURATIONS + 1], 0)
    end
    spawn()
    local index = 0
    local show = function()
        index = index + 1
        local value = values[index]
        local key = apply(value)
        local themeName = private.Themes[key].DisplayName or key
        if value then
            AbilityTimeline:Print(string.format("Test %s %d/%d: %s (%s)", name, index, #values, value, themeName))
        else
            tour = nil
            AbilityTimeline:Print(string.format("Test %s done, the real one again (%s)", name, themeName))
        end
    end
    tour = {
        apply = apply,
        -- timers until the last one shown is gone
        timers = C_Timer.NewTicker(TOUR_TIMER_EVERY, spawn, math.floor(#values * step / TOUR_TIMER_EVERY) - 1),
        steps = C_Timer.NewTicker(step, show, #values),
    }
    show()
end

local function printTestUsage()
    AbilityTimeline:Print("/at test <seconds> [<seconds> ...] - starts one test timer per duration at the same time, e.g. /at test 12 12 12.1")
    local names = {}
    for name in pairs(TEST_SCENARIOS) do
        table.insert(names, name)
    end
    table.sort(names)
    AbilityTimeline:Print("/at test <scenario> - starts a predefined set: " .. table.concat(names, ", "))
    AbilityTimeline:Print("/at test pause | resume | clear - pauses, resumes or removes all test timers")
    AbilityTimeline:Print("/at test weather - shows every weather in turn (Clear, Rain, Snow, Sandstorm, Miscellaneous) with its transitions while test timers run, then the real weather again; /at test clear stops it")
    AbilityTimeline:Print("/at test time - the same for the time of day (Morning, Midday, Evening, Night), with the real 20 second fades")
    AbilityTimeline:Print("/at test labels - doubles every text of the settings window to see how long translations fit, again to undo")
end

---handles everything after "/at test "
---@param args string
local function handleTestCommand(args)
    local command = args:match("^(%a+)")
    if command == "help" then
        printTestUsage()
    elseif command == "weather" then
        startTour("weather", private.WEATHER_TYPES, 9, private.SetTestWeather)
    elseif command == "time" then
        local periods = {}
        for _, period in ipairs(private.TIME_PERIODS) do
            table.insert(periods, period.Name)
        end
        startTour("time of day", periods, private.PERIOD_FADE + 6, private.SetTestPeriod)
    elseif command == "labels" then
        private.toggleLongSettingsLabels()
    elseif command == "clear" then
        stopTour()
        for _, eventID in ipairs(testEventIDs) do
            private.manager.removeEvent(eventID)
        end
        wipe(testEventIDs)
    elseif command == "pause" or command == "resume" then
        for _, eventID in ipairs(testEventIDs) do
            if command == "pause" then
                private.manager.pauseEvent(eventID)
            else
                private.manager.resumeEvent(eventID)
            end
        end
    elseif command and TEST_SCENARIOS[command] then
        local scenario = TEST_SCENARIOS[command]
        local durations = scenario.durations
        if scenario.random then
            durations = {}
            for i = 1, scenario.random do
                durations[i] = scenario.min + math.random() * (scenario.max - scenario.min)
            end
        end
        local eventIDs = createTestBarList(durations)
        if scenario.pause then
            C_Timer.After(scenario.pauseDelay, function()
                for _, index in ipairs(scenario.pause) do
                    private.manager.pauseEvent(eventIDs[index])
                end
            end)
        end
    elseif command then
        printTestUsage()
    else
        local durations = {}
        for value in args:gmatch("%S+") do
            local duration = tonumber(value)
            if duration and duration > 0 then
                table.insert(durations, duration)
            end
        end
        if #durations > 0 then
            createTestBarList(durations)
        else
            printTestUsage()
        end
    end
end


function AbilityTimeline:SlashCommand(msg) -- called when slash command is used
    if private.isRetail and not C_EncounterTimeline.IsFeatureEnabled() then
        AbilityTimeline:Print(private.getLocalisation("TimelineNotEnabledMessage"))
    elseif private.isRetail and not C_EncounterTimeline.IsFeatureAvailable() then
        AbilityTimeline:Print(private.getLocalisation("TimelineNotSupportedMessage"))
    elseif msg == "iconeditor" then
        private.openSettings("SpellIcons")
    elseif msg == "theme" then
        private.openSettings("Theme")
    elseif msg == "tour" then
        private.StartTour()
    elseif msg == "version" then
        AbilityTimeline:Print("Ability Timeline Version: " ..  C_AddOns.GetAddOnMetadata(appName, "Version"))
    elseif msg == "test" and private.isRetail then
        C_EncounterTimeline.AddEditModeEvents()
    elseif msg == "test" then
        private.addTestEvents()
    elseif string.find(string.lower(msg), "^test ") then
        handleTestCommand(string.lower(msg):sub(6))
    elseif string.lower(msg) == "replay stop" then
        private.stopReminderReplay()
    elseif string.find(string.lower(msg), "^replay") then
        local encounterID, speed, difficulty = string.match(msg:lower(), "^%a+%s+(%d+)%s*([%d%.]*)%s*(%a*)%s*$")
        if not encounterID or difficulty ~= "" and not private.GetDifficultyFromText(difficulty) then
            AbilityTimeline:Print(private.getLocalisation("ReplayUsage"))
        elseif not private.startReminderReplay(tonumber(encounterID), { speed = tonumber(speed),
            difficulty = private.GetDifficultyFromText(difficulty) or private.db.profile.editor.difficulty }) then
            AbilityTimeline:Print(private.getLocalisation("ReplayNothing"))
        end
    elseif string.lower(msg) == "rect" then
        private.Debug(private.TIMELINE_FRAME.frame:GetBoundsRect())
    elseif msg == "eventlist" then
        private.Debug(private.manager.getEventList(), "EventList")
    elseif msg == "debugtheme" then
        private.debugTheme()
    elseif msg == "debugui" then
        private.debugTexturesUnderMouse()
    elseif msg == "debugevents" then
        private.manager.printDebugInfo()
    elseif msg == "debugtimeline" and private.toggleEncounterTimelineDebug then
        private.toggleEncounterTimelineDebug()
    elseif string.find(string.lower(msg), "^pause %d+$") then
        local eventID = tonumber(string.match(msg, "%d+"))
        private.manager.pauseEvent(eventID)
        private.Debug(private.manager.getEventInfo(eventID), "EventInfo")
    elseif string.find(string.lower(msg), "^resume %d+$") then
        private.manager.resumeEvent(tonumber(string.match(msg, "%d+")))
    else
        private.openSettings()
    end
end

---@param seconds number 0 cancels the running break
---@param sender string
local function startBreak(seconds, sender)
    if private.BreakTimerEventId then
        private.manager.removeEvent(private.BreakTimerEventId)
        private.BreakTimerEventId = nil
    end
    if seconds == 0 then
        private.db.global.breakTimer = nil
        return
    end
    private.db.global.breakTimer = { finish = time() + seconds, sender = sender }
    if private.db.profile.disableBreakTimer then return end
    local _, classFilename = UnitClass(sender)
    local color = classFilename and select(4, GetClassColor(classFilename)) or 'ffffffff'
    local name = CustomNames and CustomNames.Get(sender) or sender
    local eventinfo = {
        source = private.manager.SOURCES.Addon,
        sourceID = "break",
        duration = seconds,
        maxQueueDuration = 0,
        spellName = private.getLocalisation("BreakTimerBy") .. " " .. WrapTextInColorCode(name, color),
        spellID = 0,
        iconFileID = 134062,
        severity = 1,
        paused = false
    }
    private.Debug("Break timer started by " .. sender .. ", duration: " .. seconds .. " seconds.")
    private.BreakTimerEventId = private.manager.addEvent(eventinfo)
end

local bossModWarningDue = false
local bossModWarningShown = false

---shows the boss mod warning when due and then the welcome tour, not during combat or encounters; call it again once
---they ended
local function checkLoginPrompts()
    if bossModWarningShown then return end
    if not bossModWarningDue then
        private.checkThemePrompt()
        return
    end
    if InCombatLockdown() or IsEncounterInProgress() then return end
    bossModWarningDue = false
    bossModWarningShown = true
    local canUseTimings = private.canUseBossTimings()
    local onClose = function(dontShow, useTimings)
        bossModWarningShown = false
        if dontShow then
            private.db.profile.disableBossModWarning = true
        end
        if useTimings then
            private.db.profile.useBossTimings = true
            private.RefreshTimingsEditor()
        end
        if dontShow or useTimings then
            private.RefreshSettingsPage()
        end
        checkLoginPrompts()
    end
    private.AskQuestion({
        title = private.getLocalisation("BossModWarningTitle"),
        text = private.getLocalisation(canUseTimings and "BossModWarningTextTimings" or "BossModWarningText"),
        accept = OKAY,
        option = canUseTimings and private.getLocalisation("BossModWarningUseTimings") or nil,
        check = private.getLocalisation("BossModWarningDontShow"),
        onAccept = onClose,
        onBack = onClose,
    })
end

---sets the do not disturb message, a status the player set themselves is kept
---@param message string
---@param ... any values for the message's format
local function setBusy(message, ...)
    if InChatMessagingLockdown() or not private.db.profile.enableDNDMessage then return end
    if UnitIsDND("player") and not private.db.char.dndActive then return end ---@diagnostic disable-line: secret-condition
    C_ChatInfo.SendChatMessage(message:format(...), "DND")
    private.db.char.dndActive = true
end

---clears the message of setBusy, during chat lockdown it stays for clearBusyWhenIdle
local function clearBusy()
    if InChatMessagingLockdown() or not private.db.char.dndActive then return end
    -- an empty message turns the status on when it is off
    if UnitIsDND("player") then ---@diagnostic disable-line: secret-condition
        C_ChatInfo.SendChatMessage("", "DND")
    end
    private.db.char.dndActive = nil
end

---clears a message that could not be cleared when the encounter or key ended
local function clearBusyWhenIdle()
    if IsEncounterInProgress() or (private.isRetail and C_ChallengeMode.IsChallengeModeActive()) then return end
    clearBusy()
end

function AbilityTimeline:PLAYER_ENTERING_WORLD(event, isInitialLogin, isReloadingUi)
    if isInitialLogin or isReloadingUi then
        local breakTimer = private.db.global.breakTimer
        if breakTimer and not private.manager.hasBossMod() then
            startBreak(math.max(breakTimer.finish - time(), 0), breakTimer.sender)
        end
        -- themes can read other addons (ElvUI) which are only set up by now
        private.RestoreSavedTheme()
        bossModWarningDue = isInitialLogin and needsBossModWarning()
        C_Timer.After(3, checkLoginPrompts)
        -- since 12.1 the weather can be unknown for a moment after login
        C_Timer.NewTicker(1, private.CheckThemeConditions, 10)
        private.announceGuildVersion()
    end
    -- the Reminders page reads the encounters from the journal
    if not C_AddOns.IsAddOnLoaded("Blizzard_EncounterJournal") then
        C_AddOns.LoadAddOn("Blizzard_EncounterJournal")
    end
    if isInitialLogin or isReloadingUi then
        -- Blizzard closes Escape-dismissable windows during PLAYER_ENTERING_WORLD.
        C_Timer.After(0, private.restoreOpenWindows)
    end
    if isReloadingUi and private.loadEncounterTimelineEvents then
        C_Timer.After(0, private.loadEncounterTimelineEvents)
    end
    clearBusyWhenIdle()
end

function AbilityTimeline:ENCOUNTER_START(event, encounterID, encounterName, difficultyID, groupSize, playerDifficultyID)
    -- createTestBars(15)
    private.Debug("Encounter started: " .. tostring(encounterName) .. " " .. tostring(encounterID))
    -- store last encounter info
    private.lastEncounterInfo = {
        encounterID = encounterID,
        encounterName = encounterName,
    }

    local name = GetDifficultyInfo(difficultyID)
    setBusy(private.getLocalisation("CurrentlyBusyInEncounter"), encounterName, name)

    local difficulty = private.GetDifficultyKey(difficultyID)
    private.createReminders(encounterID, difficulty)
    private.startBossTimings(encounterID, difficulty)
end

function AbilityTimeline:ENCOUNTER_END(event, encounterID, encounterName, difficultyID, groupSize, playerDifficultyID,
                                       success)
    private.Debug("Encounter ended: " ..
    tostring(encounterName) .. " " .. tostring(encounterID) .. ", success: " .. tostring(success))

    private.cancelSheduledReminders()
    private.stopBossTimings()
    if private.db.profile.disableAllOnEncounterEnd then
        private.manager.removeAllEvents(private.manager.SOURCES.Reminder)
    end
    C_Timer.After(1, clearBusy) -- since for some reason encounter end fires before combat lockdown is over we delay
end

function AbilityTimeline:PLAYER_REGEN_ENABLED()
    checkLoginPrompts()
    clearBusyWhenIdle()
end

function AbilityTimeline:PLAYER_SPECIALIZATION_CHANGED(event, unit)
    if unit == "player" then
        private.RefreshAutoTheme()
    end
end

function AbilityTimeline:PLAYER_TALENT_UPDATE()
    private.RefreshAutoTheme()
end

function AbilityTimeline:GROUP_ROSTER_UPDATE()
    private.announceGroupVersion()
end

function AbilityTimeline:WEATHER_CHANGED()
    private.CheckThemeConditions()
end

function AbilityTimeline:READY_CHECK(event, initiator, readyCheckTimeLeft)
    if private.db.profile.disableReadyCheck then
        private.Debug("Ready check detected but reminders on ready check are disabled, not showing reminder.")
        return
    end
    local timeleft = 35
    local overrideName = private.getLocalisation("ReadyCheck")
    -- both are secret during chat lockdown, the ready check then shows without a name for the default time
    if not issecretvalue(initiator) and not issecretvalue(readyCheckTimeLeft) then
        timeleft = tonumber(readyCheckTimeLeft) or timeleft
        local initiatorName = initiator
        if CustomNames and initiator then
            initiatorName = CustomNames.Get(initiator)
        end
        if initiatorName then
            local _, classFilename, _ = UnitClass(initiator)
            local _, _, _, argbHex = GetClassColor(classFilename)
            overrideName = private.getLocalisation("ReadyCheckBy") .. " " .. WrapTextInColorCode(initiatorName, argbHex)
        end
    end
    local eventinfo = {
        source = private.manager.SOURCES.Addon,
        sourceID = "readycheck",
        duration = timeleft,
        maxQueueDuration = 0,
        spellName = overrideName,
        spellID = 0,
        iconFileID = 134400,
        severity = 1,
        paused = false

    }
    private.Debug(overrideName .. ", time left: " .. timeleft .. " seconds.")
    private.ReadyCheckEventId = private.manager.addEvent(eventinfo)
end

function AbilityTimeline:READY_CHECK_FINISHED()
    if private.ReadyCheckEventId then
        private.manager.removeEvent(private.ReadyCheckEventId)
        private.ReadyCheckEventId = nil
    end
end

function AbilityTimeline:PullCommand(msg)
    if msg and msg:lower():trim() == "cancel" then
        C_PartyInfo.DoCountdown(0)
        return
    end
    local inInstance, instanceType = IsInInstance()
    local smartSeconds = 10
    if inInstance then
        if instanceType == "raid" then
            smartSeconds = 10
        elseif instanceType == "party" then
            smartSeconds = 3
        end
    end
    local seconds = tonumber(msg) or smartSeconds
    C_PartyInfo.DoCountdown(seconds)
end

function AbilityTimeline:START_PLAYER_COUNTDOWN(event, initiatedBy, timeRemaining, totalTime, informChat, initiatedByName)
    local timeleft = tonumber(timeRemaining)
    local color
    local name = initiatedByName
    if issecretvalue(timeleft) or InCombatLockdown() then
        private.Debug("Received START_PLAYER_COUNTDOWN event while in combat or secret value for time left. Ignoring event.")
        return
    end
    if not issecretvalue(initiatedByName) and initiatedByName and UnitClass(initiatedByName) then
        local _, classFilename, _ = UnitClass(initiatedByName)
        local _, _, _, argbHex = GetClassColor(classFilename)
        color = argbHex
    else
        color = 'ffffffff'
    end

    if not issecretvalue(initiatedByName) and initiatedByName and CustomNames then
        name = CustomNames.Get(initiatedByName)
    end

    local overrideName = private.getLocalisation("PullTimer")

    if not issecretvalue(name) and name then
        overrideName = private.getLocalisation("PullTimerBy") .. " " .. WrapTextInColorCode(name, color)
    end

    local eventinfo = {
        source = private.manager.SOURCES.Addon,
        sourceID = "pull",
        duration = timeleft,
        maxQueueDuration = 0,
        spellName = overrideName,
        spellID = 0,
        iconFileID = 134376,
        severity = 1,
        paused = false

    }
    private.Debug(overrideName .. ", time left: " .. tostring(timeRemaining) .. " seconds.")
    private.PullTimerEventId = private.manager.addEvent(eventinfo)
end

function AbilityTimeline:CANCEL_PLAYER_COUNTDOWN()
    if private.PullTimerEventId then
        private.manager.removeEvent(private.PullTimerEventId)
        private.PullTimerEventId = nil
    end
end

function AbilityTimeline:BreakCommand(msg)
    local seconds = (tonumber(msg) or -1) * 60
    if seconds < 0 or seconds > 3600 or (seconds > 0 and seconds < 60) then
        AbilityTimeline:Print(private.getLocalisation("BreakTimerUsage"))
    elseif IsEncounterInProgress() or (IsInGroup() and InChatMessagingLockdown()) then
        AbilityTimeline:Print(private.getLocalisation("BreakTimerUnavailable"))
    elseif not IsInGroup() then
        startBreak(seconds, UnitName("player"))
    elseif not UnitIsGroupLeader("player") and not UnitIsGroupAssistant("player") then
        AbilityTimeline:Print(private.getLocalisation("BreakTimerNoPermission"))
    else
        local message = ("%s-%s\t1\tBT\t%d"):format(UnitNameUnmodified("player"), GetNormalizedRealmName(), seconds)
        C_ChatInfo.SendAddonMessage(BREAK_PREFIX, message, IsInGroup(LE_PARTY_CATEGORY_INSTANCE) and "INSTANCE_CHAT" or "RAID")
    end
end

function AbilityTimeline:CHAT_MSG_ADDON(event, prefix, message, channel, sender)
    if prefix ~= BREAK_PREFIX or issecretvalue(message) then return end
    if channel ~= "PARTY" and channel ~= "RAID" and channel ~= "INSTANCE_CHAT" then return end
    local _, _, subPrefix, seconds = strsplit("\t", message)
    seconds = tonumber(seconds)
    if subPrefix ~= "BT" or not seconds or seconds < 0 or seconds > 3600 or (seconds > 0 and seconds < 60) then return end
    sender = Ambiguate(sender, "none")
    if IsEncounterInProgress() or not (UnitIsGroupLeader(sender) or UnitIsGroupAssistant(sender)) then return end ---@diagnostic disable-line: secret-condition
    startBreak(seconds, sender)
end

function AbilityTimeline:CHALLENGE_MODE_RESET(event, mapID)
    clearBusy()
end

function AbilityTimeline:CHALLENGE_MODE_START()
    local activeKeystoneLevel, activeAffixIDs, wasActiveKeystoneCharged = C_ChallengeMode.GetActiveKeystoneInfo() ---@diagnostic disable-line: wrong-flavor-api
    local challengeMapID = C_ChallengeMode.GetActiveChallengeMapID()
    if challengeMapID then
        local name, id, timeLimit, texture, backgroundTexture, mapID = C_ChallengeMode.GetMapUIInfo(challengeMapID)
        if name and timeLimit then
            local calenderTime = C_DateAndTime.GetCurrentCalendarTime()
            local adjustedTime = C_DateAndTime.AdjustTimeByMinutes(calenderTime, timeLimit / 60)
            local timeToDisplay = ("%d:%02d"):format(adjustedTime.hour, adjustedTime.minute)
            setBusy(private.getLocalisation("CurrentlyDoingMplusKey"), activeKeystoneLevel, name, timeToDisplay)
            return
        end
    end
    setBusy(private.getLocalisation("CurrentlyDoingMplusKeyFallback"))
end

function AbilityTimeline:CHALLENGE_MODE_COMPLETED()
    clearBusy()
    if private.db.profile.enableKeyRerollTimer then
        local info = C_ChallengeMode.GetChallengeCompletionInfo()
        if not info or not info.onTime then
            private.Debug("Challenge mode completed but not on time. Not adding timer.")
            return
        end
        local eventinfo = {
            source = private.manager.SOURCES.Addon,
            sourceID = "reroll",
            duration = 300,
            maxQueueDuration = 0,
            spellName = private.getLocalisation("RerollKey"),
            spellID = 0,
            iconFileID = 525134,
            severity = 1,
            paused = false

        }
        private.Debug("Challenge mode completed Adding timer for key reroll: 5 minutes.")
        private.RerollKeyEventId = private.manager.addEvent(eventinfo)
    end
end

-- TODO cancel the event if the player actually rerolls the key before the timer ends
function AbilityTimeline:ZONE_CHANGED_NEW_AREA()
    if private.RerollKeyEventId then
        private.manager.removeEvent(private.RerollKeyEventId)
        private.RerollKeyEventId = nil
    end
    clearBusy()
end
