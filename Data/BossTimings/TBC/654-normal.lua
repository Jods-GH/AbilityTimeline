-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[654] = private.BossTimings[654] or {}
private.BossTimings[654]["normal"] = {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 10,
["partition"] = 1,
["captureDigest"] = "618a1d4a29e6ebb3ecbc6a7652289c27e4ab803abd579cbabffbf6813e677f37",
["stages"] = {
[1] = {
["duration"] = 18.113,
["sourcePhaseID"] = 1,
["sampleCount"] = 10,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 16457,
["spellId"] = 29522,
["name"] = "Holy Fire",
["occurrence"] = 1,
["time"] = 9.089,
["minTime"] = 5.848,
["maxTime"] = 13.615,
["medianTime"] = 9.089,
["sampleCount"] = 10
},
{
["npcId"] = 16457,
["spellId"] = 29522,
["name"] = "Holy Fire",
["occurrence"] = 2,
["time"] = 17.0455,
["minTime"] = 14.298,
["maxTime"] = 17.187,
["medianTime"] = 17.0455,
["sampleCount"] = 4
}
}
}
},
["collectionFingerprint"] = "f359547a3e7539f97a00a058c1be2d06bc2e9e0720b87ff5bdc22b82cb9289fd",
["hotfix"] = {

}
}
