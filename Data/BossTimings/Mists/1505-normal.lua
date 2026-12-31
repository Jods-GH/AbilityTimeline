-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1505] = private.BossTimings[1505] or {}
private.BossTimings[1505]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 1,
["captureDigest"] = "3898b83d544509c3d0f9a7cf7d33bd2e56d55c8e6ee84c7c8a7d839dfde27de4",
["stages"] = {
[1] = {
["duration"] = 251.01,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 62442,
["spellId"] = 122752,
["name"] = "Shadow Breath",
["occurrence"] = 1,
["time"] = 11.068,
["minTime"] = 10.02,
["maxTime"] = 11.611,
["sampleCount"] = 25
},
{
["npcId"] = 62442,
["spellId"] = 122752,
["name"] = "Shadow Breath",
["occurrence"] = 2,
["time"] = 38.636,
["minTime"] = 36.903,
["maxTime"] = 41.679,
["sampleCount"] = 25
},
{
["npcId"] = 62442,
["spellId"] = 122752,
["name"] = "Shadow Breath",
["occurrence"] = 3,
["time"] = 67.709,
["minTime"] = 63.266,
["maxTime"] = 71.142,
["sampleCount"] = 25
},
{
["npcId"] = 62442,
["spellId"] = 122752,
["name"] = "Shadow Breath",
["occurrence"] = 4,
["time"] = 95.178,
["minTime"] = 90.362,
["maxTime"] = 101.882,
["sampleCount"] = 25
},
{
["npcId"] = 62442,
["spellId"] = 122752,
["name"] = "Shadow Breath",
["occurrence"] = 5,
["time"] = 119.5655,
["minTime"] = 116.288,
["maxTime"] = 120.992,
["sampleCount"] = 4
},
{
["npcId"] = 62442,
["spellId"] = 124176,
["name"] = "Gold Active",
["occurrence"] = 1,
["time"] = 249.228,
["minTime"] = 242.633,
["maxTime"] = 250.89,
["sampleCount"] = 23
}
}
}
},
["collectionFingerprint"] = "4dadde1b5e30b4c5e10415b5908b5d8198c5704d37d96ae0edd61e9e5438d60c",
["hotfix"] = {

}
} end
