-- lays out what look.py photographs, ARGS.scene in ARGS.theme
local P = T.P
local L = {}
local ENCOUNTER = tonumber(ARGS.encounter)

local cover = CreateFrame("Frame", nil, UIParent)
cover:SetAllPoints()
cover:SetFrameStrata(ARGS.copies and "HIGH" or "BACKGROUND")
-- below the timeline, which is in the same strata
if not ARGS.copies then cover:SetFrameLevel(0) end
local background = cover:CreateTexture(nil, "BACKGROUND")
background:SetAllPoints()
background:SetColorTexture(0.15, 0.17, 0.2)

local label = function(text, x, y)
    local font = cover:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    font:SetPoint("CENTER", cover, "TOPLEFT", x, y)
    font:SetText(text)
end

---@param kind string
---@param x number
---@param y number
local createCopy = function(kind, x, y)
    local widget = P.CreateSettingsPreview(kind)
    widget.frame:SetParent(cover)
    widget.frame:ClearAllPoints()
    widget.frame:SetPoint("CENTER", cover, "TOPLEFT", x, y)
    widget.frame:SetFrameStrata("DIALOG")
    widget.frame:Hide()
    return widget
end

---the moments of the enter animation of kind in a row and those of the exit in one below, on copies started at
---different times
---@param kind string
L.moments = function(kind)
    local style = P.GetElementStyle(kind)
    local isIcon = kind ~= "Timeline" and kind ~= "TextHighlight"
    local art = isIcon and 237538 or nil
    local enters, exits = { 0.1, 0.4, 0.75 }, { 0.1, 0.3, 0.55, 0.85 }
    local copies = {}
    ---@param key string
    ---@param text string
    ---@param column number
    ---@param y number
    local place = function(key, text, column, y)
        copies[key] = createCopy(kind, 380 * column - 160, y)
        label(kind .. ": " .. text, 380 * column - 160, y - 95)
    end
    for i, share in ipairs(enters) do place("enter" .. i, ("enter %d %%"):format(share * 100), i, -160) end
    place("shown", "shown", 4, -160)
    copies.shown.frame:Show()
    for i, share in ipairs(exits) do
        place("exit" .. i, ("exit %d %%"):format(share * 100), i, -440)
        copies["exit" .. i].frame:Show()
    end
    T.step(0.5, 0.1)
    local exit = function(i)
        local frame = copies["exit" .. i].frame
        local time = P.ThemeApply.PlayExit(frame, style.Exit, isIcon and frame.SpellIcon or nil, art)
        frame:Hide()
        return time
    end
    local time = exit(#exits)
    local enterTime = P.GetMotion("Enter")
    if time == 0 then label("no exit animation", 800, -440) end
    -- the one that is furthest along starts first, all are photographed at the same moment
    local length = math.max(time * exits[#exits], enterTime * enters[#enters])
    local starts = {}
    for i = 1, #exits - 1 do
        table.insert(starts, { length - time * exits[i], function() exit(i) end })
    end
    for i, share in ipairs(enters) do
        table.insert(starts, { length - enterTime * share, function()
            local frame = copies["enter" .. i].frame
            frame:Show()
            P.ThemeApply.PlayEnter(frame, style.Enter, isIcon, isIcon and frame.SpellIcon or nil, art)
        end })
    end
    table.sort(starts, function(a, b) return a[1] < b[1] end)
    local now = 0
    for _, start in ipairs(starts) do
        if start[1] - now > 0.005 then T.step(start[1] - now, math.min(0.02, start[1] - now)) end
        now = math.max(now, start[1])
        start[2]()
    end
    if length - now > 0.005 then T.step(length - now, math.min(0.02, length - now)) end
end

L.timeline = function(direction)
    local M = P.manager
    P.db.global.timeline_frame[P.ACTIVE_EDITMODE_LAYOUT].travel_direction = direction
    P.TimelineFrame.applyLayout(P.ACTIVE_EDITMODE_LAYOUT)
    local icons = P.TEST_ICONS
    T.timer({ spellName = "Queued", duration = 4, maxQueueDuration = 60, iconFileID = icons[1] })
    local paused = T.timer({ spellName = "Paused", duration = 25, iconFileID = icons[2] })
    M.pauseEvent(paused)
    T.timer({ spellName = "Merged", duration = 9, iconFileID = icons[3] })
    M.addEvent({ source = "Addon", spellName = "Merged", duration = 9, iconFileID = icons[4] })
    T.timer({ spellName = "Magic, tank", duration = 13, iconFileID = icons[5], icons = 8 + 128 })
    T.timer({ spellName = "Glowing", duration = 17, iconFileID = icons[6], glow = P.GlowTypes.PROC, glowAlways = true })
    T.timer({ spellName = "Waiting", duration = 60, iconFileID = icons[1] })
    T.step(5, 0.1)
end

local scenes = {
    ["timeline-vertical"] = function() L.timeline(P.TIMELINE_DIRECTIONS.VERTICAL) end,
    ["timeline-horizontal"] = function() L.timeline(P.TIMELINE_DIRECTIONS.HORIZONTAL) end,
    ["timeline-animation"] = function() L.moments("Timeline") end,
    ["timeline-tall"] = function()
        P.SetThemeModification("Elements.SpellIcon.AspectRatio", 0.5)
        L.timeline(P.TIMELINE_DIRECTIONS.VERTICAL)
    end,
    icons = function() L.moments("SpellIcon") end,
    ["icons-wide"] = function()
        P.SetThemeModification("Elements.SpellIcon.AspectRatio", 2)
        L.moments("SpellIcon")
    end,
    bigicon = function() L.moments("BigIcon") end,
    text = function() L.moments("TextHighlight") end,
    countdown = function()
        P.db.profile.big_icon_settings.threshold_time = 10
        for i, remaining in ipairs({ 10, 3, 0.5 }) do
            local copy = createCopy("BigIcon", 40 + 300 * (i - 0.5), -120)
            copy.startTime, copy.duration = GetTime() + remaining - 10, 10
            copy.frame.Cooldown:SetCooldown(copy.startTime, 10)
            copy.frame:Show()
            label(("BigIcon: countdown at %s s"):format(remaining), 40 + 300 * (i - 0.5), -215)
        end
    end,
    opening = function() P.openSettings("General") end,
    closing = function()
        P.openSettings("General")
        T.step(2, 0.1)
        P.closeSettings()
    end,
    general = function() P.openSettings("General") end,
    options = function() P.openSettings("ThemeOptions") end,
    theme = function() P.openSettings("Theme") end,
    cooldown = function() P.openSettings("Cooldown") end,
    editor = function() P.openTimingsEditor({ dungeonEncounterID = ENCOUNTER }) end,
    import = function() P.showImportDialog(ENCOUNTER) end,
    tour = function() P.StartTour() end,
    timelinepage = function() P.openSettings("Timeline") end,
    spellicons = function() P.openSettings("SpellIcons") end,
    bigicons = function() P.openSettings("BigIcon") end,
    highlights = function() P.openSettings("TextHighlight") end,
    reminders = function() P.openSettings("Reminders") end,
    profiles = function() P.openSettings("Profiles") end,
    rules = function()
        P.openSettings("CooldownChanges")
        T.step(0.3, 0.1)
        P.GetTimerRulesPage():Fire("OnSelect", "size", nil, 5)
    end,
    picker = function() P.ShowEncounterPicker(function() end) end,
    export = function()
        P.SetReminders(ENCOUNTER, P.Difficulties[1], { { spellId = 0, text = "Soak", CombatTime = 12 } })
        P.showExportDialog(ENCOUNTER, P.Difficulties[1])
    end,
    question = function()
        P.openSettings("Profiles")
        T.step(0.3, 0.1)
        T.find(P.GetSettingsWindow(), function(widget)
            return widget.type == "AtButton" and widget.frame:GetText() == P.getLocalisation("ProfilesResetButton")
        end):Fire("OnClick")
    end,
}

for i = 1, STATICPOPUP_NUMDIALOGS or 4 do
    if _G["StaticPopup" .. i] then _G["StaticPopup" .. i]:Hide() end
end
local finished, message = pcall(function()
    -- before the theme, which would fade into it over PERIOD_FADE
    if ARGS.period then P.SetTestPeriod(ARGS.period) end
    P.ApplyTheme(ARGS.theme, true)
    -- an unavailable theme falls back to the default one
    T.eq(P.GetCurrentThemeKey(), ARGS.theme, "theme")
    T.step(0.5)
    scenes[ARGS.scene]()
    -- some themes take seconds to draw a window
    T.step(ARGS.copies and 0.02 or (ARGS.scene == "opening" or ARGS.scene == "closing") and 0.2 or 4, ARGS.copies and 0.02 or 0.1)
end)
-- errors that stop this file aren't in the output of a screenshot, those of timers are: look.py waits for this one
C_Timer.After(0, function() error(finished and "AT-LOOK finished" or message, 0) end)
A_Admin.AdvanceTime(0.001)
