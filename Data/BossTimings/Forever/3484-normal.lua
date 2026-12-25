-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[3484] = private.BossTimings[3484] or {}
private.BossTimings[3484]["normal"] = {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 1,
["captureDigest"] = "bf220fad6692ceddc5f86b2cc29850bba636158d192d3711878120c5df6dbc92",
["stages"] = {
[1] = {
["duration"] = 105.982,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 259907,
["spellId"] = 1305867,
["name"] = "Geode Pulse",
["occurrence"] = 1,
["time"] = 7.849,
["minTime"] = 7.614,
["maxTime"] = 8.054,
["medianTime"] = 7.849,
["sampleCount"] = 25
},
{
["npcId"] = 259907,
["spellId"] = 1305867,
["name"] = "Geode Pulse",
["occurrence"] = 2,
["time"] = 19.996,
["minTime"] = 19.751,
["maxTime"] = 21.004,
["medianTime"] = 19.996,
["sampleCount"] = 25
},
{
["npcId"] = 259907,
["spellId"] = 1304518,
["name"] = "Amethyst Attunement",
["occurrence"] = 1,
["time"] = 33.243,
["minTime"] = 33.045,
["maxTime"] = 35.4,
["medianTime"] = 33.243,
["sampleCount"] = 25
},
{
["npcId"] = 259907,
["spellId"] = 1322304,
["name"] = "Crystal Breaker",
["occurrence"] = 1,
["time"] = 40.977,
["minTime"] = 40.762,
["maxTime"] = 43.12,
["medianTime"] = 40.977,
["sampleCount"] = 25
},
{
["npcId"] = 259907,
["spellId"] = 1322304,
["name"] = "Crystal Breaker",
["occurrence"] = 2,
["time"] = 50.724,
["minTime"] = 50.467,
["maxTime"] = 52.845,
["medianTime"] = 50.724,
["sampleCount"] = 25
},
{
["npcId"] = 259907,
["spellId"] = 1322304,
["name"] = "Crystal Breaker",
["occurrence"] = 3,
["time"] = 60.4295,
["minTime"] = 60.168,
["maxTime"] = 101.587,
["medianTime"] = 60.4295,
["sampleCount"] = 24
},
{
["npcId"] = 259907,
["spellId"] = 1305127,
["name"] = "Amethyst Expulsion",
["occurrence"] = 1,
["time"] = 63.6,
["minTime"] = 63.344,
["maxTime"] = 63.897,
["medianTime"] = 63.6,
["sampleCount"] = 25
},
{
["npcId"] = 259907,
["spellId"] = 1305867,
["name"] = "Geode Pulse",
["occurrence"] = 3,
["time"] = 72.221,
["minTime"] = 31.891,
["maxTime"] = 72.542,
["medianTime"] = 72.221,
["sampleCount"] = 25
},
{
["npcId"] = 259907,
["spellId"] = 1305867,
["name"] = "Geode Pulse",
["occurrence"] = 5,
["time"] = 84.099,
["minTime"] = 84.099,
["maxTime"] = 84.099,
["medianTime"] = 84.099,
["sampleCount"] = 1
},
{
["npcId"] = 259907,
["spellId"] = 1305867,
["name"] = "Geode Pulse",
["occurrence"] = 4,
["time"] = 84.381,
["minTime"] = 71.943,
["maxTime"] = 84.624,
["medianTime"] = 84.381,
["sampleCount"] = 25
},
{
["npcId"] = 259907,
["spellId"] = 1304518,
["name"] = "Amethyst Attunement",
["occurrence"] = 2,
["time"] = 93.9985,
["minTime"] = 93.716,
["maxTime"] = 96.132,
["medianTime"] = 93.9985,
["sampleCount"] = 22
},
{
["npcId"] = 259907,
["spellId"] = 1322304,
["name"] = "Crystal Breaker",
["occurrence"] = 4,
["time"] = 101.583,
["minTime"] = 101.526,
["maxTime"] = 101.915,
["medianTime"] = 101.583,
["sampleCount"] = 11
}
}
}
},
["collectionFingerprint"] = "e492384781ccf9b5bf06a21d9d33cf6f67855a4922b2ca8a967da76bb6fd013b",
["hotfix"] = {
["date"] = 1797465600,
["digest"] = "1cd5aeed754c768c80f616c3d7d390272b468582eaff4d1155b33e50c1e3fa3c",
["notes"] = {
"developers' notes: with this fix, affected players should now have credit for the previous completion of the raid, but will only receive the expected legacy point with their next successful completion of barrow deeps.",
"fixed a bug that prevented conquerer of the deeps credit from being granted to players upon killing del'lynar songwood and sonya darkhallow.",
"players who die inside the barrow deeps raid instance may now speak with a ghostly fallen warden near the winterspring entrance while in ghost form to teleport their spirit to the mount hyjal entrance."
},
["source"] = "https://worldofwarcraft.blizzard.com/en-us/news/24315281/wow-forever-hotfixes-december-18-2026"
}
}
