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
["sampleCount"] = 100,
["partition"] = 1,
["captureDigest"] = "ae98bc8116b5b5df258ed422edc6605c294c4be525fa3b7319ce954ab7c4a73a",
["stages"] = {
[1] = {
["duration"] = 52.376,
["sourcePhaseID"] = 1,
["sampleCount"] = 100,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 15689,
["spellId"] = 30522,
["name"] = "Nether Burn",
["occurrence"] = 1,
["time"] = 11.3075,
["minTime"] = 9.928,
["maxTime"] = 11.561,
["medianTime"] = 11.3075,
["sampleCount"] = 100
},
{
["npcId"] = 15689,
["spellId"] = 38549,
["name"] = "Empowerment",
["occurrence"] = 1,
["time"] = 14.314,
["minTime"] = 12.964,
["maxTime"] = 14.57,
["medianTime"] = 14.314,
["sampleCount"] = 100
},
{
["npcId"] = 15689,
["spellId"] = 37063,
["name"] = "Void Zone",
["occurrence"] = 1,
["time"] = 32.348,
["minTime"] = 30.36,
["maxTime"] = 46.914,
["medianTime"] = 32.348,
["sampleCount"] = 98
},
{
["npcId"] = 15689,
["spellId"] = 37063,
["name"] = "Void Zone",
["occurrence"] = 2,
["time"] = 48.565,
["minTime"] = 46.708,
["maxTime"] = 51.816,
["medianTime"] = 48.565,
["sampleCount"] = 27
}
}
}
},
["collectionFingerprint"] = "3241c112bad1b7891f26ff596f09cf308194efbca2cc0ec92c54025cc5c58a9e",
["hotfix"] = {

}
}
