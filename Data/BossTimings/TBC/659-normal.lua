-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[659] = private.BossTimings[659] or {}
private.BossTimings[659]["normal"] = {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 10,
["partition"] = 1,
["captureDigest"] = "578c5520f308ad0b0e5597e3790189a02ce8d8d4f54d8280900af3c77032caa6",
["stages"] = {
[1] = {
["duration"] = 44.804,
["sourcePhaseID"] = 1,
["sampleCount"] = 10,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 15689,
["spellId"] = 30522,
["name"] = "Nether Burn",
["occurrence"] = 1,
["time"] = 11.322,
["minTime"] = 11.29,
["maxTime"] = 11.404,
["medianTime"] = 11.322,
["sampleCount"] = 10
},
{
["npcId"] = 15689,
["spellId"] = 38549,
["name"] = "Empowerment",
["occurrence"] = 1,
["time"] = 14.334,
["minTime"] = 14.295,
["maxTime"] = 14.417,
["medianTime"] = 14.334,
["sampleCount"] = 10
},
{
["npcId"] = 15689,
["spellId"] = 37063,
["name"] = "Void Zone",
["occurrence"] = 1,
["time"] = 31.5965,
["minTime"] = 30.733,
["maxTime"] = 35.559,
["medianTime"] = 31.5965,
["sampleCount"] = 8
}
}
}
},
["collectionFingerprint"] = "3241c112bad1b7891f26ff596f09cf308194efbca2cc0ec92c54025cc5c58a9e",
["hotfix"] = {

}
}
