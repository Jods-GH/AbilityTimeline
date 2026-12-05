-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[745] = private.BossTimings[745] or {}
private.BossTimings[745]["normal"] = {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 10,
["partition"] = 9,
["captureDigest"] = "c69553566d5b6bea11785ebf858ed4e607156f50837dde176cae73fcf4cf48f7",
["stages"] = {
[1] = {
["duration"] = 40.959,
["sourcePhaseID"] = 1,
["sampleCount"] = 10,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 33118,
["spellId"] = 62488,
["name"] = "Activate Construct",
["occurrence"] = 1,
["time"] = 12.545,
["minTime"] = 11.047,
["maxTime"] = 18.7,
["medianTime"] = 12.545,
["sampleCount"] = 10
},
{
["npcId"] = 33118,
["spellId"] = 63474,
["name"] = "Scorch",
["occurrence"] = 1,
["time"] = 14.4785,
["minTime"] = 11.012,
["maxTime"] = 16.456,
["medianTime"] = 14.4785,
["sampleCount"] = 10
},
{
["npcId"] = 33118,
["spellId"] = 63472,
["name"] = "Flame Jets",
["occurrence"] = 1,
["time"] = 26.77,
["minTime"] = 23.476,
["maxTime"] = 28.509,
["medianTime"] = 26.77,
["sampleCount"] = 10
},
{
["npcId"] = 33118,
["spellId"] = 63474,
["name"] = "Scorch",
["occurrence"] = 2,
["time"] = 35.6525,
["minTime"] = 31.984,
["maxTime"] = 37.401,
["medianTime"] = 35.6525,
["sampleCount"] = 6
}
}
}
},
["collectionFingerprint"] = "fc06babe483e93f93795d9018c7a788d3be50fe37cd083afd2ee3e38225d68c3",
["hotfix"] = {

}
}
