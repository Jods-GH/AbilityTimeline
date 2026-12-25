local P, M = T.P, T.P.manager

T.test("an icon's size and crop follow its aspect ratio", function()
    local dimensions = function(...) return ("%sx%s"):format(P.IconDimensions(...)) end
    T.eq(dimensions(40, 1), "40x40", "square")
    T.eq(dimensions(40, 2), "40x20", "wide")
    T.eq(dimensions(40, 0.5), "20x40", "tall")
    local crop = function(...) return ("%s %s %s %s"):format(P.ZoomCrop(...)) end
    T.eq(crop(1), "0 1 0 1", "crop of a square")
    T.eq(crop(1, 2), "0 1 0.25 0.75", "crop of a wide icon")
    T.eq(crop(1, 0.5), "0.25 0.75 0 1", "crop of a tall icon")
    T.eq(crop(0.5), "0.25 0.75 0.25 0.75", "crop of a zoomed icon")
end)

T.test("icons on the timeline get the aspect ratio", function()
    local id = T.timer({ duration = 5 })
    T.step(0.3)
    local frame = P.activeFrames[id].frame
    local size = frame:GetWidth()
    T.eq(frame:GetHeight(), size, "height of a square icon")
    P.SetThemeModification("Elements.SpellIcon.AspectRatio", 2)
    T.step(0.3)
    T.eq(frame:GetWidth(), size, "width of a wide icon")
    T.eq(frame:GetHeight(), size / 2, "height of a wide icon")
    P.SetThemeModification("Elements.SpellIcon.AspectRatio", 0.5)
    T.step(0.3)
    T.eq(frame:GetWidth(), size / 2, "width of a tall icon")
    T.eq(frame:GetHeight(), size, "height of a tall icon")
    P.ResetThemeModifications("Elements.SpellIcon.AspectRatio")
    T.step(0.3)
    T.eq(frame:GetHeight(), frame:GetWidth(), "height after a reset")
    T.reset()
end)

T.test("a group keeps its own icon size when the theme fades", function()
    local settings = P.WAITING_FRAME:GetSettings()
    local kept = settings.iconSize
    settings.iconSize = 21
    local id = T.timer({ duration = 300 })
    P.refreshTimelineGroups()
    T.step(0.3)
    local frame = P.activeFrames[id].frame
    T.eq(frame.zone, P.TIMELINE_ZONES.WAITING, "group")
    T.eq(frame:GetWidth(), 21, "size")
    -- as when the weather changes
    P.RefreshTheme(0.5)
    T.step(0.3)
    T.eq(frame:GetWidth(), 21, "size while the theme fades")
    T.step(0.5)
    T.eq(frame:GetWidth(), 21, "size after it")
    settings.iconSize = kept
    P.refreshTimelineGroups()
    T.reset()
end)

T.test("icons that share a time are split along their longer side", function()
    local ids = { T.timer({ duration = 5 }), nil }
    ids[2] = M.addEvent({ source = M.SOURCES.Addon, duration = M.getEventRemainingTime(ids[1]) })
    T.step(0.5)
    local merged
    for _, id in ipairs(ids) do
        local frame = P.activeFrames[id].frame
        if frame.mergeKey then merged = frame end
    end
    T.ok(merged, "merged icon")
    local offsets = function()
        local first, second = merged.MergeSlices[1], merged.MergeSlices[2]
        return second:GetLeft() - first:GetLeft(), first:GetTop() - second:GetTop()
    end
    local right, down = offsets()
    T.ok(right > 1 and math.abs(down) < 0.1, "side by side in a square icon")
    P.SetThemeModification("Elements.SpellIcon.AspectRatio", 0.5)
    T.step(0.3)
    right, down = offsets()
    T.ok(down > 1 and math.abs(right) < 0.1, "top to bottom in a tall icon")
    P.ResetThemeModifications("Elements.SpellIcon.AspectRatio")
    T.reset()
end)

T.finish()
