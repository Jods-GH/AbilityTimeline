-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1505] = private.BossTimings[1505] or {}
private.BossTimings[1505]["heroic"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 1,
["captureDigest"] = "43c4eda98a3d29282b88b059c3bf9fe1ad7e56f721d7f0604847fc550b0d9bc8",
["stages"] = {
[1] = {
["duration"] = 189.353,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 62442,
["spellId"] = 122752,
["name"] = "Shadow Breath",
["occurrence"] = 1,
["time"] = 11.122,
["minTime"] = 10.087,
["maxTime"] = 11.317,
["sampleCount"] = 25
},
{
["npcId"] = 62442,
["spellId"] = 122752,
["name"] = "Shadow Breath",
["occurrence"] = 2,
["time"] = 37.366,
["minTime"] = 35.952,
["maxTime"] = 37.635,
["sampleCount"] = 25
},
{
["npcId"] = 62442,
["spellId"] = 122752,
["name"] = "Shadow Breath",
["occurrence"] = 3,
["time"] = 63.143,
["minTime"] = 61.869,
["maxTime"] = 63.507,
["sampleCount"] = 25
},
{
["npcId"] = 62442,
["spellId"] = 122752,
["name"] = "Shadow Breath",
["occurrence"] = 4,
["time"] = 88.869,
["minTime"] = 87.362,
["maxTime"] = 89.356,
["sampleCount"] = 25
},
{
["npcId"] = 62442,
["spellId"] = 122752,
["name"] = "Shadow Breath",
["occurrence"] = 5,
["time"] = 115.321,
["minTime"] = 113.672,
["maxTime"] = 116.952,
["sampleCount"] = 25
}
}
}
},
["collectionFingerprint"] = "8d30df1c5c62a171829061ea59766f833e78f4fb4377fadafce2be1de7c30d55",
["hotfix"] = {

}
} end
