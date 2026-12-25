-- what rendering.py compares: each texture and text twice, drawn in a way known to work and in the one checked
local P = T.P
local justify
local TEXTURES = [[Interface\AddOns\AbilityTimeline\Media\Textures\Theme\Papercraft\]]

local cover = CreateFrame("Frame", nil, UIParent)
cover:SetAllPoints(UIParent)
cover:SetFrameStrata("TOOLTIP")
cover.Fill = cover:CreateTexture(nil, "BACKGROUND")
cover.Fill:SetAllPoints(cover)
cover.Fill:SetColorTexture(0, 0, 0, 1)

---@return Texture
local texture = function(x, y, width, height)
    local texture = cover:CreateTexture(nil, "ARTWORK")
    texture:SetSize(width, height)
    texture:SetPoint("TOPLEFT", cover, "TOPLEFT", x, -y)
    return texture
end

---@return FontString
local text = function(x, y)
    local text = cover:CreateFontString(nil, "OVERLAY")
    text:SetFont(P.ThemeApply.FontObject("Title"):GetFont(), 24, "")
    text:SetPoint("TOPLEFT", cover, "TOPLEFT", x, -y)
    return text
end

T.test("rendering", function()
    P.ApplyTheme("Papercraft", true)
    T.step(0.1)
    -- a sliced texture, with the full range of coordinates set
    for i = 0, 1 do
        local box = texture(20 + 200 * i, 20, 160, 100)
        box:SetTexture(TEXTURES .. "sketch_box.tga")
        if i == 1 then box:SetTexCoord(0, 1, 0, 1) end
        box:SetTextureSliceMargins(12, 12, 12, 12)
    end
    -- a strip turned upright
    texture(436, 38, 16, 64):SetColorTexture(1, 1, 1, 1)
    local strip = texture(612, 62, 64, 16)
    strip:SetColorTexture(1, 1, 1, 1)
    strip:SetRotation(math.rad(90))
    -- three by three copies
    for row = 0, 2 do
        for column = 0, 2 do
            texture(20 + 40 * column, 160 + 40 * row, 40, 40):SetTexture(TEXTURES .. "doodle_sun.tga")
        end
    end
    local tiles = texture(220, 160, 120, 120)
    tiles:SetTexture(TEXTURES .. "doodle_sun.tga", "REPEAT", "REPEAT")
    tiles:SetTexCoord(0, 3, 0, 3)
    -- a text as wide as it is
    for i = 0, 1 do
        local title = text(420 + 200 * i, 180)
        title:SetJustifyH("LEFT")
        if i == 0 then title:SetWidth(180) end
        title:SetText("Better Timeline")
    end
    -- a text whose font object is set after its justification
    local label = cover:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    label:SetJustifyH("LEFT")
    label:SetFontObject(P.ThemeApply.FontObject("Label"))
    justify = label:GetJustifyH()
end)

-- what is printed isn't shown with pictures, an error is
C_Timer.After(0, function() error("AT-RENDERING finished, justified " .. tostring(justify), 0) end)
