-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1565] = private.BossTimings[1565] or {}
private.BossTimings[1565]["heroic"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 4,
["captureDigest"] = "b98d2047a0ca605e0bc7b9e432edb88feaa68ec88e6d435658c454a3bd12c3b1",
["stages"] = {
[1] = {
["duration"] = 110.044,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 67977,
["spellId"] = 135251,
["name"] = "Snapping Bite",
["occurrence"] = 1,
["time"] = 9.06,
["minTime"] = 6.406,
["maxTime"] = 9.778,
["sampleCount"] = 25
},
{
["npcId"] = 67977,
["spellId"] = 135251,
["name"] = "Snapping Bite",
["occurrence"] = 2,
["time"] = 17.27,
["minTime"] = 14.316,
["maxTime"] = 19.528,
["sampleCount"] = 25
},
{
["npcId"] = 67977,
["spellId"] = 136294,
["name"] = "Call of Tortos",
["occurrence"] = 1,
["time"] = 21.837,
["minTime"] = 21.552,
["maxTime"] = 22.068,
["sampleCount"] = 25
},
{
["npcId"] = 67977,
["spellId"] = 134920,
["name"] = "Quake Stomp",
["occurrence"] = 1,
["time"] = 31.049,
["minTime"] = 29.362,
["maxTime"] = 33.415,
["sampleCount"] = 25
},
{
["npcId"] = 67977,
["spellId"] = 135251,
["name"] = "Snapping Bite",
["occurrence"] = 3,
["time"] = 34.286,
["minTime"] = 28.52,
["maxTime"] = 38.497,
["sampleCount"] = 25
},
{
["npcId"] = 67977,
["spellId"] = 135251,
["name"] = "Snapping Bite",
["occurrence"] = 4,
["time"] = 43.042,
["minTime"] = 36.64,
["maxTime"] = 51.358,
["sampleCount"] = 25
},
{
["npcId"] = 67977,
["spellId"] = 135251,
["name"] = "Snapping Bite",
["occurrence"] = 5,
["time"] = 51.956,
["minTime"] = 44.75,
["maxTime"] = 59.434,
["sampleCount"] = 25
},
{
["npcId"] = 67977,
["spellId"] = 136010,
["name"] = "Growing Fury",
["occurrence"] = 1,
["time"] = 57.993,
["minTime"] = 57.349,
["maxTime"] = 85.249,
["sampleCount"] = 3
},
{
["npcId"] = 67977,
["spellId"] = 135251,
["name"] = "Snapping Bite",
["occurrence"] = 6,
["time"] = 60.97,
["minTime"] = 54.45,
["maxTime"] = 67.509,
["sampleCount"] = 25
},
{
["npcId"] = 67977,
["spellId"] = 135251,
["name"] = "Snapping Bite",
["occurrence"] = 7,
["time"] = 69.059,
["minTime"] = 62.632,
["maxTime"] = 75.743,
["sampleCount"] = 25
},
{
["npcId"] = 67977,
["spellId"] = 135251,
["name"] = "Snapping Bite",
["occurrence"] = 8,
["time"] = 78.733,
["minTime"] = 70.736,
["maxTime"] = 90.903,
["sampleCount"] = 21
},
{
["npcId"] = 67977,
["spellId"] = 134920,
["name"] = "Quake Stomp",
["occurrence"] = 2,
["time"] = 79.731,
["minTime"] = 77.94,
["maxTime"] = 90.937,
["sampleCount"] = 21
},
{
["npcId"] = 67977,
["spellId"] = 136294,
["name"] = "Call of Tortos",
["occurrence"] = 2,
["time"] = 82.298,
["minTime"] = 62.822,
["maxTime"] = 83.947,
["sampleCount"] = 25
},
{
["npcId"] = 67977,
["spellId"] = 135251,
["name"] = "Snapping Bite",
["occurrence"] = 9,
["time"] = 90.2385,
["minTime"] = 82.002,
["maxTime"] = 105.453,
["sampleCount"] = 10
},
{
["npcId"] = 67977,
["spellId"] = 136294,
["name"] = "Call of Tortos",
["occurrence"] = 3,
["time"] = 92.2665,
["minTime"] = 83.139,
["maxTime"] = 101.013,
["sampleCount"] = 14
},
{
["npcId"] = 67977,
["spellId"] = 136010,
["name"] = "Growing Fury",
["occurrence"] = 2,
["time"] = 99.809,
["minTime"] = 99.809,
["maxTime"] = 99.809,
["sampleCount"] = 1
},
{
["npcId"] = 67977,
["spellId"] = 136294,
["name"] = "Call of Tortos",
["occurrence"] = 4,
["time"] = 99.89,
["minTime"] = 98.498,
["maxTime"] = 101.112,
["sampleCount"] = 3
},
{
["npcId"] = 67977,
["spellId"] = 133939,
["name"] = "Furious Stone Breath",
["occurrence"] = 1,
["time"] = 100.296,
["minTime"] = 93.721,
["maxTime"] = 102.06,
["sampleCount"] = 5
},
{
["npcId"] = 67977,
["spellId"] = 136010,
["name"] = "Growing Fury",
["occurrence"] = 3,
["time"] = 103.061,
["minTime"] = 103.061,
["maxTime"] = 103.061,
["sampleCount"] = 1
},
{
["npcId"] = 67977,
["spellId"] = 135251,
["name"] = "Snapping Bite",
["occurrence"] = 10,
["time"] = 106.617,
["minTime"] = 99.99,
["maxTime"] = 107.988,
["sampleCount"] = 6
}
}
}
},
["collectionFingerprint"] = "c4a038029f64babad6f7c4fca518490d3f6a3a99761edb50abe1e70d2962ccdb",
["hotfix"] = {

}
} end
