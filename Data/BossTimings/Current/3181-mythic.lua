-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[3181] = private.BossTimings[3181] or {}
private.BossTimings[3181]["mythic"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "occurrence",
["sampleCount"] = 25,
["partition"] = 3,
["captureDigest"] = "1287eef3d9d31d78bdb81ef4801dbd8e96af998e33d33bbb5cf5e0db8b657fb7",
["stages"] = {
[1] = {
["duration"] = 119.948,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 240430,
["spellId"] = 1233865,
["name"] = "Null Corona",
["occurrence"] = 1,
["time"] = 3.185,
["minTime"] = 3.129,
["maxTime"] = 3.224,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1260026,
["name"] = "Grasp of Emptiness",
["occurrence"] = 1,
["time"] = 4.939,
["minTime"] = 4.879,
["maxTime"] = 4.965,
["sampleCount"] = 25
},
{
["npcId"] = 243805,
["spellId"] = 1233787,
["name"] = "Dark Hand",
["occurrence"] = 1,
["time"] = 6.799,
["minTime"] = 6.446,
["maxTime"] = 50.38,
["sampleCount"] = 25
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 1,
["time"] = 7.637,
["minTime"] = 6.542,
["maxTime"] = 36.688,
["sampleCount"] = 24
},
{
["npcId"] = 243810,
["spellId"] = 1243743,
["name"] = "Interrupting Tremor",
["occurrence"] = 1,
["time"] = 9.723,
["minTime"] = 9.442,
["maxTime"] = 10.148,
["sampleCount"] = 25
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 2,
["time"] = 11.279,
["minTime"] = 9.597,
["maxTime"] = 39.112,
["sampleCount"] = 24
},
{
["npcId"] = 243805,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 2,
["time"] = 11.825,
["minTime"] = 10.987,
["maxTime"] = 81.474,
["sampleCount"] = 4
},
{
["npcId"] = 240430,
["spellId"] = 1233819,
["name"] = "Void Expulsion",
["occurrence"] = 1,
["time"] = 13.027,
["minTime"] = 12.97,
["maxTime"] = 13.061,
["sampleCount"] = 25
},
{
["npcId"] = 243805,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 3,
["time"] = 14.521,
["minTime"] = 13.407,
["maxTime"] = 14.838,
["sampleCount"] = 3
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 3,
["time"] = 14.556,
["minTime"] = 11.389,
["maxTime"] = 33.977,
["sampleCount"] = 23
},
{
["npcId"] = 243805,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 4,
["time"] = 16.424,
["minTime"] = 15.858,
["maxTime"] = 18.173,
["sampleCount"] = 3
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 4,
["time"] = 17.232,
["minTime"] = 13.447,
["maxTime"] = 37.64,
["sampleCount"] = 23
},
{
["npcId"] = 243805,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 5,
["time"] = 19.679,
["minTime"] = 19.493,
["maxTime"] = 21.829,
["sampleCount"] = 3
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 5,
["time"] = 20.658,
["minTime"] = 16.909,
["maxTime"] = 40.07,
["sampleCount"] = 23
},
{
["npcId"] = 243805,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 6,
["time"] = 23.323,
["minTime"] = 21.953,
["maxTime"] = 25.498,
["sampleCount"] = 3
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 6,
["time"] = 24.162,
["minTime"] = 19.511,
["maxTime"] = 42.519,
["sampleCount"] = 23
},
{
["npcId"] = 243805,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 7,
["time"] = 25.752,
["minTime"] = 24.358,
["maxTime"] = 29.129,
["sampleCount"] = 3
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 7,
["time"] = 26.678,
["minTime"] = 23.028,
["maxTime"] = 44.928,
["sampleCount"] = 23
},
{
["npcId"] = 243805,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 8,
["time"] = 27.676,
["minTime"] = 27.36,
["maxTime"] = 27.992,
["sampleCount"] = 2
},
{
["npcId"] = 240430,
["spellId"] = 1260026,
["name"] = "Grasp of Emptiness",
["occurrence"] = 2,
["time"] = 28.269,
["minTime"] = 28.227,
["maxTime"] = 28.337,
["sampleCount"] = 25
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 8,
["time"] = 29.383,
["minTime"] = 25.587,
["maxTime"] = 47.342,
["sampleCount"] = 23
},
{
["npcId"] = 243810,
["spellId"] = 1243743,
["name"] = "Interrupting Tremor",
["occurrence"] = 2,
["time"] = 30.301,
["minTime"] = 30.091,
["maxTime"] = 30.886,
["sampleCount"] = 25
},
{
["npcId"] = 243805,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 9,
["time"] = 30.5275,
["minTime"] = 29.41,
["maxTime"] = 31.645,
["sampleCount"] = 2
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 9,
["time"] = 31.7705,
["minTime"] = 28.025,
["maxTime"] = 36.48,
["sampleCount"] = 22
},
{
["npcId"] = 243805,
["spellId"] = 1233787,
["name"] = "Dark Hand",
["occurrence"] = 2,
["time"] = 33.449,
["minTime"] = 33.158,
["maxTime"] = 77.078,
["sampleCount"] = 25
},
{
["npcId"] = 243805,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 10,
["time"] = 33.576,
["minTime"] = 31.839,
["maxTime"] = 35.313,
["sampleCount"] = 2
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 10,
["time"] = 34.213,
["minTime"] = 30.437,
["maxTime"] = 39.146,
["sampleCount"] = 22
},
{
["npcId"] = 243810,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 2,
["time"] = 36.632,
["minTime"] = 16.094,
["maxTime"] = 41.561,
["sampleCount"] = 4
},
{
["npcId"] = 243810,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 1,
["time"] = 36.687,
["minTime"] = 12.461,
["maxTime"] = 41.172,
["sampleCount"] = 6
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 11,
["time"] = 37.6875,
["minTime"] = 32.863,
["maxTime"] = 42.784,
["sampleCount"] = 22
},
{
["npcId"] = 243805,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 11,
["time"] = 38.963,
["minTime"] = 38.963,
["maxTime"] = 38.963,
["sampleCount"] = 1
},
{
["npcId"] = 243810,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 3,
["time"] = 39.004,
["minTime"] = 19.718,
["maxTime"] = 39.123,
["sampleCount"] = 3
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 12,
["time"] = 40.222,
["minTime"] = 35.31,
["maxTime"] = 45.205,
["sampleCount"] = 21
},
{
["npcId"] = 240430,
["spellId"] = 1233865,
["name"] = "Null Corona",
["occurrence"] = 2,
["time"] = 40.265,
["minTime"] = 40.225,
["maxTime"] = 40.302,
["sampleCount"] = 25
},
{
["npcId"] = 243810,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 4,
["time"] = 41.489,
["minTime"] = 41.431,
["maxTime"] = 41.547,
["sampleCount"] = 2
},
{
["npcId"] = 243805,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 12,
["time"] = 42.558,
["minTime"] = 42.558,
["maxTime"] = 42.558,
["sampleCount"] = 1
},
{
["npcId"] = 243810,
["spellId"] = 1233689,
["name"] = "Silver Residue",
["occurrence"] = 1,
["time"] = 43.518,
["minTime"] = 43.47,
["maxTime"] = 43.571,
["sampleCount"] = 25
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 13,
["time"] = 43.612,
["minTime"] = 38.957,
["maxTime"] = 48.831,
["sampleCount"] = 19
},
{
["npcId"] = 243805,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 13,
["time"] = 45.037,
["minTime"] = 45.037,
["maxTime"] = 45.037,
["sampleCount"] = 1
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 14,
["time"] = 46.037,
["minTime"] = 41.472,
["maxTime"] = 51.282,
["sampleCount"] = 17
},
{
["npcId"] = 243805,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 1,
["time"] = 47.289,
["minTime"] = 7.35,
["maxTime"] = 77.846,
["sampleCount"] = 9
},
{
["npcId"] = 243805,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 14,
["time"] = 47.45,
["minTime"] = 47.45,
["maxTime"] = 47.45,
["sampleCount"] = 1
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 15,
["time"] = 48.4695,
["minTime"] = 43.916,
["maxTime"] = 53.697,
["sampleCount"] = 12
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 16,
["time"] = 50.2905,
["minTime"] = 46.354,
["maxTime"] = 57.321,
["sampleCount"] = 8
},
{
["npcId"] = 240430,
["spellId"] = 1233819,
["name"] = "Void Expulsion",
["occurrence"] = 2,
["time"] = 53.016,
["minTime"] = 52.978,
["maxTime"] = 53.064,
["sampleCount"] = 25
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 17,
["time"] = 53.303,
["minTime"] = 49.981,
["maxTime"] = 54.815,
["sampleCount"] = 5
},
{
["npcId"] = 243811,
["spellId"] = 1243753,
["name"] = "Ravenous Abyss",
["occurrence"] = 1,
["time"] = 53.371,
["minTime"] = 8.997,
["maxTime"] = 63.569,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1260026,
["name"] = "Grasp of Emptiness",
["occurrence"] = 3,
["time"] = 54.932,
["minTime"] = 54.884,
["maxTime"] = 54.963,
["sampleCount"] = 25
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 18,
["time"] = 55.2625,
["minTime"] = 54.794,
["maxTime"] = 55.731,
["sampleCount"] = 2
},
{
["npcId"] = 243811,
["spellId"] = 1233778,
["name"] = "Echoing Darkness",
["occurrence"] = 19,
["time"] = 57.69,
["minTime"] = 57.237,
["maxTime"] = 58.143,
["sampleCount"] = 2
},
{
["npcId"] = 243805,
["spellId"] = 1233787,
["name"] = "Dark Hand",
["occurrence"] = 3,
["time"] = 60.165,
["minTime"] = 59.872,
["maxTime"] = 103.789,
["sampleCount"] = 23
},
{
["npcId"] = 243811,
["spellId"] = 1243753,
["name"] = "Ravenous Abyss",
["occurrence"] = 2,
["time"] = 73.613,
["minTime"] = 29.837,
["maxTime"] = 84.206,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1233865,
["name"] = "Null Corona",
["occurrence"] = 3,
["time"] = 80.268,
["minTime"] = 80.23,
["maxTime"] = 80.306,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1260026,
["name"] = "Grasp of Emptiness",
["occurrence"] = 4,
["time"] = 81.184,
["minTime"] = 81.14,
["maxTime"] = 81.232,
["sampleCount"] = 25
},
{
["npcId"] = 243805,
["spellId"] = 1233689,
["name"] = "Silver Residue",
["occurrence"] = 1,
["time"] = 81.852,
["minTime"] = 62.669,
["maxTime"] = 125.654,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1233819,
["name"] = "Void Expulsion",
["occurrence"] = 3,
["time"] = 85.525,
["minTime"] = 85.469,
["maxTime"] = 85.554,
["sampleCount"] = 25
},
{
["npcId"] = 243805,
["spellId"] = 1233787,
["name"] = "Dark Hand",
["occurrence"] = 4,
["time"] = 86.676,
["minTime"] = 86.676,
["maxTime"] = 86.676,
["sampleCount"] = 1
},
{
["npcId"] = 243811,
["spellId"] = 1243753,
["name"] = "Ravenous Abyss",
["occurrence"] = 5,
["time"] = 91.117,
["minTime"] = 91.117,
["maxTime"] = 91.117,
["sampleCount"] = 1
},
{
["npcId"] = 243811,
["spellId"] = 1243753,
["name"] = "Ravenous Abyss",
["occurrence"] = 3,
["time"] = 94.069,
["minTime"] = 50.449,
["maxTime"] = 104.847,
["sampleCount"] = 21
},
{
["npcId"] = 243811,
["spellId"] = 1233689,
["name"] = "Silver Residue",
["occurrence"] = 1,
["time"] = 99.357,
["minTime"] = 81.867,
["maxTime"] = 125.637,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1233865,
["name"] = "Null Corona",
["occurrence"] = 4,
["time"] = 102.799,
["minTime"] = 102.755,
["maxTime"] = 102.825,
["sampleCount"] = 13
},
{
["npcId"] = 240430,
["spellId"] = 1260026,
["name"] = "Grasp of Emptiness",
["occurrence"] = 5,
["time"] = 104.547,
["minTime"] = 104.488,
["maxTime"] = 104.584,
["sampleCount"] = 13
},
{
["npcId"] = 240430,
["spellId"] = 1233819,
["name"] = "Void Expulsion",
["occurrence"] = 4,
["time"] = 112.622,
["minTime"] = 112.576,
["maxTime"] = 112.661,
["sampleCount"] = 11
},
{
["npcId"] = 240430,
["spellId"] = 1234546,
["name"] = "Silversunder Catastrophe",
["occurrence"] = 1,
["time"] = 113.1705,
["minTime"] = 108.097,
["maxTime"] = 134.204,
["sampleCount"] = 24
},
{
["npcId"] = 243805,
["spellId"] = 1233787,
["name"] = "Dark Hand",
["occurrence"] = 5,
["time"] = 113.404,
["minTime"] = 113.404,
["maxTime"] = 113.404,
["sampleCount"] = 1
},
{
["npcId"] = 243811,
["spellId"] = 1243753,
["name"] = "Ravenous Abyss",
["occurrence"] = 4,
["time"] = 114.939,
["minTime"] = 71.068,
["maxTime"] = 120.737,
["sampleCount"] = 12
}
}
},
[2] = {
["duration"] = 24.796,
["sourcePhaseID"] = 2,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {

}
},
[3] = {
["duration"] = 160.258,
["sourcePhaseID"] = 3,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 240430,
["spellId"] = 1246461,
["name"] = "Rift Slash",
["occurrence"] = 1,
["time"] = 15.449,
["minTime"] = 13.4,
["maxTime"] = 16.299,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237837,
["name"] = "Call of the Void",
["occurrence"] = 1,
["time"] = 15.798,
["minTime"] = 15.404,
["maxTime"] = 16.289,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 1,
["time"] = 19.783,
["minTime"] = 19.388,
["maxTime"] = 20.269,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1260026,
["name"] = "Grasp of Emptiness",
["occurrence"] = 1,
["time"] = 21.541,
["minTime"] = 21.143,
["maxTime"] = 22.035,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 2,
["time"] = 21.783,
["minTime"] = 21.391,
["maxTime"] = 22.231,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1246461,
["name"] = "Rift Slash",
["occurrence"] = 2,
["time"] = 25.774,
["minTime"] = 25.38,
["maxTime"] = 26.243,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1233819,
["name"] = "Void Expulsion",
["occurrence"] = 1,
["time"] = 30.799,
["minTime"] = 30.379,
["maxTime"] = 31.269,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1246461,
["name"] = "Rift Slash",
["occurrence"] = 3,
["time"] = 37.778,
["minTime"] = 37.379,
["maxTime"] = 38.258,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 3,
["time"] = 44.78,
["minTime"] = 44.384,
["maxTime"] = 45.225,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1260026,
["name"] = "Grasp of Emptiness",
["occurrence"] = 2,
["time"] = 46.538,
["minTime"] = 46.146,
["maxTime"] = 47.008,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 4,
["time"] = 46.78,
["minTime"] = 46.379,
["maxTime"] = 47.243,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1246461,
["name"] = "Rift Slash",
["occurrence"] = 4,
["time"] = 49.786,
["minTime"] = 49.385,
["maxTime"] = 50.25,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1233819,
["name"] = "Void Expulsion",
["occurrence"] = 2,
["time"] = 55.781,
["minTime"] = 55.385,
["maxTime"] = 56.242,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1246461,
["name"] = "Rift Slash",
["occurrence"] = 5,
["time"] = 67.487,
["minTime"] = 65.419,
["maxTime"] = 68.299,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237837,
["name"] = "Call of the Void",
["occurrence"] = 2,
["time"] = 67.794,
["minTime"] = 67.408,
["maxTime"] = 68.248,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 5,
["time"] = 71.808,
["minTime"] = 71.408,
["maxTime"] = 72.243,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1260026,
["name"] = "Grasp of Emptiness",
["occurrence"] = 3,
["time"] = 73.549,
["minTime"] = 73.16,
["maxTime"] = 74.009,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 6,
["time"] = 73.803,
["minTime"] = 73.403,
["maxTime"] = 74.255,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1246461,
["name"] = "Rift Slash",
["occurrence"] = 6,
["time"] = 77.795,
["minTime"] = 77.421,
["maxTime"] = 78.261,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1233819,
["name"] = "Void Expulsion",
["occurrence"] = 3,
["time"] = 82.792,
["minTime"] = 82.422,
["maxTime"] = 83.259,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1246461,
["name"] = "Rift Slash",
["occurrence"] = 7,
["time"] = 89.803,
["minTime"] = 89.411,
["maxTime"] = 90.274,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 7,
["time"] = 96.795,
["minTime"] = 96.405,
["maxTime"] = 97.273,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1260026,
["name"] = "Grasp of Emptiness",
["occurrence"] = 4,
["time"] = 98.551,
["minTime"] = 98.174,
["maxTime"] = 99.026,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 8,
["time"] = 98.795,
["minTime"] = 98.42,
["maxTime"] = 99.276,
["sampleCount"] = 24
},
{
["npcId"] = 240430,
["spellId"] = 1246461,
["name"] = "Rift Slash",
["occurrence"] = 8,
["time"] = 101.8045,
["minTime"] = 101.402,
["maxTime"] = 102.263,
["sampleCount"] = 24
},
{
["npcId"] = 240430,
["spellId"] = 1233819,
["name"] = "Void Expulsion",
["occurrence"] = 4,
["time"] = 107.798,
["minTime"] = 107.414,
["maxTime"] = 108.279,
["sampleCount"] = 24
},
{
["npcId"] = 240430,
["spellId"] = 1246461,
["name"] = "Rift Slash",
["occurrence"] = 9,
["time"] = 119.4695,
["minTime"] = 117.464,
["maxTime"] = 120.251,
["sampleCount"] = 16
},
{
["npcId"] = 240430,
["spellId"] = 1237837,
["name"] = "Call of the Void",
["occurrence"] = 3,
["time"] = 119.814,
["minTime"] = 119.412,
["maxTime"] = 120.269,
["sampleCount"] = 16
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 9,
["time"] = 123.796,
["minTime"] = 123.421,
["maxTime"] = 124.251,
["sampleCount"] = 15
},
{
["npcId"] = 240430,
["spellId"] = 1260026,
["name"] = "Grasp of Emptiness",
["occurrence"] = 5,
["time"] = 125.528,
["minTime"] = 125.185,
["maxTime"] = 126.017,
["sampleCount"] = 15
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 10,
["time"] = 125.817,
["minTime"] = 125.434,
["maxTime"] = 126.256,
["sampleCount"] = 14
},
{
["npcId"] = 240430,
["spellId"] = 1246461,
["name"] = "Rift Slash",
["occurrence"] = 10,
["time"] = 129.811,
["minTime"] = 129.427,
["maxTime"] = 130.279,
["sampleCount"] = 14
},
{
["npcId"] = 240430,
["spellId"] = 1233819,
["name"] = "Void Expulsion",
["occurrence"] = 5,
["time"] = 134.8405,
["minTime"] = 134.457,
["maxTime"] = 135.286,
["sampleCount"] = 10
},
{
["npcId"] = 240430,
["spellId"] = 1246461,
["name"] = "Rift Slash",
["occurrence"] = 11,
["time"] = 142.061,
["minTime"] = 141.444,
["maxTime"] = 142.278,
["sampleCount"] = 4
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 11,
["time"] = 149.0595,
["minTime"] = 148.431,
["maxTime"] = 149.27,
["sampleCount"] = 4
},
{
["npcId"] = 240430,
["spellId"] = 1260026,
["name"] = "Grasp of Emptiness",
["occurrence"] = 6,
["time"] = 150.67,
["minTime"] = 150.183,
["maxTime"] = 151.051,
["sampleCount"] = 3
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 12,
["time"] = 151.078,
["minTime"] = 150.901,
["maxTime"] = 151.255,
["sampleCount"] = 2
},
{
["npcId"] = 240430,
["spellId"] = 1246461,
["name"] = "Rift Slash",
["occurrence"] = 12,
["time"] = 154.24,
["minTime"] = 154.24,
["maxTime"] = 154.24,
["sampleCount"] = 1
},
{
["npcId"] = 240430,
["spellId"] = 1233819,
["name"] = "Void Expulsion",
["occurrence"] = 6,
["time"] = 160.258,
["minTime"] = 160.258,
["maxTime"] = 160.258,
["sampleCount"] = 1
}
}
},
[4] = {
["duration"] = 15.17,
["sourcePhaseID"] = 4,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 240430,
["spellId"] = 1260766,
["name"] = "Cosmic Radiation",
["occurrence"] = 1,
["time"] = 0.001,
["minTime"] = 0,
["maxTime"] = 0.001,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1260448,
["name"] = "Dimensional Slash",
["occurrence"] = 1,
["time"] = 9.02,
["minTime"] = 8.042,
["maxTime"] = 10.546,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1260448,
["name"] = "Dimensional Slash",
["occurrence"] = 2,
["time"] = 13.133,
["minTime"] = 12.128,
["maxTime"] = 14.678,
["sampleCount"] = 25
}
}
},
[5] = {
["duration"] = 98.362,
["sourcePhaseID"] = 5,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 240430,
["spellId"] = 1239080,
["name"] = "Aspect of the End",
["occurrence"] = 1,
["time"] = 9.52,
["minTime"] = 9.468,
["maxTime"] = 9.566,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1260026,
["name"] = "Grasp of Emptiness",
["occurrence"] = 1,
["time"] = 10.778,
["minTime"] = 10.723,
["maxTime"] = 10.8,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1261339,
["name"] = "Cosmic Portal",
["occurrence"] = 1,
["time"] = 16.015,
["minTime"] = 15.959,
["maxTime"] = 16.061,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 1,
["time"] = 16.524,
["minTime"] = 16.489,
["maxTime"] = 16.555,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1260026,
["name"] = "Grasp of Emptiness",
["occurrence"] = 2,
["time"] = 19.771,
["minTime"] = 19.733,
["maxTime"] = 19.802,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1233865,
["name"] = "Null Corona",
["occurrence"] = 1,
["time"] = 31.529,
["minTime"] = 31.481,
["maxTime"] = 31.569,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 2,
["time"] = 33.024,
["minTime"] = 32.99,
["maxTime"] = 33.058,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1233819,
["name"] = "Void Expulsion",
["occurrence"] = 1,
["time"] = 40.0305,
["minTime"] = 39.988,
["maxTime"] = 40.05,
["sampleCount"] = 24
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 3,
["time"] = 45.0185,
["minTime"] = 44.97,
["maxTime"] = 45.094,
["sampleCount"] = 22
},
{
["npcId"] = 240430,
["spellId"] = 1239080,
["name"] = "Aspect of the End",
["occurrence"] = 2,
["time"] = 50.53,
["minTime"] = 50.487,
["maxTime"] = 50.548,
["sampleCount"] = 19
},
{
["npcId"] = 240430,
["spellId"] = 1260026,
["name"] = "Grasp of Emptiness",
["occurrence"] = 3,
["time"] = 54.787,
["minTime"] = 54.74,
["maxTime"] = 54.813,
["sampleCount"] = 19
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 4,
["time"] = 59.02,
["minTime"] = 58.981,
["maxTime"] = 59.054,
["sampleCount"] = 19
},
{
["npcId"] = 240430,
["spellId"] = 1238843,
["name"] = "Devouring Cosmos",
["occurrence"] = 1,
["time"] = 64.023,
["minTime"] = 63.994,
["maxTime"] = 64.074,
["sampleCount"] = 17
},
{
["npcId"] = 240430,
["spellId"] = 1239080,
["name"] = "Aspect of the End",
["occurrence"] = 3,
["time"] = 69.538,
["minTime"] = 69.479,
["maxTime"] = 69.57,
["sampleCount"] = 13
},
{
["npcId"] = 240430,
["spellId"] = 1260026,
["name"] = "Grasp of Emptiness",
["occurrence"] = 4,
["time"] = 70.7835,
["minTime"] = 70.731,
["maxTime"] = 70.83,
["sampleCount"] = 12
},
{
["npcId"] = 240430,
["spellId"] = 1261339,
["name"] = "Cosmic Portal",
["occurrence"] = 2,
["time"] = 76.024,
["minTime"] = 76.002,
["maxTime"] = 76.069,
["sampleCount"] = 9
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 5,
["time"] = 76.544,
["minTime"] = 76.474,
["maxTime"] = 76.567,
["sampleCount"] = 9
},
{
["npcId"] = 240430,
["spellId"] = 1260026,
["name"] = "Grasp of Emptiness",
["occurrence"] = 5,
["time"] = 79.795,
["minTime"] = 79.762,
["maxTime"] = 79.827,
["sampleCount"] = 8
},
{
["npcId"] = 240430,
["spellId"] = 1233865,
["name"] = "Null Corona",
["occurrence"] = 2,
["time"] = 91.57,
["minTime"] = 91.568,
["maxTime"] = 91.572,
["sampleCount"] = 2
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 6,
["time"] = 93.016,
["minTime"] = 93.009,
["maxTime"] = 93.023,
["sampleCount"] = 2
}
}
}
},
["collectionFingerprint"] = "bc4c42a6a220e45ba0c7651058852a6bcfca1553b0f9c9d9fcb7e50d99c4d314",
["hotfix"] = {

}
} end
