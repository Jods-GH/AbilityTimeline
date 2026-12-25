local P = T.P
local TRIGGER = Enum.EncounterEventColorTrigger.TimelineEvent

T.test("Blizzard's timers are colored by dispel type while an element uses it", function()
    local found, color
    for _, eventID in ipairs(C_EncounterEvents.GetEventList()) do
        for _, dispel in pairs(P.dispellTypeList) do
            if bit.band(C_EncounterEvents.GetEventInfo(eventID).icons or 0, dispel.mask) == dispel.mask then
                found, color = eventID, dispel.color
            end
        end
        if found then break end
    end
    T.ok(found, "event with a dispel type")
    local profile = P.db.profile
    local kept = profile.text_settings.colorOrder
    for _, key in ipairs({ "text_settings", "big_icon_text_settings", "highlight_text_settings" }) do
        profile[key].colorOrder = { "default" }
    end
    P.RefreshEventColorisation()
    local before = C_EncounterEvents.GetEventColor(found, TRIGGER)
    profile.text_settings.colorOrder = { "dispel", "default" }
    P.RefreshEventColorisation()
    local set = C_EncounterEvents.GetEventColor(found, TRIGGER)
    T.ok(math.abs(set.r - color.r) + math.abs(set.g - color.g) + math.abs(set.b - color.b) < 0.01, "color")
    profile.text_settings.colorOrder = { "default" }
    P.RefreshEventColorisation()
    local after = C_EncounterEvents.GetEventColor(found, TRIGGER)
    T.eq(after and after:GenerateHexColor(), before and before:GenerateHexColor(), "color without it")
    profile.text_settings.colorOrder = kept
end)

T.finish()
