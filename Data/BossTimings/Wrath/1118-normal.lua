-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1118] = private.BossTimings[1118] or {}
private.BossTimings[1118]["normal"] = {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 10,
["partition"] = 5,
["captureDigest"] = "bcc472c889db50e71a08903a1e228e0ed78d249b68a905f63cd4fb6020c98d84",
["stages"] = {
[1] = {
["duration"] = 143.769,
["sourcePhaseID"] = 1,
["sampleCount"] = 10,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 15931,
["spellId"] = 28280,
["name"] = "Bombard Slime",
["occurrence"] = 1,
["time"] = 100.534,
["minTime"] = 30.394,
["maxTime"] = 128.535,
["medianTime"] = 100.534,
["sampleCount"] = 5
},
{
["npcId"] = 15931,
["spellId"] = 28280,
["name"] = "Bombard Slime",
["occurrence"] = 2,
["time"] = 101.719,
["minTime"] = 31.627,
["maxTime"] = 129.753,
["medianTime"] = 101.719,
["sampleCount"] = 5
},
{
["npcId"] = 15931,
["spellId"] = 28280,
["name"] = "Bombard Slime",
["occurrence"] = 3,
["time"] = 102.95,
["minTime"] = 32.824,
["maxTime"] = 130.975,
["medianTime"] = 102.95,
["sampleCount"] = 5
},
{
["npcId"] = 16028,
["spellId"] = 28131,
["name"] = "Frenzy",
["occurrence"] = 1,
["time"] = 134.6385,
["minTime"] = 126.651,
["maxTime"] = 137.17,
["medianTime"] = 134.6385,
["sampleCount"] = 10
}
}
}
},
["collectionFingerprint"] = "087a2f4f4749a1760f223837536fe0a665361d62dac70790aa4c976df3ddb925",
["hotfix"] = {

}
}
