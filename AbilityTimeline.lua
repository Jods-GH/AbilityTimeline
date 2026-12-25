local appName, app                             = ...
---@class AbilityTimeline
local private                                  = app
local AceGUI                                   = LibStub("AceGUI-3.0")
local LibEditMode                              = LibStub("LibEditMode")

private.activeFrames                             = {}

private.AT_THRESHHOLD                          = 0.8

private.ENCOUNTER_STATES                       = private.manager.STATES

local ZONES                                    = private.TIMELINE_ZONES
local RESORT_INTERVAL                          = 0.25
-- how much faster than the timeline a pushed back icon moves back to its real position once there is room again
local CATCH_UP_SPEED                           = 1

local getTimelineLayout = function()
   return private.db.global.timeline_frame[private.ACTIVE_EDITMODE_LAYOUT]
end

local getTimelineSettings = function()
   return private.db.profile.timeline_settings
end

local groupSettingsKeys = {
   [ZONES.WAITING] = "waiting_group",
   [ZONES.QUEUED] = "queued_group",
   [ZONES.PAUSED] = "paused_group",
   [ZONES.INLINE_PAUSED] = "paused_group",
}

-- reused, it is read right away
local mergeSettings = {}
local getMergeSettings = function(mergeTimers)
   mergeSettings.merge_timers = mergeTimers
   mergeSettings.merge_window = getTimelineSettings().merge_window
   return mergeSettings
end

local getGroupMergeSettings = function(zone)
   return getMergeSettings(private.db.profile[groupSettingsKeys[zone]].merge_timers)
end

---@type table<string, AtDynamicGroup>
private.TimelineGroups                         = {
   [ZONES.WAITING] = AceGUI:Create("AtDynamicGroup"):Setup(function()
      return private.WAITING_FRAME:GetGroupSettings()
   end, function()
      return private.WAITING_FRAME and private.WAITING_FRAME.frame
   end, function(grow)
      return private.WAITING_FRAME:ResolveGrow(grow)
   end),
   [ZONES.QUEUED] = AceGUI:Create("AtDynamicGroup"):Setup(function()
      return private.QUEUED_FRAME:GetGroupSettings()
   end, function()
      return private.QUEUED_FRAME and private.QUEUED_FRAME.frame
   end, function(grow)
      return private.QUEUED_FRAME:ResolveGrow(grow)
   end, function()
      return private.QUEUED_FRAME:GetSettings().attached
   end),
   [ZONES.PAUSED] = AceGUI:Create("AtDynamicGroup"):Setup(function()
      return private.PAUSED_FRAME:GetGroupSettings()
   end, function()
      return private.PAUSED_FRAME and private.PAUSED_FRAME.frame
   end, function(grow)
      return private.PAUSED_FRAME:ResolveGrow(grow)
   end, function()
      return private.PAUSED_FRAME:GetSettings().attached
   end),
}
local groups                                   = private.TimelineGroups

---returns the icon size used in a zone, the timeline's for an icon in none
---@param zone string|nil
---@return number
private.getZoneIconSize                        = function(zone)
   if zone == ZONES.WAITING then
      return private.WAITING_FRAME:GetIconSize()
   elseif zone == ZONES.QUEUED then
      return private.QUEUED_FRAME:GetIconSize()
   elseif zone == ZONES.PAUSED then
      return private.PAUSED_FRAME:GetIconSize()
   end
   return private.GetElementStyle("SpellIcon").Size
end

---returns the zone an icon should be displayed in
---@param state number
---@param positionRemaining number
---@return string
local getZone                                  = function(state, positionRemaining)
   local isWaiting = not (positionRemaining < getTimelineSettings().threshold_time)
   if state == private.ENCOUNTER_STATES.Queued then
      return ZONES.QUEUED
   elseif state == private.ENCOUNTER_STATES.Paused then
      if private.PAUSED_FRAME:IsActive() then
         return ZONES.PAUSED
      elseif isWaiting then
         return ZONES.WAITING
      end
      return ZONES.INLINE_PAUSED
   elseif isWaiting then
      return ZONES.WAITING
   end
   return ZONES.MOVING
end

---moves an icon into a zone
---@param eventID number
---@param widget AtAbilitySpellIcon
---@param zone string|nil
local setZone                                  = function(eventID, widget, zone)
   local frame = widget.frame
   if frame.zone == zone then return end
   local fromX, fromY = frame.zoneFromX, frame.zoneFromY
   -- a timer entering another zone leaves its previous merge group
   if frame.zone and groups[frame.zone] then
      groups[frame.zone]:Remove(eventID)
   end
   frame:Hide()
   frame.mergedInto = nil
   widget:SetMergedIcons(nil)
   frame.displayRemaining = nil
   frame.zone = zone
   if not zone then return end
   frame:ClearAllPoints()
   private.ThemeApply.SetIconSize(frame, "SpellIcon", private.getZoneIconSize(zone))
   if groups[zone] then
      groups[zone]:Add(eventID, frame, fromX, fromY)
   end
end

-- Capture every member's origin before any host changes zones or loses its anchors.
local captureZonePositions                     = function()
   for _, widget in pairs(private.activeFrames) do
      local frame = widget.frame
      frame.zoneFromX, frame.zoneFromY = nil, nil
      if frame.zone and (frame:IsShown() or frame.mergedInto) then
         frame.zoneFromX, frame.zoneFromY = (frame.mergedInto and frame.mergedInto.frame or frame):GetCenter()
      end
   end
end

local refreshAnchors                           = function()
   private.WAITING_FRAME:ApplyAnchor()
   private.QUEUED_FRAME:ApplyAnchor()
   private.PAUSED_FRAME:ApplyAnchor()
end

---returns if the waiting group continues the timeline in its travel direction, in that case its icons
---have to trail behind the icons that just started moving instead of jumping into their spot
---@return boolean
local waitingFollowsTimeline                   = function()
   local settings = private.WAITING_FRAME:GetSettings()
   return settings.attached and settings.attachPoint == private.GroupAnchor.ATTACH_AUTO and
       private.WAITING_FRAME:ResolveGrow(settings.grow) == private.GroupAnchor.getTimelineGrow(true)
end

local movingIcons                              = {}
local clusters                                 = {}

local applyMergedCluster                       = function(members, group)
   local host = members[1]
   for _, widget in ipairs(members) do
      if widget.frame.pendingEnter then host.frame.pendingEnter = true end
   end
   host:SetMergedIcons(members)
   for index, widget in ipairs(members) do
      local frame = widget.frame
      local eventID = frame.eventInfo.id
      if index == 1 then
         if frame.mergedInto then
            frame.mergedInto = nil
         end
         if group then group:Add(eventID, frame) end
      else
         if group then group:Remove(eventID) end
         if frame.mergeKey then widget:SetMergedIcons(nil) end
         if frame.mergedInto ~= host then private.ThemeApply.StopEnterEffects(frame) end
         frame.pendingEnter = nil
         frame.mergedInto = host
         frame:Hide()
      end
   end
end

local groupedIcons                             = {
   [ZONES.WAITING] = {},
   [ZONES.QUEUED] = {},
   [ZONES.PAUSED] = {},
}

local resolveGroupedMerges                     = function()
   for zone, widgets in pairs(groupedIcons) do
      local count = private.manager.clusterTimers(widgets, clusters, getGroupMergeSettings(zone))
      for i = 1, count do
         applyMergedCluster(clusters[i].members, groups[zone])
      end
      for _, widget in ipairs(widgets) do
         local frame = widget.frame
         local item = groups[zone].index[frame.eventInfo.id]
         widget:UpdateTimeline(frame.currentState, frame.timeRemaining, frame.positionRemaining, zone,
            frame.mergedInto or item and item.hiddenByLimit)
      end
   end
end

---merges moving icons with the same timing and pushes overlapping icons back, so no two moving icons overlap
---sets displayRemaining (the remaining time the icon is shown at) on every moving icon
---@param elapsed number
local resolveMovingCollisions                  = function(elapsed)
   local layout = getTimelineLayout()
   local settings = getTimelineSettings()
   local clusterCount = private.manager.clusterTimers(movingIcons, clusters, settings)

   -- the time one icon takes up on the timeline, later icons are pushed back by that much
   local moveSize = private.TIMELINE_FRAME:GetMoveSize()
   local iconTime = moveSize > 0 and
       (private.TimelineFrame.GetIconExtents(private.GetElementStyle("SpellIcon").Size) + layout.iconMargin) / moveSize * settings.threshold_time or 0
   local previous
   for i = 1, clusterCount do
      local members = clusters[i].members
      local host = members[1]
      local displayRemaining = clusters[i].remaining
      if settings.prevent_overlap then
         if previous then
            displayRemaining = math.max(displayRemaining, previous + iconTime)
         end
         -- glide back to the real position once the icon in front left instead of jumping
         local lastDisplayed = host.frame.displayRemaining
         if lastDisplayed then
            displayRemaining = math.max(displayRemaining, lastDisplayed - elapsed * (1 + CATCH_UP_SPEED))
         end
      end
      previous = displayRemaining
      applyMergedCluster(members)
      for _, widget in ipairs(members) do
         widget.frame.displayRemaining = displayRemaining
      end
   end
end

local inlinePausedIcons                        = {}
local zoneIcons                                = {}

local zoneMergesTimers                         = function(zone)
   if zone == ZONES.MOVING then return getTimelineSettings().merge_timers end
   return private.db.profile[groupSettingsKeys[zone]].merge_timers
end

-- Resolve the section for a whole cluster before grouping within sections. A timer slightly later than
-- its partners must not become a new standalone host at the old section's edge for the merge window.
local resolveMergedZones                       = function()
   local count = private.manager.clusterTimers(zoneIcons, clusters, getMergeSettings(true))
   for i = 1, count do
      local members = clusters[i].members
      local zone = members[1].frame.nextZone
      local merge = zoneMergesTimers(zone)
      for _, widget in ipairs(members) do
         merge = merge and zoneMergesTimers(widget.frame.nextZone)
      end
      for _, widget in ipairs(members) do
         local frame = widget.frame
         local target = merge and zone or frame.nextZone
         setZone(frame.eventInfo.id, widget, target)
         if target == ZONES.MOVING or target == ZONES.INLINE_PAUSED then
            table.insert(target == ZONES.MOVING and movingIcons or inlinePausedIcons, widget)
         else
            table.insert(groupedIcons[target], widget)
         end
      end
   end
end

---returns if the queued group stacks in the same column besides the timeline as the paused icons shown on the timeline
---@return boolean
local queuedSharesPausedColumn                 = function()
   local settings = private.QUEUED_FRAME:GetSettings()
   return settings.attached and settings.attachPoint == private.GroupAnchor.ATTACH_AUTO and
       settings.offsetX == 0 and settings.offsetY == 0 and
       private.QUEUED_FRAME:ResolveGrow(settings.grow) == private.GroupAnchor.getTimelineGrow(true)
end

---keeps paused icons shown besides the timeline clear of each other and of the queued stack in the same column
---sets displayRemaining (the remaining time the icon is shown at) on every inline paused icon
---@param elapsed number
local resolveInlinePausedCollisions            = function(elapsed)
   local layout = getTimelineLayout()
   local settings = getTimelineSettings()
   local moveSize = private.TIMELINE_FRAME:GetMoveSize()
   local preventOverlap = settings.prevent_overlap and moveSize > 0
   local clusterCount = private.manager.clusterTimers(inlinePausedIcons, clusters, getGroupMergeSettings(ZONES.INLINE_PAUSED))

   -- the queued stack grows from the near end, paused icons have to stay above it
   local minimum = 0
   if preventOverlap and queuedSharesPausedColumn() then
      local visible = groups[ZONES.QUEUED]:GetVisibleCount()
      if visible > 0 then
         local extent = visible * private.TimelineFrame.GetIconExtents(private.QUEUED_FRAME:GetIconSize()) +
             (visible - 1) * private.QUEUED_FRAME:GetSettings().spacing + layout.iconMargin
         minimum = extent / moveSize * settings.threshold_time
      end
   end
   local iconTime = preventOverlap and
       (private.TimelineFrame.GetIconExtents(private.GetElementStyle("SpellIcon").Size) + layout.iconMargin) / moveSize * settings.threshold_time or 0
   local previous
   for i = 1, clusterCount do
      local members = clusters[i].members
      local frame = members[1].frame
      local displayRemaining = clusters[i].remaining
      if preventOverlap then
         displayRemaining = math.max(displayRemaining, minimum)
         if previous then
            displayRemaining = math.max(displayRemaining, previous + iconTime)
         end
         -- glide down once there is room again instead of jumping
         if frame.displayRemaining then
            displayRemaining = math.max(displayRemaining, frame.displayRemaining - elapsed * (1 + CATCH_UP_SPEED))
         end
      end
      applyMergedCluster(members)
      for _, widget in ipairs(members) do
         widget.frame.displayRemaining = displayRemaining
      end
      previous = displayRemaining
   end
end

-- drives all timeline icons, decides their zone and lets the zone groups position them
local driver                                  = CreateFrame("Frame")
driver:Hide()
local resortElapsed                            = 0
driver:SetScript("OnUpdate", function(_, elapsed)
   local threshold = getTimelineSettings().threshold_time
   local moveSize = private.TIMELINE_FRAME:GetMoveSize()
   local followsTimeline = waitingFollowsTimeline()
   -- space the icons that entered the timeline still take up in front of the waiting group
   local waitingLeadOffset = 0
   local waitingSpace = private.TimelineFrame.GetIconExtents(private.GetElementStyle("SpellIcon").Size) + private.WAITING_FRAME:GetSettings().spacing
   wipe(movingIcons)
   wipe(inlinePausedIcons)
   wipe(zoneIcons)
   for _, widgets in pairs(groupedIcons) do wipe(widgets) end
   captureZonePositions()
   for eventID, widget in pairs(private.activeFrames) do
      local timeElapsed = private.manager.getEventTimeElapsed(eventID)
      local timeRemaining = private.manager.getEventRemainingTime(eventID)
      local state = private.manager.getEventState(eventID)
      local eventInfo = widget.frame.eventInfo
      -- an event that ended stays where it is until the manager removes it and the icon leaves from there
      local ended = state == private.ENCOUNTER_STATES.Finished or state == private.ENCOUNTER_STATES.Canceled
      if state and not ended and timeRemaining and eventInfo then
         if not timeElapsed or timeElapsed < 0 then timeElapsed = eventInfo.duration end
         local positionRemaining = eventInfo.duration - timeElapsed
         local frame = widget.frame
         frame.nextZone = getZone(state, positionRemaining)
         frame.positionRemaining = positionRemaining
         frame.timeRemaining = timeRemaining
         frame.currentState = state
         frame.mergeState = state
         table.insert(zoneIcons, widget)
      end
   end
   resolveMergedZones()
   resolveGroupedMerges()
   resolveInlinePausedCollisions(elapsed)
   for _, widget in ipairs(inlinePausedIcons) do
      local frame = widget.frame
      widget:UpdateTimeline(frame.currentState, frame.timeRemaining, frame.displayRemaining, ZONES.INLINE_PAUSED, frame.mergedInto)
   end
   resolveMovingCollisions(elapsed)
   for _, widget in ipairs(movingIcons) do
      local frame = widget.frame
      widget:UpdateTimeline(frame.currentState, frame.timeRemaining, frame.displayRemaining, ZONES.MOVING, frame.mergedInto)
      if followsTimeline and not frame.mergedInto then
         local travelled = (threshold - frame.displayRemaining) / threshold * moveSize
         waitingLeadOffset = math.max(waitingLeadOffset, waitingSpace - travelled)
      end
   end
   groups[ZONES.WAITING]:SetLeadOffset(waitingLeadOffset)
   -- remaining times only change their order while something is paused, so a regular resort is enough
   resortElapsed = resortElapsed + elapsed
   local resort = resortElapsed >= RESORT_INTERVAL
   if resort then
      resortElapsed = 0
      refreshAnchors()
   end
   for _, group in pairs(groups) do
      if resort or group:IsDirty() then
         group:Layout()
      end
      group:Animate(elapsed)
   end
   -- Visibility and enter effects are committed only after merging, limits and positions are resolved.
   for eventID, widget in pairs(private.activeFrames) do
      local frame = widget.frame
      local group = groups[frame.zone]
      local item = group and group.index[eventID]
      if frame.zone and not frame.mergedInto and (not group or item and not item.hiddenByLimit) then
         if frame.pendingEnter then
            frame.pendingEnter = nil
            private.ThemeApply.PlayEnter(frame, private.GetElementStyle("SpellIcon").Enter, true,
               frame.SpellIcon, frame.eventInfo.iconFileID)
         end
         frame:Show()
      end
   end
end)

---re-evaluates the zones, sizes and anchors of all timeline icons, call after changing any group related setting
private.refreshTimelineGroups                  = function()
   if not private.TIMELINE_FRAME or not private.WAITING_FRAME or not private.QUEUED_FRAME or not private.PAUSED_FRAME then return end
   refreshAnchors()
   captureZonePositions()
   for eventID, widget in pairs(private.activeFrames) do
      setZone(eventID, widget, nil)
   end
end

private.createTimelineIcon                     = function(eventID)
   if private.activeFrames[eventID] then
     -- private.Debug("Frame already exists for eventID".. eventID.. "removing existing frame")
      private.removeAtIconFrame(eventID)
   end
   local frame = AceGUI:Create("AtAbilitySpellIcon")
   frame.frame:Hide()
   frame:SetEventInfo(private.manager.getEventInfo(eventID), false, true)
   private.activeFrames[eventID] = frame
   if not driver:IsShown() then
      refreshAnchors()
      driver:Show()
   end
end

private.removeAtIconFrame                      = function(eventID)
   local frame = private.activeFrames[eventID]
   if frame then
      private.ThemeApply.StopTimelineMotion(frame.frame)
      local exitTime = 0
      if frame.frame:IsVisible() then
         exitTime = private.ThemeApply.PlayIconExit(frame.frame, private.GetElementStyle("SpellIcon").Exit,
            frame.frame.SpellIcon, frame.frame.eventInfo and frame.frame.eventInfo.iconFileID, nil,
            private.manager.getEventState(eventID))
      end
      -- a group keeps the icon's place free until it finished shattering
      if groups[frame.frame.zone] then
         groups[frame.frame.zone]:Hold(eventID, exitTime)
         frame.frame.zone = nil
      end
      setZone(eventID, frame, nil)
      frame.frame:Hide()
      frame:Release()
      private.activeFrames[eventID] = nil
      if not next(private.activeFrames) then
         driver:Hide()
      end
   else
      -- private.Debug("No frame found for eventID".. eventID)
   end
end

private.manager.RegisterCallback("AbilityTimeline", "EVENT_DISPLAY_START", function(_, eventID, display)
   if display ~= "timeline" then return end
   if not private.TIMELINE_FRAME.frame:IsVisible() then
      private.handleFrame(true)
   end
   private.createTimelineIcon(eventID)
end)

private.manager.RegisterCallback("AbilityTimeline", "EVENT_DISPLAY_STOP", function(_, eventID, display)
   if display ~= "timeline" then return end
   private.removeAtIconFrame(eventID)
   if not private.manager.hasVisibleEvents() and not LibEditMode:IsInEditMode() then
      private.handleFrame(false)
   end
end)

private.manager.RegisterCallback("AbilityTimeline", "EVENT_TICK", function(_, eventID)
   local frame = private.activeFrames[eventID]
   if frame then
      frame:PlayHighlight()
   end
end)

private.createTimelineFrame = function()
   private.TIMELINE_FRAME = AceGUI:Create("AtTimelineFrame")

   private.BIGICON_FRAME = AceGUI:Create("AtBigIconFrame")


   private.TEXT_HIGHLIGHT_FRAME = AceGUI:Create("AtTextHighlightFrame")

   private.WAITING_FRAME = AceGUI:Create("AtGroupAnchorFrame")
   private.WAITING_FRAME:Setup({
      dbKey = "waiting_group",
      title = "|TInterface\\AddOns\\AbilityTimeline\\Media\\Textures\\logo_transparent.png:32|t " ..
          private.getLocalisation("WaitingIconsFrameTitle"),
      defaultPosition = { point = 'CENTER', x = 410, y = 400 },
      atFarEnd = true,
      outsideTimeline = true,
      growTowardsFarEnd = true,
      hasModeSetting = false,
      onChange = private.refreshTimelineGroups,
   })

   private.QUEUED_FRAME = AceGUI:Create("AtGroupAnchorFrame")
   private.QUEUED_FRAME:Setup({
      dbKey = "queued_group",
      title = "|TInterface\\AddOns\\AbilityTimeline\\Media\\Textures\\logo_transparent.png:32|t " ..
          private.getLocalisation("QueuedIconsFrameTitle"),
      defaultPosition = { point = 'CENTER', x = 470, y = -150 },
      atFarEnd = false,
      growTowardsFarEnd = true,
      hasModeSetting = false,
      onChange = private.refreshTimelineGroups,
   })

   private.PAUSED_FRAME = AceGUI:Create("AtGroupAnchorFrame")
   private.PAUSED_FRAME:Setup({
      dbKey = "paused_group",
      title = "|TInterface\\AddOns\\AbilityTimeline\\Media\\Textures\\logo_transparent.png:32|t " ..
          private.getLocalisation("PausedIconsFrameTitle"),
      defaultPosition = { point = 'CENTER', x = 470, y = 350 },
      atFarEnd = true,
      growTowardsFarEnd = false,
      hasModeSetting = true,
      onChange = private.refreshTimelineGroups,
   })

   -- LibEditMode can report the layout while the first frame is still being created
   if private.ACTIVE_EDITMODE_LAYOUT then
      private.TimelineFrame.applyLayout(private.ACTIVE_EDITMODE_LAYOUT)
      private.BigIcon.applyLayout(private.ACTIVE_EDITMODE_LAYOUT)
      private.TextHighlight.applyLayout(private.ACTIVE_EDITMODE_LAYOUT)
      private.WAITING_FRAME:ApplyLayout(private.ACTIVE_EDITMODE_LAYOUT)
      private.QUEUED_FRAME:ApplyLayout(private.ACTIVE_EDITMODE_LAYOUT)
      private.PAUSED_FRAME:ApplyLayout(private.ACTIVE_EDITMODE_LAYOUT)
   end
end

private.handleFrame = function(show)
   if show then
      if not private.TIMELINE_FRAME.frame then
         private.createTimelineFrame()
      end
      if not private.TIMELINE_FRAME.frame:IsShown() then
         private.TIMELINE_FRAME.frame:Show()
         private.ThemeApply.PlayEnter(private.TIMELINE_FRAME.frame, private.GetElementStyle("Timeline").Enter)
      end
   else
      if private.TIMELINE_FRAME.frame then
         if private.TIMELINE_FRAME.frame:IsVisible() then
            private.ThemeApply.PlayExit(private.TIMELINE_FRAME.frame, private.GetElementStyle("Timeline").Exit)
         end
         private.TIMELINE_FRAME.frame:Hide()
      end
      private.removeAllFrames()
   end
end

private.removeAllFrames = function()
   for eventID, frame in pairs(private.activeFrames) do
      private.removeAtIconFrame(eventID)
   end
end
