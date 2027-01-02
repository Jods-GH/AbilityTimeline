-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[753] = private.BossTimings[753] or {}
private.BossTimings[753]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "occurrence",
["sampleCount"] = 25,
["partition"] = 9,
["captureDigest"] = "a6224ffe1ba3425d0978e7edec361721fd64852eb24e9c08bcff796cc10dbfc1",
["stages"] = {
[1] = {
["duration"] = 20.765,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 32906,
["spellId"] = 62892,
["name"] = "Touch of Eonar",
["occurrence"] = 1,
["time"] = 0.0025,
["minTime"] = 0.001,
["maxTime"] = 0.057,
["sampleCount"] = 24
},
{
["npcId"] = 32906,
["spellId"] = 62519,
["name"] = "Attuned to Nature",
["occurrence"] = 1,
["time"] = 0.003,
["minTime"] = 0.001,
["maxTime"] = 0.058,
["sampleCount"] = 24
},
{
["npcId"] = 32906,
["spellId"] = 62678,
["name"] = "Summon Allies of Nature",
["occurrence"] = 1,
["time"] = 11.392,
["minTime"] = 10.057,
["maxTime"] = 11.607,
["sampleCount"] = 20
}
}
}
},
["collectionFingerprint"] = "e196bb3c2e792989611a25669bd6ab06191759940e9169a803ba1f4750452213",
["hotfix"] = {

}
} end
