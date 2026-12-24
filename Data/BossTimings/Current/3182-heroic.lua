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
["sampleCount"] = 25,
["partition"] = 3,
["captureDigest"] = "84b53447d770e65bff6a2ac04f03bc920d39460af04b9c065ab55e90f3b8e0b0",
["stages"] = {
[1] = {
["duration"] = 52.394,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 240387,
["spellId"] = 1242515,
["name"] = "Voidlight Convergence",
["occurrence"] = 1,
["time"] = 1.087,
["minTime"] = 0.813,
["maxTime"] = 1.588,
["medianTime"] = 1.087,
["sampleCount"] = 25
},
{
["npcId"] = 240387,
["spellId"] = 1261217,
["name"] = "Light Edict",
["occurrence"] = 1,
["time"] = 24.113,
["minTime"] = 23.835,
["maxTime"] = 42.337,
["medianTime"] = 24.113,
["sampleCount"] = 16
},
{
["npcId"] = 240387,
["spellId"] = 1261218,
["name"] = "Void Edict",
["occurrence"] = 1,
["time"] = 24.423,
["minTime"] = 23.798,
["maxTime"] = 42.571,
["medianTime"] = 24.423,
["sampleCount"] = 18
},
{
["npcId"] = 240387,
["spellId"] = 1246709,
["name"] = "Death Drop",
["occurrence"] = 1,
["time"] = 51.814,
["minTime"] = 25.361,
["maxTime"] = 58.567,
["medianTime"] = 51.814,
["sampleCount"] = 25
}
}
},
[2] = {
["duration"] = 37.07,
["sourcePhaseID"] = 2,
["sampleCount"] = 25,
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
["sampleCount"] = 25
}
}
}
},
["collectionFingerprint"] = "27fd066251f98adfb4bd895e077221d3de5391d518abccc22192f8d0c414b855",
["hotfix"] = {

}
}
