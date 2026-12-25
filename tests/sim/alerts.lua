local P, M = T.P, T.P.manager
local profile = P.db.profile

P.db.global.bigicon_enabled[P.ACTIVE_EDITMODE_LAYOUT] = true
P.db.global.text_highlight_enabled[P.ACTIVE_EDITMODE_LAYOUT] = true

local alerts = {
    { name = "big icon", display = "bigIcon", shown = P.BIG_ICONS, settings = profile.big_icon_settings,
        kind = "BigIcon", parent = P.BIGICON_FRAME },
    { name = "text highlight", display = "textHighlight", shown = P.HIGHLIGHT_TEXTS, settings = profile.highlight_text_settings,
        kind = "TextHighlight", parent = P.TEXT_HIGHLIGHT_FRAME },
}

for _, alert in ipairs(alerts) do
    T.test(alert.name .. " shows from its threshold to the end", function()
        T.timer({ duration = alert.settings.threshold_time + 5 })
        T.step(4)
        T.eq(#alert.shown, 0, "before its threshold")
        T.step(2)
        T.eq(#alert.shown, 1, "past its threshold")
        T.step(alert.settings.threshold_time)
        T.eq(#alert.shown, 0, "after its end")
    end)

    T.test(alert.name .. " can be left out", function()
        T.timer({ duration = 3, allowedDisplays = { [alert.display] = false } })
        T.step(1)
        T.eq(#alert.shown, 0, "shown")
        T.reset()
    end)

    T.test(alert.name .. " shows after a preview used its frame", function()
        local preview = P.CreateSettingsPreview(alert.kind)
        local frame = preview.frame
        frame:SetParent(CreateFrame("Frame"))
        preview:Release()
        T.timer({ duration = 3 })
        T.step(0.2)
        T.eq(alert.shown[1].frame, frame, "frame")
        T.eq(frame:GetParent(), alert.parent.frame, "parent")
        T.reset()
    end)
end

T.test("a text that is shown gets another name", function()
    local id = T.timer({ spellName = "Smash", duration = 3 })
    T.step(0.2)
    local name = P.HIGHLIGHT_TEXTS[1].frame.SpellName
    T.ok(name:GetText():find("Smash", 1, true), "name")
    M.setEventOverrides(id, { spellName = "Move" })
    T.ok(name:GetText():find("Move", 1, true), "name after the change")
    T.reset()
end)

T.test("displays turned off show nothing", function()
    P.db.global.bigicon_enabled[P.ACTIVE_EDITMODE_LAYOUT] = false
    T.timer({ duration = 3 })
    T.step(1)
    T.eq(#P.BIG_ICONS, 0, "big icons")
    T.eq(#P.HIGHLIGHT_TEXTS, 1, "text highlights")
    P.db.global.bigicon_enabled[P.ACTIVE_EDITMODE_LAYOUT] = true
    T.reset()
end)

---the sounds played while a timer of info runs out
---@return table
local soundsOf = function(info)
    local played = {}
    local original = PlaySoundFile
    PlaySoundFile = function(file) table.insert(played, file) end
    local success, message = pcall(function()
        T.timer(info)
        T.step(info.duration + 1)
    end)
    PlaySoundFile = original
    if not success then error(message, 0) end
    return played
end

T.test("audio countdown", function()
    T.eq(#soundsOf({ duration = 7 }), 0, "sounds while it is off")
    profile.useAudioCountdowns = true
    local played = soundsOf({ duration = 7 })
    T.eq(#played, profile.audioCountdownTime, "sounds")
    T.ok(played[1]:find("5.ogg", 1, true) and played[5]:find("1.ogg", 1, true), "5 to 1")
    profile.useAudioCountdowns = false
    T.eq(#soundsOf({ duration = 7, countdown = 3 }), 3, "sounds of a timer with its own countdown")
    T.eq(#soundsOf({ duration = 7, countdown = 0 }), 0, "sounds of a timer without one")
    T.eq(#soundsOf({ duration = 2.5, countdown = 5 }), 3, "sounds of a timer that starts within its countdown")
end)

T.test("countdown text", function()
    local text = P.CooldownText.Format
    T.eq(text(9.4, {}), "10", "rounded up")
    T.eq(text(9.4, { rounding = "down" }), "9", "rounded down")
    T.eq(text(0.52, { precision = 1, rounding = "nearest" }), "0.5", "with decimals")
    T.eq(text(65, { format = "clock" }), "1:05", "as a clock")
    T.eq(text(0, {}), "", "at the end")
    T.timer({ duration = 4.9 })
    T.step(0.2)
    T.eq(P.BIG_ICONS[1].frame.CooldownText:GetText(), "5", "of the big icon")
    T.reset()
end)

---whether a timer of 20 s glows after 1 s and after 17 s
---@return boolean, boolean
local glowsAt = function(info)
    info.duration = 20
    local glows = false
    local original = P.EnableGlow
    P.EnableGlow = function(...)
        glows = true
        return original(...)
    end
    local early
    local success, message = pcall(function()
        T.timer(info)
        T.step(1)
        early, glows = glows, false
        T.step(16)
    end)
    P.EnableGlow = original
    T.reset()
    if not success then error(message, 0) end
    return early, glows
end

T.test("glow", function()
    local early, late = glowsAt({})
    T.eq(early or late, false, "without one")
    early, late = glowsAt({ glow = P.GlowTypes.PROC })
    T.eq(early, false, "before it is close")
    T.eq(late, true, "once it is close")
    T.eq(glowsAt({ glow = P.GlowTypes.PROC, glowAlways = true }), true, "from the start")
end)

T.test("a ready check, also by someone whose name is secret", function()
    local player = UnitName("player")
    for name, check in pairs({
        known = { initiator = player, time = 20, duration = 20, named = true },
        secret = { initiator = secretwrap(player), time = secretwrap(20), duration = 35, named = false },
    }) do
        T.addon:READY_CHECK("READY_CHECK", check.initiator, check.time)
        T.step(0.1)
        local info = M.getEventInfo(P.ReadyCheckEventId)
        T.eq(info.duration, check.duration, name .. " name, seconds")
        T.eq(info.spellName:find(player, 1, true) ~= nil, check.named, name .. " name shown")
        T.addon:READY_CHECK_FINISHED()
        T.eq(P.ReadyCheckEventId, nil, name .. " name, finished")
    end
    T.reset()
end)

T.finish()
