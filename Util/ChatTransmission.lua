local appName, app = ...
---@class AbilityTimeline
local private = app
local AceCom = LibStub("AceComm-3.0")
local issecretvalue = issecretvalue or function() return false end
local InChatMessagingLockdown = C_ChatInfo.InChatMessagingLockdown or function() return false end
local CHAT_LINK_FORMAT = "|cffffff00|Hgarrmission:abilitytimeline-%s:%i:%s|h[Ability Timeline Reminder]|h|r"
local CHAT_LINK_MESSAGE = "BetterTimeline Reminder: %i %s"
local COM_CHAT_PREFIX = "AbilityTimeline"
local CHAT_REQUEST_PREFIX = "request:"
local CHAT_REQUEST_MESSAGE = CHAT_REQUEST_PREFIX .. "%i:%s"
local CHAT_REMINDERS_PREFIX = "reminders-"
-- Format: reminders-dungeonID-journalID-instanceID-encodedData
local CHAT_REMINDERS_MESSAGE = CHAT_REMINDERS_PREFIX .. "%i-%i-%i-%s"
-- seconds until the requester is told that nothing came back, requests that are refused are never answered
local REQUEST_TIMEOUT = 15
-- what was shared since the last reload, per encounter and difficulty; requests are only answered from here
local sharedReminders = {}
-- seconds until the same player gets the same reminders again
local ANSWER_COOLDOWN = 30
local recentAnswers = {}
-- the encounters requested per player, only their replies are accepted
local requestedReminders = {}
private.FindComChannel = function()
    if IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then
        return "INSTANCE_CHAT"
    elseif IsInRaid() then
        return "RAID"
    elseif IsInGroup() then
        return "PARTY"
    else
        return nil
    end
end
local ExportToChat = function(exportText, target)
    if InChatMessagingLockdown() then
        private.Debug("ExportToChat: In chat messaging lockdown, cannot send reminders.")
        return
    elseif private.FindComChannel() == nil then
        private.Debug("ExportToChat: Not in a group, cannot send reminders.")
        return
    end

    AceCom:SendCommMessage(COM_CHAT_PREFIX, exportText,
        "WHISPER",
        target, 'BULK', nil, nil)
end

local ChatHandler = function(prefix, message, _, sender)
    if InChatMessagingLockdown() or prefix ~= COM_CHAT_PREFIX or sender == UnitName("player") then return end
    if string.find(message, CHAT_REQUEST_PREFIX) then
        private.Debug("ChatHandler: Received reminder request from " .. sender)
        local encounterID, difficulty = string.match(message, CHAT_REQUEST_PREFIX .. "(%d+):?(%a*)")
        encounterID = tonumber(encounterID)
        if encounterID then
            local shared = sharedReminders[encounterID]
            difficulty = shared and (private.GetDifficultyFromText(difficulty) or shared.latest)
            local exportText = shared and shared[difficulty]
            local answer = ("%s:%d:%s"):format(sender, encounterID, tostring(difficulty))
            if exportText and recentAnswers[answer] then
                private.Debug("ChatHandler: Already sent these reminders to " .. sender)
            elseif exportText then
                recentAnswers[answer] = true
                C_Timer.After(ANSWER_COOLDOWN, function()
                    recentAnswers[answer] = nil
                end)
                ExportToChat(exportText, sender)
            else
                private.Debug("ChatHandler: Reminders were not shared this session for encounter ID " .. encounterID)
            end
        else
            private.Debug("ChatHandler: Invalid request format couldn't find encounter ID" .. message)
        end
    elseif string.find(message, CHAT_REMINDERS_PREFIX) then
        local prefix, encounterIDStr, journalIDStr, instanceIDStr, encodedReminders = strsplit("-", message, 5)
        local encounterID = tonumber(encounterIDStr)
        local journalEncounterID = tonumber(journalIDStr)
        local journalInstanceID = tonumber(instanceIDStr)

        if not encounterID or not encodedReminders or encodedReminders == "" then
            private.Debug("ChatHandler: Invalid reminders data received - missing encounterID or encodedReminders")
            return
        end

        local requested = requestedReminders[sender]
        if not requested or not requested[encounterID] then
            private.Debug("ChatHandler: Ignoring reminders from " .. sender .. " that were not requested")
            return
        end
        requested[encounterID] = nil
        private.Debug("ChatHandler: Received reminders from " .. sender .. " for encounter ID " .. encounterIDStr)

        if private.IMPORT_DIALOG_WINDOW then
            private.Print(private.getLocalisation("ReminderRequestImportOpen"):format(sender))
            return
        end

        private.RegisterEncounter(encounterID)

        private.ImportUtil:ParseImportText(encodedReminders)
        local difficulty = private.ImportUtil.lastParsedDifficulty or private.db.profile.editor.difficulty
        local info = private.GetEncounterInfo(encounterID) or {}
        local params = {
            difficulty = difficulty,
            journalEncounterID = journalEncounterID ~= 0 and journalEncounterID or info.journalEncounterID,
            journalInstanceID = journalInstanceID ~= 0 and journalInstanceID or info.journalInstanceID,
            dungeonEncounterID = encounterID,
            name = info.name,
            instanceName = info.instanceName,
        }

        -- Open timings editor and show import dialog with the received data
        private.openTimingsEditor(params)
        private.showImportDialog(encounterID, private.TIMINGS_EDITOR_WINDOW, encodedReminders, difficulty)
    end
end

private.StartExportingToChat = function(encounterID, difficulty)
    difficulty = difficulty or private.db.profile.editor.difficulty
    if InChatMessagingLockdown() then
        private.Debug("ExportToChat: In chat messaging lockdown, cannot send reminders.")
        return
    elseif private.FindComChannel() == nil then
        private.Debug("ExportToChat: Not in a group, cannot send reminders.")
        return
    end
    local encodedReminders = private.ImportUtil:ExportAsEncoded(private.GetReminders(encounterID, difficulty),
        encounterID, difficulty)
    if encodedReminders == "" then
        private.Debug("ExportToChat: Failed to encode reminders for encounter ID " .. encounterID)
        return
    end
    -- not every client has the Adventure Guide, 0 stands for no journal id
    local editor = private.TIMINGS_EDITOR_WINDOW
    local info = editor and editor.encounterID == encounterID and editor or private.GetEncounterInfo(encounterID) or {}
    local shared = sharedReminders[encounterID] or {}
    sharedReminders[encounterID] = shared
    shared[difficulty] = CHAT_REMINDERS_MESSAGE:format(encounterID, info.journalEncounterID or 0,
        info.journalInstanceID or 0, encodedReminders)
    shared.latest = difficulty

    local msg = CHAT_LINK_MESSAGE:format(encounterID, difficulty)
    private.Debug("Sending reminder link to " ..
        private.FindComChannel() .. " for encounter ID " .. encounterID .. " link: " .. msg)
    C_ChatInfo.SendChatMessage(msg, private.FindComChannel())
end

AceCom:RegisterComm(COM_CHAT_PREFIX, ChatHandler)

-- this is inspired by WeakAuras / MDT link handling
hooksecurefunc("SetItemRef", function(link, text)
    if not issecretvalue(link) and link and link:find("^garrmission:abilitytimeline%-") then
        if InChatMessagingLockdown() then
            private.Debug("SetItemRef: In chat messaging lockdown, cannot request reminders.")
            private.Print(private.getLocalisation("ReminderRequestLockdown"))
            return
        end
        local sender, encounterIDStr, difficulty = link:match("^garrmission:abilitytimeline%-([^:]+):(%d+):?(%a*)")
        difficulty = private.GetDifficultyFromText(difficulty) or private.db.profile.editor.difficulty

        -- If shift-clicked, insert the original message into chat frame for forwarding (only own links)
        if IsShiftKeyDown() and sender and encounterIDStr then
            -- Only allow forwarding our own links
            if Ambiguate(sender, "none") == UnitName("player") then
                local encounterID = tonumber(encounterIDStr)
                if not sharedReminders[encounterID] or not sharedReminders[encounterID][difficulty] then
                    private.Debug("Not forwarding a reminder link that was not shared this session: " .. link)
                    return
                end
                local originalMessage = CHAT_LINK_MESSAGE:format(encounterID, difficulty)
                local chatFrame = DEFAULT_CHAT_FRAME
                if chatFrame and chatFrame.editBox then
                    if not chatFrame.editBox:IsShown() then
                        ChatFrameUtil.ActivateChat(chatFrame.editBox)
                    end
                    chatFrame.editBox:Insert(originalMessage)
                end
            end
            return
        end

        if sender and encounterIDStr then
            local target = Ambiguate(sender, "none")
            if target == UnitName("player") then
                private.Debug("Ignoring reminder link from self: " .. sender)
                return
            end
            local encounterID = tonumber(encounterIDStr)
            private.Debug("Requesting Reminders from " .. sender .. " for encounter " .. encounterID)
            requestedReminders[target] = requestedReminders[target] or {}
            local request = {}
            requestedReminders[target][encounterID] = request
            C_Timer.After(REQUEST_TIMEOUT, function()
                if requestedReminders[target][encounterID] == request then
                    private.Print(private.getLocalisation("ReminderRequestTimeout"):format(target))
                end
            end)
            local requestText = CHAT_REQUEST_MESSAGE:format(encounterID, difficulty)
            AceCom:SendCommMessage(COM_CHAT_PREFIX, requestText,
                "WHISPER",
                sender, 'NORMAL', nil, nil)
        else
            private.Debug("Failed to parse reminder link: " .. link)
        end
        return
    end
end)

local filterfunc = function(self, event, msg, author, ...)
    if msg and string.find(msg, CHAT_LINK_MESSAGE:sub(1, 24)) then
        local encounterID, difficulty = msg:match("BetterTimeline Reminder: (%d+)%s*(%a*)")
        encounterID = tonumber(encounterID)
        difficulty = private.GetDifficultyFromText(difficulty) or private.db.profile.editor.difficulty
        if encounterID then return false, CHAT_LINK_FORMAT:format(author, encounterID, difficulty), author, ... end
    end
    return false, msg, author, ...
end
ChatFrameUtil.AddMessageEventFilter("CHAT_MSG_CHANNEL", filterfunc)
ChatFrameUtil.AddMessageEventFilter("CHAT_MSG_GUILD", filterfunc)
ChatFrameUtil.AddMessageEventFilter("CHAT_MSG_PARTY", filterfunc)
ChatFrameUtil.AddMessageEventFilter("CHAT_MSG_PARTY_LEADER", filterfunc)
ChatFrameUtil.AddMessageEventFilter("CHAT_MSG_RAID", filterfunc)
ChatFrameUtil.AddMessageEventFilter("CHAT_MSG_RAID_LEADER", filterfunc)
ChatFrameUtil.AddMessageEventFilter("CHAT_MSG_SAY", filterfunc)
ChatFrameUtil.AddMessageEventFilter("CHAT_MSG_WHISPER", filterfunc)
ChatFrameUtil.AddMessageEventFilter("CHAT_MSG_WHISPER_INFORM", filterfunc)
ChatFrameUtil.AddMessageEventFilter("CHAT_MSG_BN_WHISPER", filterfunc)
ChatFrameUtil.AddMessageEventFilter("CHAT_MSG_BN_WHISPER_INFORM", filterfunc)
ChatFrameUtil.AddMessageEventFilter("CHAT_MSG_INSTANCE_CHAT", filterfunc)
ChatFrameUtil.AddMessageEventFilter("CHAT_MSG_INSTANCE_CHAT_LEADER", filterfunc)
