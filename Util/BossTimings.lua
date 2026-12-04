local appName, app = ...
local private = app

-- Observations are shipped data, never part of the user's reminders or undo history.
private.GetBossTimings = function(encounterID, difficulty)
    local encounters = private.BossTimings
    local encounter = encounters and encounters[encounterID]
    return encounter and encounter[difficulty]
end

