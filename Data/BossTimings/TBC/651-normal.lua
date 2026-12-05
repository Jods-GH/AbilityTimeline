-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[651] = private.BossTimings[651] or {}
private.BossTimings[651]["normal"] = {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 10,
["partition"] = 1,
["captureDigest"] = "85e5222b10e9964da979f28390eb63dae148f64c7a055dc47fab6447186e7082",
["stages"] = {
[1] = {
["duration"] = 106.853,
["sourcePhaseID"] = 1,
["sampleCount"] = 10,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 17257,
["spellId"] = 30576,
["name"] = "Quake",
["occurrence"] = 1,
["time"] = 65.6455,
["minTime"] = 54.073,
["maxTime"] = 76.149,
["medianTime"] = 65.6455,
["sampleCount"] = 10
},
{
["npcId"] = 17257,
["spellId"] = 30619,
["name"] = "Cleave",
["occurrence"] = 1,
["time"] = 75.936,
["minTime"] = 57.381,
["maxTime"] = 84.976,
["medianTime"] = 75.936,
["sampleCount"] = 3
},
{
["npcId"] = 17257,
["spellId"] = 30616,
["name"] = "Blast Nova",
["occurrence"] = 1,
["time"] = 88.277,
["minTime"] = 88.277,
["maxTime"] = 88.277,
["medianTime"] = 88.277,
["sampleCount"] = 1
}
}
}
},
["collectionFingerprint"] = "d74aafe1856f9398da37c3e672b4ccee884c2c669343f294d4aab2813d73d350",
["hotfix"] = {

}
}
