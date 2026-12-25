local P = T.P
-- an encounter the addon ships boss timings for
local ENCOUNTER = 3176
local difficulty = P.Difficulties[#P.Difficulties]

---@param text string
---@param time number
---@return table
local reminder = function(text, time)
    return { text = text, spellId = 0, CombatTime = time, phase = 1, tag = "everyone" }
end

local open = function()
    P.openTimingsEditor({ dungeonEncounterID = ENCOUNTER, difficulty = difficulty })
    T.step(0.5, 0.1)
    return P.TIMINGS_EDITOR_WINDOW
end

---@return string[]
local savedTexts = function()
    local texts = {}
    for _, saved in ipairs(P.GetReminders(ENCOUNTER, difficulty)) do table.insert(texts, saved.text) end
    return texts
end

T.test("the editor opens with what is saved and closes", function()
    P.SetReminders(ENCOUNTER, difficulty, { reminder("Soak", 12) })
    local editor = open()
    T.ok(editor.frame:IsShown(), "shown")
    T.eq(#editor.reminders, 1, "reminders")
    T.eq(editor.reminders[1].text, "Soak", "text")
    T.ok(editor.bossTimings, "boss timings")
    T.eq(editor.bossFilterLabel:GetFontObject(), P.ThemeApply.FontObject("Muted"), "font of the boss abilities")
    P.RefreshTimingsEditor()
    P.closeTimingsEditor()
    T.step(0.5, 0.1)
    T.eq(P.TIMINGS_EDITOR_WINDOW, nil, "window left")
end)

T.test("adding, undoing and redoing", function()
    P.SetReminders(ENCOUNTER, difficulty, {})
    local editor = open()
    editor.addButton:Click()
    T.eq(#savedTexts(), 1, "saved after adding")
    editor.undoButton:Click()
    T.eq(#savedTexts(), 0, "saved after undoing")
    editor.redoButton:Click()
    T.eq(#savedTexts(), 1, "saved after redoing")
    P.closeTimingsEditor()
    T.step(0.5, 0.1)
end)

T.test("typed text is saved at once", function()
    P.SetReminders(ENCOUNTER, difficulty, {})
    local editor = open()
    editor.addButton:Click()
    editor.textBox:Fire("OnTextChanged", "So")
    editor.textBox:Fire("OnTextChanged", "Soak")
    T.eq(savedTexts()[1], "Soak", "saved text")
    T.ok(editor.drawTimer, "the view waits for the end of the typing")
    T.step(0.3, 0.1)
    T.eq(editor.drawTimer, nil, "the view waits after it")
    editor.textBox:Fire("OnTextChanged", "Move")
    -- before the view was drawn
    P.closeTimingsEditor()
    T.step(0.5, 0.1)
    T.eq(savedTexts()[1], "Move", "text saved before closing")
end)

T.test("a time over two hours isn't taken", function()
    P.SetReminders(ENCOUNTER, difficulty, {})
    local editor = open()
    editor.addButton:Click()
    local time = T.find(editor.inspector, function(widget)
        return widget.type == "AtEditBox" and widget:GetText():find("^%d+:%d%d$")
    end)
    local saved = function() return P.GetReminders(ENCOUNTER, difficulty)[1].CombatTime end
    time:Fire("OnTextChanged", "1:30")
    T.eq(saved(), 90, "saved time")
    time:Fire("OnTextChanged", "120:01")
    T.eq(saved(), 90, "saved time after a too large one")
    time:Fire("OnTextChanged", "120:00")
    T.eq(saved(), 7200, "saved time after two hours")
    P.closeTimingsEditor()
    T.step(0.5, 0.1)
end)

T.test("picking a sound", function()
    P.SetReminders(ENCOUNTER, difficulty, {})
    local editor = open()
    editor.addButton:Click()
    for _, tab in ipairs(editor.inspectorPanel.Tabs.Buttons) do
        if tab.key == "sound" then tab:Click() end
    end
    local findPicker = function()
        return T.find(editor.inspector, function(widget) return widget.type == "AtMediaPicker" end)
    end
    local saved = function() return P.GetReminders(ENCOUNTER, difficulty)[1].sound end
    findPicker():OpenList()
    local popup = T.upvalue(findPicker().OpenList, "popup")
    local none, sound = popup.Items[1], popup.Items[2]
    T.eq(none.name, "None", "first in the list")
    T.eq(none.PreviewButton:IsShown(), false, "preview of no sound")
    T.eq(sound.PreviewButton:IsShown(), true, "preview of a sound")

    local played = 0
    local original = PlaySoundFile
    PlaySoundFile = function() played = played + 1 end
    sound.PreviewButton:Click()
    PlaySoundFile = original
    T.eq(played, 1, "sounds of the preview")
    T.eq(saved(), nil, "sound after the preview")
    T.ok(popup:IsShown(), "list after the preview")

    local name = sound.name
    sound:Click()
    T.eq(saved(), name, "saved sound")
    findPicker():OpenList()
    popup.offset = 0
    popup.Search:SetText("None")
    popup.Items[1]:Click()
    T.eq(saved(), nil, "saved sound after picking none")
    P.closeTimingsEditor()
    T.step(0.5, 0.1)
end)

T.test("another profile closes the editor", function()
    local profile = P.db:GetCurrentProfile()
    P.SetReminders(ENCOUNTER, difficulty, { reminder("Soak", 12) })
    open()
    P.db:SetProfile("Other")
    T.step(0.5, 0.1)
    T.eq(P.TIMINGS_EDITOR_WINDOW, nil, "editor left")
    T.eq(#savedTexts(), 0, "reminders in the other profile")
    P.db:SetProfile(profile)
    T.step(0.5, 0.1)
    T.eq(savedTexts()[1], "Soak", "reminders in the first profile")
    P.db:DeleteProfile("Other")
end)

T.test("hiding the whole UI doesn't bring the settings back", function()
    P.openSettings("Reminders")
    T.step(0.3, 0.1)
    T.find(P.GetSettingsWindow(), function(widget)
        return widget.type == "AtButton" and widget.frame:GetText() == P.getLocalisation("SettingsOpenEncounterButton")
    end):Fire("OnClick")
    T.upvalue(P.IsEncounterPickerShown, "picker").onPick(ENCOUNTER)
    T.step(0.5, 0.1)
    UIParent:Hide()
    UIParent:Show()
    T.step(0.3, 0.1)
    T.eq(P.GetShownSettingsPage(), nil, "page shown")
    P.closeTimingsEditor()
    T.step(0.5, 0.1)
    T.eq(P.GetShownSettingsPage(), "Reminders", "page shown after closing the editor")
    T.reset()
end)

T.test("exporting, then importing it", function()
    P.SetReminders(ENCOUNTER, difficulty, { reminder("Soak", 12), reminder("Move", 30) })
    P.showExportDialog(ENCOUNTER, difficulty)
    T.step(0.3, 0.1)
    local text = T.find(P.EXPORT_DIALOG_WINDOW, function(widget) return widget.type == "AtMultiLineEditBox" end):GetText()
    P.EXPORT_DIALOG_WINDOW.closeButton:Click()
    T.eq(P.EXPORT_DIALOG_WINDOW, nil, "export dialog left")

    P.SetReminders(ENCOUNTER, difficulty, {})
    P.db.profile.importMergeMode = false
    local editor = open()
    P.showImportDialog(ENCOUNTER, editor, text, difficulty)
    T.step(0.3, 0.1)
    T.find(P.IMPORT_DIALOG_WINDOW, function(widget)
        return widget.type == "AtButton" and widget.frame:GetText() == P.getLocalisation("ImportButton")
    end):Fire("OnClick")
    T.eq(P.IMPORT_DIALOG_WINDOW, nil, "import dialog left")
    T.eq(#savedTexts(), 0, "saved during the countdown")
    T.step(6, 0.1)
    T.eq(table.concat(savedTexts(), ", "), "Soak, Move", "saved")
    T.eq(#editor.reminders, 2, "reminders in the editor")
    P.closeTimingsEditor()
    T.step(0.5, 0.1)
end)

T.test("the encounter picker opens an encounter", function()
    P.openSettings("Reminders")
    T.step(0.3, 0.1)
    T.find(P.GetSettingsWindow(), function(widget)
        return widget.type == "AtButton" and widget.frame:GetText() == P.getLocalisation("SettingsOpenEncounterButton")
    end):Fire("OnClick")
    T.eq(P.IsEncounterPickerShown(), true, "picker shown")
    local picker = T.upvalue(P.IsEncounterPickerShown, "picker")
    picker.onPick(ENCOUNTER)
    T.step(0.5, 0.1)
    T.eq(P.TIMINGS_EDITOR_WINDOW.encounterID, ENCOUNTER, "encounter in the editor")
    picker.frame:Hide()
    P.closeTimingsEditor()
    T.reset()
end)

T.test("a timer rule is added and removed", function()
    P.openSettings("CooldownChanges")
    T.step(0.3, 0.1)
    local changes = function() return P.CooldownText.GetSettings().shared.changes end
    local before = #changes()
    P.GetTimerRulesPage():Fire("OnSelect", "size", nil, 5)
    T.step(0.3, 0.1)
    T.eq(#changes(), before + 1, "rules after adding")
    local editor, rule = P.GetTimerRuleEditor()
    T.eq(rule.property, "size", "rule in the editor")
    editor.frame.Remove:Click()
    T.step(0.3, 0.1)
    T.eq(#changes(), before, "rules after removing")
    T.eq(P.GetTimerRuleEditor(), nil, "editor left")
    T.reset()
end)

T.finish()
