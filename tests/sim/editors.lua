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
