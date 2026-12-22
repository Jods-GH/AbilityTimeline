-- everything ARGS.theme draws, run.py runs this file once per theme, for weather themes once per ARGS.part
local P, M = T.P, T.P.manager
local theme = ARGS.theme
local layout = P.ACTIVE_EDITMODE_LAYOUT
local ICON = 136025

P.db.global.bigicon_enabled[layout] = true
P.db.global.text_highlight_enabled[layout] = true

---@param part string
local runs = function(part) return not ARGS.part or ARGS.part == part end

local started = {}
M.RegisterCallback("AtTests", "EVENT_DISPLAY_START", function(_, eventID, display)
    started[eventID .. display] = true
end)

---runs a timer through every alert until it is gone
local runOut = function()
    local id = T.timer({ spellName = "Smash", duration = 6, iconFileID = ICON })
    T.step(8)
    for _, display in ipairs({ "timeline", "bigIcon", "textHighlight" }) do
        T.ok(started[id .. display], display .. " shown")
    end
    T.eq(M.getEventInfo(id), nil, "timer left after its end")
    T.reset()
end

T.test("applies", function()
    P.ApplyTheme(theme, true)
    T.eq(P.GetCurrentThemeKey(), theme, "theme")
end)

if runs("displays") then
    for name, direction in pairs(P.TIMELINE_DIRECTIONS) do
        T.test("timeline " .. name, function()
            P.db.global.timeline_frame[layout].travel_direction = direction
            P.TimelineFrame.applyLayout(layout)
            local width, height = P.TIMELINE_FRAME.frame:GetSize()
            T.eq(width > height, direction == P.TIMELINE_DIRECTIONS.HORIZONTAL, "lies on its side")
            for i = 1, 3 do T.timer({ duration = 6 * i, iconFileID = ICON }) end
            T.step(5)
            T.reset()
        end)
    end

    T.test("spell icons", function()
        T.timer({ duration = 14, iconFileID = ICON, icons = 8 + 128 })
        T.timer({ duration = 2, maxQueueDuration = 5, iconFileID = ICON })
        T.timer({ duration = 10, iconFileID = ICON, glow = P.GlowTypes.PROC, glowAlways = true })
        T.timer({ duration = 12, iconFileID = ICON })
        M.addEvent({ source = M.SOURCES.Addon, duration = 12, iconFileID = ICON })
        local paused = T.timer({ duration = 16, iconFileID = ICON })
        M.pauseEvent(paused)
        T.step(4)
        T.eq(M.getEventState(paused), M.STATES.Paused, "state")
        M.resumeEvent(paused)
        T.step(5)
        T.reset()
    end)

    for _, level in pairs(P.ANIMATION_LEVELS) do
        T.test("alerts, animations " .. level, function()
            P.SetAnimationLevel(level)
            runOut()
        end)
    end
    P.SetAnimationLevel(P.ANIMATION_LEVELS.FULL)
end

if runs("windows") then
    T.test("settings", function()
        P.openSettings()
        for _, page in ipairs(T.upvalue(P.RegisterSettingsPage, "pages")) do
            P.openSettings(page.key)
            T.step(0.3, 0.1)
            T.eq(P.GetShownSettingsPage(), page.key, "page")
        end
        P.closeSettings()
        T.step(1, 0.1)
    end)

    T.test("timing editor", function()
        P.openTimingsEditor({ dungeonEncounterID = 3176 })
        T.step(1, 0.1)
        T.ok(P.TIMINGS_EDITOR_WINDOW, "editor")
        P.closeTimingsEditor()
        T.step(1, 0.1)
    end)

    T.test("import dialog", function()
        P.showImportDialog(3176)
        T.step(1, 0.1)
        T.ok(P.IMPORT_DIALOG_WINDOW, "dialog")
        P.IMPORT_DIALOG_WINDOW.closeButton:Click()
        T.step(1, 0.1)
        T.eq(P.IMPORT_DIALOG_WINDOW, nil, "dialog left")
    end)

    T.test("export dialog", function()
        P.SetReminders(3176, P.Difficulties[1], { { spellId = 0, text = "Soak", CombatTime = 12 } })
        P.showExportDialog(3176, P.Difficulties[1])
        T.step(1, 0.1)
        T.ok(P.EXPORT_DIALOG_WINDOW, "dialog")
        P.EXPORT_DIALOG_WINDOW.closeButton:Click()
        T.step(1, 0.1)
        T.eq(P.EXPORT_DIALOG_WINDOW, nil, "dialog left")
    end)

    T.test("encounter picker", function()
        P.ShowEncounterPicker(function() end)
        T.step(1, 0.1)
        T.eq(P.IsEncounterPickerShown(), true, "shown")
        T.upvalue(P.IsEncounterPickerShown, "picker").frame:Hide()
        T.step(1, 0.1)
    end)

    T.test("rule window", function()
        P.openSettings("CooldownChanges")
        T.step(0.3, 0.1)
        P.GetTimerRulesPage():Fire("OnSelect", "size", nil, 5)
        T.step(1, 0.1)
        local editor = P.GetTimerRuleEditor()
        T.ok(editor, "window")
        editor.frame.Remove:Click()
        P.closeSettings()
        T.step(1, 0.1)
    end)

end

if runs("switching") then
    T.test("switching", function()
        P.openSettings("General")
        T.timer({ iconFileID = ICON })
        for _, key in ipairs({ P.DEFAULT_THEME, theme }) do
            P.ApplyTheme(key, true)
            T.step(1, 0.1)
            T.eq(P.GetCurrentThemeKey(), key, "theme")
        end
        T.reset()
    end)
end

if P.Themes[theme].Weather and runs("weather") then
    for _, period in ipairs(P.TIME_PERIODS) do
        T.test("time of day " .. period.Name, function()
            P.SetTestPeriod(period.Name)
            T.timer({ iconFileID = ICON })
            T.step(2, 0.1)
            T.reset()
        end)
    end
    for _, intensity in ipairs({ 0, 50, 100 }) do
        T.test("intensity " .. intensity, function()
            P.SetChosenIntensity(intensity)
            T.timer({ iconFileID = ICON })
            T.step(2, 0.1)
            T.reset()
        end)
    end
end

T.finish()
