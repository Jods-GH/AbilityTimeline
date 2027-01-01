-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1118] = private.BossTimings[1118] or {}
private.BossTimings[1118]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 5,
["captureDigest"] = "afba4e8e2c599aef54be17a295f375cd8406a83b148dffa79f81b9be0feebf2c",
["stages"] = {
[1] = {
["duration"] = 147.994,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 15931,
["spellId"] = 28280,
["name"] = "Bombard Slime",
["occurrence"] = 1,
["time"] = 77.1255,
["minTime"] = 20.633,
["maxTime"] = 128.535,
["sampleCount"] = 12
},
{
["npcId"] = 15931,
["spellId"] = 28280,
["name"] = "Bombard Slime",
["occurrence"] = 2,
["time"] = 78.3165,
["minTime"] = 21.881,
["maxTime"] = 129.753,
["sampleCount"] = 12
},
{
["npcId"] = 15931,
["spellId"] = 28280,
["name"] = "Bombard Slime",
["occurrence"] = 3,
["time"] = 79.5915,
["minTime"] = 23.064,
["maxTime"] = 130.975,
["sampleCount"] = 12
},
{
["npcId"] = 16028,
["spellId"] = 28131,
["name"] = "Frenzy",
["occurrence"] = 1,
["time"] = 137.419,
["minTime"] = 126.651,
["maxTime"] = 140.312,
["sampleCount"] = 25
}
}
}
},
["collectionFingerprint"] = "087a2f4f4749a1760f223837536fe0a665361d62dac70790aa4c976df3ddb925",
["hotfix"] = {

}
} end
