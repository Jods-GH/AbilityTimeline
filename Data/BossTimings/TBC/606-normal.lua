-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[606] = private.BossTimings[606] or {}
private.BossTimings[606]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "occurrence",
["sampleCount"] = 100,
["partition"] = 3,
["captureDigest"] = "3f36ae38e0742bcb1091d9b4651c8e0f442969261db690f59d91df85c21103a5",
["stages"] = {
[1] = {
["duration"] = 51.365,
["sourcePhaseID"] = 1,
["sampleCount"] = 100,
["completedSampleCount"] = 100,
["casts"] = {
{
["npcId"] = 23418,
["spellId"] = 41292,
["name"] = "Aura of Suffering",
["occurrence"] = 1,
["time"] = 3.242,
["minTime"] = 2.794,
["maxTime"] = 3.916,
["sampleCount"] = 99
},
{
["npcId"] = 23418,
["spellId"] = 41303,
["name"] = "Soul Drain",
["occurrence"] = 1,
["time"] = 21.992,
["minTime"] = 20.834,
["maxTime"] = 22.766,
["sampleCount"] = 99
},
{
["npcId"] = 22950,
["spellId"] = 41478,
["name"] = "Dampen Magic",
["occurrence"] = 1,
["time"] = 24.536,
["minTime"] = 3.911,
["maxTime"] = 53.169,
["sampleCount"] = 11
},
{
["npcId"] = 23418,
["spellId"] = 41303,
["name"] = "Soul Drain",
["occurrence"] = 2,
["time"] = 43.053,
["minTime"] = 42.798,
["maxTime"] = 44.5,
["sampleCount"] = 25
},
{
["npcId"] = 23418,
["spellId"] = 41305,
["name"] = "Frenzy",
["occurrence"] = 1,
["time"] = 48.135,
["minTime"] = 0.378,
["maxTime"] = 48.301,
["sampleCount"] = 3
}
}
},
[2] = {
["duration"] = 30.9605,
["sourcePhaseID"] = 2,
["sampleCount"] = 100,
["completedSampleCount"] = 100,
["casts"] = {
{
["npcId"] = 22950,
["spellId"] = 41478,
["name"] = "Dampen Magic",
["occurrence"] = 1,
["time"] = 20.092,
["minTime"] = 2.02,
["maxTime"] = 30.441,
["sampleCount"] = 13
}
}
},
[3] = {
["duration"] = 97.142,
["sourcePhaseID"] = 3,
["sampleCount"] = 100,
["completedSampleCount"] = 100,
["casts"] = {
{
["npcId"] = 23419,
["spellId"] = 41350,
["name"] = "Aura of Desire",
["occurrence"] = 1,
["time"] = 3.118,
["minTime"] = 1.457,
["maxTime"] = 3.661,
["sampleCount"] = 100
},
{
["npcId"] = 23419,
["spellId"] = 41431,
["name"] = "Rune Shield",
["occurrence"] = 1,
["time"] = 16.045,
["minTime"] = 14.394,
["maxTime"] = 16.631,
["sampleCount"] = 100
},
{
["npcId"] = 23419,
["spellId"] = 41431,
["name"] = "Rune Shield",
["occurrence"] = 2,
["time"] = 32.2405,
["minTime"] = 30.575,
["maxTime"] = 32.822,
["sampleCount"] = 100
},
{
["npcId"] = 23419,
["spellId"] = 41410,
["name"] = "Deaden",
["occurrence"] = 1,
["time"] = 33.4175,
["minTime"] = 31.299,
["maxTime"] = 65.618,
["sampleCount"] = 26
},
{
["npcId"] = 22950,
["spellId"] = 41478,
["name"] = "Dampen Magic",
["occurrence"] = 1,
["time"] = 38.254,
["minTime"] = 0.298,
["maxTime"] = 92.797,
["sampleCount"] = 31
},
{
["npcId"] = 23419,
["spellId"] = 41431,
["name"] = "Rune Shield",
["occurrence"] = 3,
["time"] = 48.433,
["minTime"] = 46.67,
["maxTime"] = 49.004,
["sampleCount"] = 100
},
{
["npcId"] = 23419,
["spellId"] = 41426,
["name"] = "Spirit Shock",
["occurrence"] = 1,
["time"] = 51.406,
["minTime"] = 12.093,
["maxTime"] = 77.368,
["sampleCount"] = 35
},
{
["npcId"] = 23419,
["spellId"] = 41426,
["name"] = "Spirit Shock",
["occurrence"] = 3,
["time"] = 51.579,
["minTime"] = 47.444,
["maxTime"] = 63.309,
["sampleCount"] = 3
},
{
["npcId"] = 23419,
["spellId"] = 41426,
["name"] = "Spirit Shock",
["occurrence"] = 2,
["time"] = 57.646,
["minTime"] = 35.77,
["maxTime"] = 79.617,
["sampleCount"] = 10
},
{
["npcId"] = 23419,
["spellId"] = 41426,
["name"] = "Spirit Shock",
["occurrence"] = 4,
["time"] = 61.097,
["minTime"] = 54.822,
["maxTime"] = 67.372,
["sampleCount"] = 2
},
{
["npcId"] = 23419,
["spellId"] = 41431,
["name"] = "Rune Shield",
["occurrence"] = 4,
["time"] = 64.594,
["minTime"] = 62.952,
["maxTime"] = 66.612,
["sampleCount"] = 100
},
{
["npcId"] = 23419,
["spellId"] = 41410,
["name"] = "Deaden",
["occurrence"] = 2,
["time"] = 65.063,
["minTime"] = 64.09,
["maxTime"] = 65.927,
["sampleCount"] = 7
},
{
["npcId"] = 23419,
["spellId"] = 41431,
["name"] = "Rune Shield",
["occurrence"] = 5,
["time"] = 80.812,
["minTime"] = 79.145,
["maxTime"] = 81.337,
["sampleCount"] = 23
},
{
["npcId"] = 23419,
["spellId"] = 41431,
["name"] = "Rune Shield",
["occurrence"] = 6,
["time"] = 97.142,
["minTime"] = 97.142,
["maxTime"] = 97.142,
["sampleCount"] = 1
}
}
},
[4] = {
["duration"] = 31.0285,
["sourcePhaseID"] = 4,
["sampleCount"] = 100,
["completedSampleCount"] = 100,
["casts"] = {
{
["npcId"] = 22950,
["spellId"] = 41478,
["name"] = "Dampen Magic",
["occurrence"] = 1,
["time"] = 25.523,
["minTime"] = 1.972,
["maxTime"] = 31.44,
["sampleCount"] = 7
}
}
},
[5] = {
["duration"] = 48.887,
["sourcePhaseID"] = 5,
["sampleCount"] = 100,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 23420,
["spellId"] = 41337,
["name"] = "Aura of Anger",
["occurrence"] = 1,
["time"] = 3.148,
["minTime"] = 1.963,
["maxTime"] = 3.645,
["sampleCount"] = 100
},
{
["npcId"] = 23420,
["spellId"] = 41545,
["name"] = "Soul Scream",
["occurrence"] = 1,
["time"] = 11.113,
["minTime"] = 9.251,
["maxTime"] = 11.75,
["sampleCount"] = 100
},
{
["npcId"] = 22950,
["spellId"] = 41478,
["name"] = "Dampen Magic",
["occurrence"] = 1,
["time"] = 14.995,
["minTime"] = 2.437,
["maxTime"] = 40.481,
["sampleCount"] = 13
},
{
["npcId"] = 23420,
["spellId"] = 41376,
["name"] = "Spite",
["occurrence"] = 1,
["time"] = 20.9775,
["minTime"] = 19.78,
["maxTime"] = 23.014,
["sampleCount"] = 100
},
{
["npcId"] = 23420,
["spellId"] = 41545,
["name"] = "Soul Scream",
["occurrence"] = 2,
["time"] = 22.496,
["minTime"] = 20.186,
["maxTime"] = 23.074,
["sampleCount"] = 100
},
{
["npcId"] = 23420,
["spellId"] = 41545,
["name"] = "Soul Scream",
["occurrence"] = 3,
["time"] = 33.7975,
["minTime"] = 30.898,
["maxTime"] = 34.419,
["sampleCount"] = 100
},
{
["npcId"] = 23420,
["spellId"] = 41376,
["name"] = "Spite",
["occurrence"] = 2,
["time"] = 41.885,
["minTime"] = 40.834,
["maxTime"] = 45.41,
["sampleCount"] = 26
},
{
["npcId"] = 23420,
["spellId"] = 41545,
["name"] = "Soul Scream",
["occurrence"] = 4,
["time"] = 43.536,
["minTime"] = 43.302,
["maxTime"] = 43.919,
["sampleCount"] = 5
}
}
}
},
["collectionFingerprint"] = "a29d883040f97abe4e09d3e7a1c1d11458542704dae7d462e0a114a6b3f6fdda",
["hotfix"] = {

}
} end
