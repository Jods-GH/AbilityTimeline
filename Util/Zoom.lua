local appName, app = ...
---@class AbilityTimeline
local private = app

local function clamp(v, lo, hi)
   if v < lo then return lo end
   if v > hi then return hi end
   return v
end

---the crop (left, right, top, bottom) of an icon zoomed around its middle, 1 shows all of it; worked out from the
---full image instead of read back, an icon showing an encounter's texture can't be read while it is secret
---@param zoom number
---@param aspect number|nil -- width / height of the area it fills, its shorter side shows less of the image
private.ZoomCrop = function(zoom, aspect)
   local half = clamp(zoom, 0, 1) / 2
   local x, y = half * math.min(aspect or 1, 1), half / math.max(aspect or 1, 1)
   return 0.5 - x, 0.5 + x, 0.5 - y, 0.5 + y
end

---crops the icon and keeps the crop on it (atCrop) for the art cut from it
private.SetZoom = function(icon, zoom, aspect)
   local left, right, top, bottom = private.ZoomCrop(zoom, aspect)
   icon:SetTexCoord(left, right, top, bottom)
   icon.atCrop = { left, right, top, bottom }
end

---the width and height of an icon, size is its longer side
---@param size number
---@param ratio number -- width / height
---@return number, number
private.IconDimensions = function(size, ratio)
   local short = math.max(1, math.floor(size * math.min(ratio, 1 / ratio) + 0.5))
   if ratio < 1 then return short, size end
   return size, ratio > 1 and short or size
end

---where a piece of a merged icon sits, as shares of the icon from its top left: side by side, top to bottom in tall icons
---@param width number
---@param height number
---@param index number
---@param count number
---@return number x
---@return number y
---@return number width
---@return number height
private.IconPiece = function(width, height, index, count)
   if height > width then return 0, (index - 1) / count, 1, 1 / count end
   return (index - 1) / count, 0, 1 / count, 1
end
