local appName, app = ...
---@class AbilityTimeline
local private = app
local AceGUI = LibStub("AceGUI-3.0")
local Type = "AtDialogFrame"
local Version = 1
local variables = { width = 380, offsetY = 120, padding = 16, headerHeight = 34, buttonHeight = 24 }

local function ApplySettings(self)
    if not self.active then return end
    private.ThemeApply.Window(self.frame, private.GetWindowStyle("Dialog"), nil, self.frame.Title)
    private.ThemeApply.FontRole(self.frame.Text, "Control")
end

local function Answer(self, accepted)
    local question = self.question
    if not question then return end
    local checked = self.check.frame:IsShown() and self.check:GetValue()
    local optionChecked = self.option.frame:IsShown() and self.option:GetValue()
    self.question = nil
    self.frame:Hide()
    self:Fire("OnClose")
    if accepted then
        question.onAccept(checked, optionChecked)
    elseif question.onBack then
        question.onBack(checked, optionChecked)
    end
end

local function OnAcquire(self)
    local frame = self.frame
    self.active = true
    frame:ClearAllPoints()
    frame:SetPoint("CENTER", UIParent, "CENTER", 0, variables.offsetY)
    frame:SetFrameStrata("FULLSCREEN_DIALOG")
    frame:SetWidth(variables.width)
    local padding = variables.padding
    local createCheck = function()
        local check = AceGUI:Create("AtCheckBox")
        check.frame:SetParent(frame)
        check:SetWidth(variables.width - padding * 2)
        return check
    end
    local option, check = createCheck(), createCheck()
    option.frame:SetPoint("TOPLEFT", frame.Text, "BOTTOMLEFT", 0, -padding)

    local createButton = function(anchor)
        local button = AceGUI:Create("AtButton")
        button:SetWidth((variables.width - padding * 3) / 2)
        button.frame:SetParent(frame)
        button.frame:SetPoint(anchor, frame, anchor, anchor == "BOTTOMLEFT" and padding or -padding, padding)
        button.frame:Show()
        return button
    end
    local back = createButton("BOTTOMLEFT")
    local accept = createButton("BOTTOMRIGHT")
    self.option, self.check, self.back, self.accept = option, check, back, accept
    back:SetCallback("OnClick", function() Answer(self, false) end)
    accept:SetCallback("OnClick", function() Answer(self, true) end)
    ApplySettings(self)
    if not self.closeHooked then
        frame:HookScript("OnHide", function()
            if not frame:IsShown() and not self:IsReleasing() then Answer(self, false) end
        end)
        self.closeHooked = true
    end
end

local function OnRelease(self)
    self.active = false
    self.question = nil
    private.ThemeApply.StopEnterEffects(self.frame)
    self.option:Release()
    self.check:Release()
    self.back:Release()
    self.accept:Release()
    self.option, self.check, self.back, self.accept = nil, nil, nil, nil
    self.frame.Title:SetText("")
    self.frame.Text:SetText("")
end

---asks { title, text, accept, acceptStyle, back, option, check, onAccept(checked, optionChecked),
---onBack(checked, optionChecked) }
local function SetQuestion(self, question)
    local frame = self.frame
    self.question = question
    frame.Title:SetText(question.title)
    frame.Text:SetText(question.text)
    local gamePad = C_GamePad ~= nil and frame.EnableGamePadButton ~= nil and C_GamePad.IsEnabled()
    local withButton = function(button, text)
        return gamePad and text and GetBindingText(button, 1) .. " " .. text or text
    end
    if frame.EnableGamePadButton then
        frame:EnableGamePadButton(gamePad)
    end
    local padding = variables.padding
    self.option:SetLabel(withButton("PAD3", question.option) or "")
    self.option:SetValue(false)
    self.option.frame:SetShown(question.option ~= nil)
    self.check.frame:SetPoint("TOPLEFT", question.option and self.option.frame or frame.Text, "BOTTOMLEFT", 0, -padding)
    self.check:SetLabel(withButton("PAD4", question.check) or "")
    self.check:SetValue(false)
    self.check.frame:SetShown(question.check ~= nil)
    self.accept:SetText(withButton("PAD1", question.accept))
    self.accept:SetStyle(question.acceptStyle or "Primary")
    self.back:SetText(withButton("PAD2", question.back) or "")
    self.back.frame:SetShown(question.back ~= nil)
    frame:SetHeight(variables.headerHeight + padding * 3 + frame.Text:GetStringHeight() +
        (question.option and self.option.frame:GetHeight() + padding or 0) +
        (question.check and self.check.frame:GetHeight() + padding or 0) + variables.buttonHeight + padding)
    frame:Show()
end

local function Constructor()
    local frame = CreateFrame("Frame", Type .. AceGUI:GetNextWidgetNum(Type), UIParent)
    frame:Hide()
    frame:SetFrameStrata("FULLSCREEN_DIALOG")
    frame:SetWidth(variables.width)
    frame:SetPoint("CENTER", UIParent, "CENTER", 0, variables.offsetY)
    frame:EnableMouse(true)
    -- closes with escape
    table.insert(UISpecialFrames, frame:GetName())
    local padding = variables.padding

    frame.Title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    frame.Title:SetPoint("TOPLEFT", frame, "TOPLEFT", padding, -10)
    frame.Text = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    frame.Text:SetPoint("TOPLEFT", frame, "TOPLEFT", padding, -variables.headerHeight - padding)
    frame.Text:SetWidth(variables.width - padding * 2)
    frame.Text:SetJustifyH("LEFT")
    frame.Text:SetWordWrap(true)
    frame.Text:SetSpacing(3)

    local widget = {
        type = Type,
        frame = frame,
        OnAcquire = OnAcquire,
        OnRelease = OnRelease,
        ApplySettings = ApplySettings,
        SetQuestion = SetQuestion,
    }
    if frame.EnableGamePadButton then
        frame:SetScript("OnGamePadButtonDown", function(_, button)
            if button == "PAD1" then
                Answer(widget, true)
            elseif button == "PAD2" then
                Answer(widget, false)
            elseif button == "PAD3" and widget.question and widget.question.option then
                widget.option:SetValue(not widget.option:GetValue())
            elseif button == "PAD4" and widget.question and widget.question.check then
                widget.check:SetValue(not widget.check:GetValue())
            end
        end)
    end
    private.RegisterThemed(widget)
    return AceGUI:RegisterAsWidget(widget)
end

AceGUI:RegisterWidgetType(Type, Constructor, Version)
