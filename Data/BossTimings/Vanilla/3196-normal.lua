-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[3196] = private.BossTimings[3196] or {}
private.BossTimings[3196]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 100,
["partition"] = 1,
["captureDigest"] = "64df559a4ec6a2e123a44f075e962575aea5fccfa787e4579592108c9e872c04",
["stages"] = {
[1] = {
["duration"] = 109.767,
["sourcePhaseID"] = 1,
["sampleCount"] = 100,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 241906,
["spellId"] = 20477,
["name"] = "Summon Player",
["occurrence"] = 1,
["time"] = 6.067,
["minTime"] = 4.162,
["maxTime"] = 74.446,
["sampleCount"] = 6
},
{
["npcId"] = 241906,
["spellId"] = 1230105,
["name"] = "Wild Aperture",
["occurrence"] = 1,
["time"] = 8.382,
["minTime"] = 3.942,
["maxTime"] = 27.395,
["sampleCount"] = 100
},
{
["npcId"] = 240794,
["spellId"] = 1230099,
["name"] = "Rending Slash",
["occurrence"] = 1,
["time"] = 8.858,
["minTime"] = 4.321,
["maxTime"] = 31.519,
["sampleCount"] = 100
},
{
["npcId"] = 240794,
["spellId"] = 20477,
["name"] = "Summon Player",
["occurrence"] = 1,
["time"] = 8.884,
["minTime"] = 2.976,
["maxTime"] = 63.089,
["sampleCount"] = 7
},
{
["npcId"] = 241906,
["spellId"] = 20477,
["name"] = "Summon Player",
["occurrence"] = 3,
["time"] = 9.028,
["minTime"] = 9.028,
["maxTime"] = 9.028,
["sampleCount"] = 1
},
{
["npcId"] = 240794,
["spellId"] = 1230255,
["name"] = "Entangling Shot",
["occurrence"] = 1,
["time"] = 14.4535,
["minTime"] = 11.553,
["maxTime"] = 32.162,
["sampleCount"] = 100
},
{
["npcId"] = 240794,
["spellId"] = 1230242,
["name"] = "Enkindle",
["occurrence"] = 1,
["time"] = 16.1625,
["minTime"] = 14.59,
["maxTime"] = 18.221,
["sampleCount"] = 100
},
{
["npcId"] = 241906,
["spellId"] = 1230200,
["name"] = "Enervate",
["occurrence"] = 1,
["time"] = 16.166,
["minTime"] = 14.591,
["maxTime"] = 18.222,
["sampleCount"] = 100
},
{
["npcId"] = 240794,
["spellId"] = 1230099,
["name"] = "Rending Slash",
["occurrence"] = 2,
["time"] = 25.042,
["minTime"] = 19.282,
["maxTime"] = 52.169,
["sampleCount"] = 99
},
{
["npcId"] = 241906,
["spellId"] = 1228295,
["name"] = "Stomp",
["occurrence"] = 1,
["time"] = 25.2665,
["minTime"] = 20.755,
["maxTime"] = 67.364,
["sampleCount"] = 100
},
{
["npcId"] = 241906,
["spellId"] = 1230105,
["name"] = "Wild Aperture",
["occurrence"] = 2,
["time"] = 29.027,
["minTime"] = 22.11,
["maxTime"] = 58.409,
["sampleCount"] = 100
},
{
["npcId"] = 240794,
["spellId"] = 1230242,
["name"] = "Enkindle",
["occurrence"] = 2,
["time"] = 32.3455,
["minTime"] = 30.756,
["maxTime"] = 34.81,
["sampleCount"] = 100
},
{
["npcId"] = 241906,
["spellId"] = 1230200,
["name"] = "Enervate",
["occurrence"] = 2,
["time"] = 32.347,
["minTime"] = 30.757,
["maxTime"] = 34.812,
["sampleCount"] = 100
},
{
["npcId"] = 240794,
["spellId"] = 1230255,
["name"] = "Entangling Shot",
["occurrence"] = 2,
["time"] = 35.4545,
["minTime"] = 29.361,
["maxTime"] = 61.331,
["sampleCount"] = 100
},
{
["npcId"] = 241906,
["spellId"] = 20477,
["name"] = "Summon Player",
["occurrence"] = 2,
["time"] = 41.326,
["minTime"] = 5.784,
["maxTime"] = 76.868,
["sampleCount"] = 2
},
{
["npcId"] = 240794,
["spellId"] = 1230099,
["name"] = "Rending Slash",
["occurrence"] = 3,
["time"] = 42.8175,
["minTime"] = 33.148,
["maxTime"] = 67.136,
["sampleCount"] = 98
},
{
["npcId"] = 240794,
["spellId"] = 1230242,
["name"] = "Enkindle",
["occurrence"] = 3,
["time"] = 48.5275,
["minTime"] = 46.878,
["maxTime"] = 61.165,
["sampleCount"] = 98
},
{
["npcId"] = 241906,
["spellId"] = 1230200,
["name"] = "Enervate",
["occurrence"] = 3,
["time"] = 48.542,
["minTime"] = 46.877,
["maxTime"] = 61.166,
["sampleCount"] = 98
},
{
["npcId"] = 241906,
["spellId"] = 1230105,
["name"] = "Wild Aperture",
["occurrence"] = 3,
["time"] = 50.68,
["minTime"] = 40.335,
["maxTime"] = 79.15,
["sampleCount"] = 94
},
{
["npcId"] = 241906,
["spellId"] = 1228295,
["name"] = "Stomp",
["occurrence"] = 2,
["time"] = 51.558,
["minTime"] = 42.679,
["maxTime"] = 88.784,
["sampleCount"] = 94
},
{
["npcId"] = 240794,
["spellId"] = 1230255,
["name"] = "Entangling Shot",
["occurrence"] = 3,
["time"] = 58.169,
["minTime"] = 46.8,
["maxTime"] = 79.148,
["sampleCount"] = 97
},
{
["npcId"] = 240794,
["spellId"] = 1230099,
["name"] = "Rending Slash",
["occurrence"] = 4,
["time"] = 61.5765,
["minTime"] = 47.688,
["maxTime"] = 91.409,
["sampleCount"] = 90
},
{
["npcId"] = 240794,
["spellId"] = 1230242,
["name"] = "Enkindle",
["occurrence"] = 4,
["time"] = 64.724,
["minTime"] = 63.078,
["maxTime"] = 67.152,
["sampleCount"] = 91
},
{
["npcId"] = 241906,
["spellId"] = 1230200,
["name"] = "Enervate",
["occurrence"] = 4,
["time"] = 64.725,
["minTime"] = 63.078,
["maxTime"] = 67.152,
["sampleCount"] = 91
},
{
["npcId"] = 241906,
["spellId"] = 1230105,
["name"] = "Wild Aperture",
["occurrence"] = 4,
["time"] = 70.4875,
["minTime"] = 61.419,
["maxTime"] = 98.562,
["sampleCount"] = 78
},
{
["npcId"] = 240794,
["spellId"] = 1230255,
["name"] = "Entangling Shot",
["occurrence"] = 4,
["time"] = 77.461,
["minTime"] = 64.586,
["maxTime"] = 95.4,
["sampleCount"] = 67
},
{
["npcId"] = 241906,
["spellId"] = 1228295,
["name"] = "Stomp",
["occurrence"] = 3,
["time"] = 78.0285,
["minTime"] = 64.15,
["maxTime"] = 98.065,
["sampleCount"] = 60
},
{
["npcId"] = 240794,
["spellId"] = 1230099,
["name"] = "Rending Slash",
["occurrence"] = 5,
["time"] = 78.395,
["minTime"] = 62.268,
["maxTime"] = 98.777,
["sampleCount"] = 71
},
{
["npcId"] = 240794,
["spellId"] = 1230242,
["name"] = "Enkindle",
["occurrence"] = 5,
["time"] = 80.898,
["minTime"] = 79.276,
["maxTime"] = 82.556,
["sampleCount"] = 71
},
{
["npcId"] = 241906,
["spellId"] = 1230200,
["name"] = "Enervate",
["occurrence"] = 5,
["time"] = 80.905,
["minTime"] = 79.276,
["maxTime"] = 82.514,
["sampleCount"] = 71
},
{
["npcId"] = 241906,
["spellId"] = 1230105,
["name"] = "Wild Aperture",
["occurrence"] = 5,
["time"] = 90.156,
["minTime"] = 80.768,
["maxTime"] = 106.74,
["sampleCount"] = 39
},
{
["npcId"] = 240794,
["spellId"] = 1230099,
["name"] = "Rending Slash",
["occurrence"] = 6,
["time"] = 91.993,
["minTime"] = 77.819,
["maxTime"] = 109.239,
["sampleCount"] = 34
},
{
["npcId"] = 240794,
["spellId"] = 1230255,
["name"] = "Entangling Shot",
["occurrence"] = 5,
["time"] = 94.5435,
["minTime"] = 83.998,
["maxTime"] = 108.346,
["sampleCount"] = 28
},
{
["npcId"] = 241906,
["spellId"] = 1230200,
["name"] = "Enervate",
["occurrence"] = 6,
["time"] = 97.06,
["minTime"] = 95.498,
["maxTime"] = 97.529,
["sampleCount"] = 42
},
{
["npcId"] = 240794,
["spellId"] = 1230242,
["name"] = "Enkindle",
["occurrence"] = 6,
["time"] = 97.0745,
["minTime"] = 95.498,
["maxTime"] = 98.212,
["sampleCount"] = 42
},
{
["npcId"] = 240794,
["spellId"] = 1230099,
["name"] = "Rending Slash",
["occurrence"] = 7,
["time"] = 97.786,
["minTime"] = 94.626,
["maxTime"] = 103.628,
["sampleCount"] = 7
},
{
["npcId"] = 241906,
["spellId"] = 1228295,
["name"] = "Stomp",
["occurrence"] = 4,
["time"] = 99.656,
["minTime"] = 86.781,
["maxTime"] = 107.859,
["sampleCount"] = 15
},
{
["npcId"] = 241906,
["spellId"] = 1230105,
["name"] = "Wild Aperture",
["occurrence"] = 6,
["time"] = 101.85,
["minTime"] = 100.277,
["maxTime"] = 103.876,
["sampleCount"] = 3
}
}
}
},
["collectionFingerprint"] = "d0061ebfe152407cd96a669e007eaea727e17d1a53aff9b9a1a2a53cd64742db",
["hotfix"] = {

}
} end
