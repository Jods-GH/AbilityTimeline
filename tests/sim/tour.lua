local P = T.P
local steps = T.upvalue(P.RefreshTourStep, "steps")
A_Admin.SetInCombat(false)

---@return table
local current = function() return steps[T.upvalue(P.RefreshTourStep, "index")] end
---@return boolean
local isActive = function() return T.upvalue(P.RefreshTourStep, "active") end

---@return Frame|nil
local target = function()
    local frames = T.upvalue(P.RefreshTourStep, "getTargets")(current())
    return frames[1]
end

local click = function() target():Click() end

---presses a button of the rule window
---@param frame Frame|nil
local press = function(frame) frame.obj:Fire("OnClick") end

-- only for game types without an Adventure Guide
local leftOut = { "EditTimings" }

-- what the player does at the steps that wait for it, the others go on with Next
local actions = {
    Test = click,
    Themes = function()
        T.find(P.GetSettingsWindow(), function(widget)
            return widget.type == "AtThemeCard" and widget.theme.Name == "MageFrost"
        end):Fire("OnClick")
    end,
    KeepTheme = function() P.GetThemeDialog().obj.back:Fire("OnClick") end,
    RulesAdd = function()
        local lanes = P.GetTimerRulesPage()
        lanes:Fire("OnSelect", "color", nil, 5)
    end,
    RulesAdvanced = function()
        local _, _, _, parts = P.GetTimerRuleEditor()
        parts.advanced[2].obj:Fire("OnValueChanged", true)
    end,
    RulesChoose = function() press(target()) end,
    RulesAddKind = function() press(target()) end,
    RulesBetween = function() press(select(3, P.GetTimerRuleEditor()).parts.between) end,
    RulesKindClose = click,
    RulesApply = function()
        click()
        -- the look overlaps a rule that is already there, which asks
        local editor = P.GetTimerRuleEditor()
        local useNew = editor and T.find(editor, function(widget)
            return widget.type == "AtButton" and widget.frame:GetText() == P.getLocalisation("CountdownUseNewLook")
        end)
        if useNew then useNew:Fire("OnClick") end
    end,
    Move = click,
    JournalButton = click,
    EditTimings = function() press(target()) end,
    EditorAdd = click,
    EditorBossTimers = click,
    EditorExport = click,
    EditorImport = click,
}

---goes through the tour until it is over or shows the step last, whose tour it closes
---@param goBack string|nil -- goes back once from every step from this one on, those before are only skipped
---@param last string|nil
---@return table<string, boolean> -- the keys of the steps shown
local walk = function(goBack, last)
    local seen, wentBack, isSkipping = {}, {}, goBack ~= nil
    P.StartTour()
    T.step(0.5, 0.1)
    for _ = 1, 6 * #steps do
        if not isActive() then return seen end
        local step, info = current(), P.GetTourCallout().info
        T.ok(P.GetTourCallout().frame:IsShown(), "callout of " .. step.key .. " shown")
        T.ok(not info.title:find("^Tour") and not info.text:find("^Tour"), "texts of " .. step.key)
        seen[step.key] = true
        if step.key == goBack then isSkipping = false end
        if step.key == last then
            info.onClose()
            return seen
        end
        if goBack and not isSkipping and not wentBack[step.key] and not info.backDisabled and step.key ~= "EditorCleanup" then
            wentBack[step.key] = true
            info.onBack()
            T.step(0.5, 0.1)
        elseif goBack and step.key == "EditorCleanup" then
            -- its Back deletes the examples and goes on
            info.onBack()
            T.step(0.5, 0.1)
        elseif actions[step.key] and not isSkipping and not (step.isDone and step.isDone()) then
            local success, message = pcall(actions[step.key])
            T.ok(success, step.key .. ": " .. tostring(message))
            T.step(0.5, 0.1)
            T.ok(not isActive() or current() ~= step, step.key .. " goes on")
        else
            T.ok(not info.nextDisabled, "Next of " .. step.key)
            info.onNext()
            T.step(0.5, 0.1)
        end
    end
    error("the tour doesn't end, it is at " .. current().key)
end

---@return boolean -- whether the reminder added during the tour is saved
local isExampleLeft = function()
    for _, difficulties in pairs(P.db.profile.difficultyReminders) do
        for _, reminders in pairs(difficulties) do
            for _, reminder in ipairs(reminders) do
                if reminder.text == P.getLocalisation("EditorNewReminder") then return true end
            end
        end
    end
    return false
end

if ARGS.part == "forward" then
    T.test("every step is shown", function()
        T.eq(T.IsTourDue(), true, "due")
        local seen = walk()
        T.eq(P.GetTourCallout().frame:IsShown(), false, "callout after the end")
        T.eq(P.IsTourDue(), false, "due after it")
        local missing = {}
        for _, step in ipairs(steps) do
            if not seen[step.key] and not tContains(leftOut, step.key) then table.insert(missing, step.key) end
        end
        T.eq(table.concat(missing, ", "), "", "steps left out")
        T.eq(isExampleLeft(), true, "example kept")
    end)
elseif ARGS.part == "settings" then
    T.test("going back in the settings", function() walk("Pages", "RulesLook") end)
elseif ARGS.part == "rules" then
    T.test("going back in the timer rules", function() walk("RulesAdd", "Reminders") end)
else
    T.test("going back in the editor, then deleting the examples", function()
        walk("Reminders")
        T.eq(isExampleLeft(), false, "example left")
    end)
end

T.finish()
