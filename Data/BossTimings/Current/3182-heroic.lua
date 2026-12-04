-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[3182] = private.BossTimings[3182] or {}
private.BossTimings[3182]["heroic"] = {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "occurrence",
["sampleCount"] = 10,
["partition"] = 3,
["captureDigest"] = "8eabf592b13cd1c4961b127055dd3b7e6fcbb2afd883e0f8e1bbe39b69364138",
["stages"] = {
[1] = {
["duration"] = 46.777,
["sourcePhaseID"] = 1,
["sampleCount"] = 10,
["completedSampleCount"] = 10,
["casts"] = {
{
["npcId"] = 240387,
["spellId"] = 1242515,
["name"] = "Voidlight Convergence",
["occurrence"] = 1,
["time"] = 1.1115,
["minTime"] = 0.953,
["maxTime"] = 1.588,
["medianTime"] = 1.1115,
["sampleCount"] = 10
},
{
["npcId"] = 240387,
["spellId"] = 1261217,
["name"] = "Light Edict",
["occurrence"] = 1,
["time"] = 24.076,
["minTime"] = 23.976,
["maxTime"] = 24.615,
["medianTime"] = 24.076,
["sampleCount"] = 5
},
{
["npcId"] = 240387,
["spellId"] = 1261218,
["name"] = "Void Edict",
["occurrence"] = 1,
["time"] = 24.351,
["minTime"] = 23.926,
["maxTime"] = 42.063,
["medianTime"] = 24.351,
["sampleCount"] = 5
},
{
["npcId"] = 240387,
["spellId"] = 1246709,
["name"] = "Death Drop",
["occurrence"] = 1,
["time"] = 46.1745,
["minTime"] = 25.361,
["maxTime"] = 52.422,
["medianTime"] = 46.1745,
["sampleCount"] = 10
}
}
},
[2] = {
["duration"] = 37.07,
["sourcePhaseID"] = 2,
["sampleCount"] = 10,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 240387,
["spellId"] = 1241333,
["name"] = "Death Drop",
["occurrence"] = 1,
["time"] = 0,
["minTime"] = 0,
["maxTime"] = 0,
["medianTime"] = 0,
["sampleCount"] = 10
}
}
}
},
["collectionFingerprint"] = "27fd066251f98adfb4bd895e077221d3de5391d518abccc22192f8d0c414b855",
["hotfix"] = {

}
}
