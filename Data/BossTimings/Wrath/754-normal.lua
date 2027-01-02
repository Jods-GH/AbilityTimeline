-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[754] = private.BossTimings[754] or {}
private.BossTimings[754]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "occurrence",
["sampleCount"] = 25,
["partition"] = 9,
["captureDigest"] = "7b30a64cffa960cc32a12d9aea6a8d589e6801b8f5920eca58f6697670ffeaba",
["stages"] = {
[1] = {
["duration"] = 34.723,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 33432,
["spellId"] = 64582,
["name"] = "Emergency Mode",
["occurrence"] = 1,
["time"] = 0.0005,
["minTime"] = 0,
["maxTime"] = 0.001,
["sampleCount"] = 2
},
{
["npcId"] = 33432,
["spellId"] = 63027,
["name"] = "Proximity Mines",
["occurrence"] = 1,
["time"] = 6.479,
["minTime"] = 4.823,
["maxTime"] = 9.725,
["sampleCount"] = 25
},
{
["npcId"] = 33432,
["spellId"] = 63631,
["name"] = "Shock Blast",
["occurrence"] = 1,
["time"] = 34.723,
["minTime"] = 34.318,
["maxTime"] = 36.319,
["sampleCount"] = 11
}
}
},
[2] = {
["duration"] = 49.798,
["sourcePhaseID"] = 2,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 33432,
["spellId"] = 63631,
["name"] = "Shock Blast",
["occurrence"] = 1,
["time"] = 0.807,
["minTime"] = 0.572,
["maxTime"] = 2.431,
["sampleCount"] = 7
},
{
["npcId"] = 33350,
["spellId"] = 63341,
["name"] = "Jet Pack",
["occurrence"] = 1,
["time"] = 46.493,
["minTime"] = 43.313,
["maxTime"] = 50.03,
["sampleCount"] = 25
},
{
["npcId"] = 33651,
["spellId"] = 64582,
["name"] = "Emergency Mode",
["occurrence"] = 1,
["time"] = 49.734,
["minTime"] = 46.551,
["maxTime"] = 53.268,
["sampleCount"] = 25
}
}
},
[3] = {
["duration"] = 45.604,
["sourcePhaseID"] = 3,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 33651,
["spellId"] = 64623,
["name"] = "Frost Bomb",
["occurrence"] = 1,
["time"] = 5.05,
["minTime"] = 3.831,
["maxTime"] = 5.62,
["sampleCount"] = 25
},
{
["npcId"] = 33651,
["spellId"] = 65192,
["name"] = "Flame Suppressant",
["occurrence"] = 1,
["time"] = 6.357,
["minTime"] = 5.103,
["maxTime"] = 8.435,
["sampleCount"] = 25
},
{
["npcId"] = 33651,
["spellId"] = 65192,
["name"] = "Flame Suppressant",
["occurrence"] = 2,
["time"] = 18.127,
["minTime"] = 16.07,
["maxTime"] = 24.587,
["sampleCount"] = 25
},
{
["npcId"] = 33651,
["spellId"] = 65192,
["name"] = "Flame Suppressant",
["occurrence"] = 3,
["time"] = 27.803,
["minTime"] = 26.933,
["maxTime"] = 29.47,
["sampleCount"] = 7
},
{
["npcId"] = 33651,
["spellId"] = 63414,
["name"] = "Spinning Up",
["occurrence"] = 1,
["time"] = 31.082,
["minTime"] = 30.138,
["maxTime"] = 33.831,
["sampleCount"] = 25
},
{
["npcId"] = 33651,
["spellId"] = 65192,
["name"] = "Flame Suppressant",
["occurrence"] = 4,
["time"] = 45.604,
["minTime"] = 45.604,
["maxTime"] = 45.604,
["sampleCount"] = 1
}
}
},
[4] = {
["duration"] = 33.109,
["sourcePhaseID"] = 4,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 33670,
["spellId"] = 64582,
["name"] = "Emergency Mode",
["occurrence"] = 1,
["time"] = 32.475,
["minTime"] = 31.159,
["maxTime"] = 34.623,
["sampleCount"] = 25
}
}
},
[5] = {
["duration"] = 42.309,
["sourcePhaseID"] = 5,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 33670,
["spellId"] = 64535,
["name"] = "Plasma Ball",
["occurrence"] = 1,
["time"] = 5.067,
["minTime"] = 1.999,
["maxTime"] = 9.561,
["sampleCount"] = 25
},
{
["npcId"] = 33670,
["spellId"] = 64535,
["name"] = "Plasma Ball",
["occurrence"] = 2,
["time"] = 8.936,
["minTime"] = 5.679,
["maxTime"] = 14.813,
["sampleCount"] = 25
},
{
["npcId"] = 33670,
["spellId"] = 64535,
["name"] = "Plasma Ball",
["occurrence"] = 3,
["time"] = 15.163,
["minTime"] = 8.336,
["maxTime"] = 23.945,
["sampleCount"] = 25
},
{
["npcId"] = 33670,
["spellId"] = 64535,
["name"] = "Plasma Ball",
["occurrence"] = 4,
["time"] = 20.503,
["minTime"] = 10.907,
["maxTime"] = 27.152,
["sampleCount"] = 25
},
{
["npcId"] = 33670,
["spellId"] = 64535,
["name"] = "Plasma Ball",
["occurrence"] = 5,
["time"] = 23.1545,
["minTime"] = 13.211,
["maxTime"] = 32.98,
["sampleCount"] = 22
},
{
["npcId"] = 33670,
["spellId"] = 64535,
["name"] = "Plasma Ball",
["occurrence"] = 6,
["time"] = 26.7175,
["minTime"] = 19.27,
["maxTime"] = 41.066,
["sampleCount"] = 22
},
{
["npcId"] = 33670,
["spellId"] = 64535,
["name"] = "Plasma Ball",
["occurrence"] = 7,
["time"] = 30.962,
["minTime"] = 22.512,
["maxTime"] = 44.292,
["sampleCount"] = 17
},
{
["npcId"] = 33670,
["spellId"] = 64535,
["name"] = "Plasma Ball",
["occurrence"] = 8,
["time"] = 35.3695,
["minTime"] = 25.752,
["maxTime"] = 45.454,
["sampleCount"] = 12
},
{
["npcId"] = 33670,
["spellId"] = 64535,
["name"] = "Plasma Ball",
["occurrence"] = 9,
["time"] = 36.226,
["minTime"] = 35.837,
["maxTime"] = 41.1,
["sampleCount"] = 5
},
{
["npcId"] = 33670,
["spellId"] = 64535,
["name"] = "Plasma Ball",
["occurrence"] = 10,
["time"] = 39.822,
["minTime"] = 39.075,
["maxTime"] = 44.331,
["sampleCount"] = 4
},
{
["npcId"] = 33670,
["spellId"] = 64535,
["name"] = "Plasma Ball",
["occurrence"] = 11,
["time"] = 42.309,
["minTime"] = 42.309,
["maxTime"] = 42.309,
["sampleCount"] = 1
}
}
},
[6] = {
["duration"] = 96.353,
["sourcePhaseID"] = 6,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 33670,
["spellId"] = 64535,
["name"] = "Plasma Ball",
["occurrence"] = 1,
["time"] = 0.528,
["minTime"] = 0.45,
["maxTime"] = 0.545,
["sampleCount"] = 3
},
{
["npcId"] = 33651,
["spellId"] = 64623,
["name"] = "Frost Bomb",
["occurrence"] = 1,
["time"] = 39.343,
["minTime"] = 37.111,
["maxTime"] = 52.965,
["sampleCount"] = 25
},
{
["npcId"] = 33670,
["spellId"] = 65648,
["name"] = "Plasma Ball",
["occurrence"] = 1,
["time"] = 39.401,
["minTime"] = 37.54,
["maxTime"] = 52.965,
["sampleCount"] = 25
},
{
["npcId"] = 33670,
["spellId"] = 65648,
["name"] = "Plasma Ball",
["occurrence"] = 2,
["time"] = 42.989,
["minTime"] = 40.767,
["maxTime"] = 56.216,
["sampleCount"] = 25
},
{
["npcId"] = 33651,
["spellId"] = 64536,
["name"] = "Hand Pulse",
["occurrence"] = 1,
["time"] = 44.304,
["minTime"] = 36.587,
["maxTime"] = 55.208,
["sampleCount"] = 25
},
{
["npcId"] = 33651,
["spellId"] = 64537,
["name"] = "Hand Pulse",
["occurrence"] = 1,
["time"] = 44.554,
["minTime"] = 38.201,
["maxTime"] = 58.285,
["sampleCount"] = 25
},
{
["npcId"] = 33670,
["spellId"] = 65648,
["name"] = "Plasma Ball",
["occurrence"] = 3,
["time"] = 46.206,
["minTime"] = 43.985,
["maxTime"] = 60.823,
["sampleCount"] = 25
},
{
["npcId"] = 33651,
["spellId"] = 64536,
["name"] = "Hand Pulse",
["occurrence"] = 2,
["time"] = 48.326,
["minTime"] = 41.329,
["maxTime"] = 58.878,
["sampleCount"] = 25
},
{
["npcId"] = 33651,
["spellId"] = 64537,
["name"] = "Hand Pulse",
["occurrence"] = 2,
["time"] = 48.727,
["minTime"] = 39.821,
["maxTime"] = 65.065,
["sampleCount"] = 25
},
{
["npcId"] = 33670,
["spellId"] = 65648,
["name"] = "Plasma Ball",
["occurrence"] = 4,
["time"] = 51.108,
["minTime"] = 46.985,
["maxTime"] = 64.042,
["sampleCount"] = 25
},
{
["npcId"] = 33432,
["spellId"] = 63027,
["name"] = "Proximity Mines",
["occurrence"] = 1,
["time"] = 51.565,
["minTime"] = 49.689,
["maxTime"] = 65.539,
["sampleCount"] = 25
},
{
["npcId"] = 33651,
["spellId"] = 64537,
["name"] = "Hand Pulse",
["occurrence"] = 3,
["time"] = 53.4955,
["minTime"] = 41.446,
["maxTime"] = 71.352,
["sampleCount"] = 24
},
{
["npcId"] = 33670,
["spellId"] = 65648,
["name"] = "Plasma Ball",
["occurrence"] = 5,
["time"] = 54.351,
["minTime"] = 50.583,
["maxTime"] = 67.531,
["sampleCount"] = 23
},
{
["npcId"] = 33651,
["spellId"] = 64536,
["name"] = "Hand Pulse",
["occurrence"] = 3,
["time"] = 54.858,
["minTime"] = 42.943,
["maxTime"] = 63.291,
["sampleCount"] = 25
},
{
["npcId"] = 33651,
["spellId"] = 64537,
["name"] = "Hand Pulse",
["occurrence"] = 4,
["time"] = 56.454,
["minTime"] = 43.064,
["maxTime"] = 72.991,
["sampleCount"] = 23
},
{
["npcId"] = 33651,
["spellId"] = 64536,
["name"] = "Hand Pulse",
["occurrence"] = 4,
["time"] = 57.672,
["minTime"] = 47.183,
["maxTime"] = 68.002,
["sampleCount"] = 21
},
{
["npcId"] = 33670,
["spellId"] = 65648,
["name"] = "Plasma Ball",
["occurrence"] = 6,
["time"] = 58.568,
["minTime"] = 53.811,
["maxTime"] = 70.792,
["sampleCount"] = 21
},
{
["npcId"] = 33651,
["spellId"] = 64536,
["name"] = "Hand Pulse",
["occurrence"] = 5,
["time"] = 59.679,
["minTime"] = 48.786,
["maxTime"] = 76.135,
["sampleCount"] = 15
},
{
["npcId"] = 33651,
["spellId"] = 64536,
["name"] = "Hand Pulse",
["occurrence"] = 7,
["time"] = 60.206,
["minTime"] = 53.572,
["maxTime"] = 65.801,
["sampleCount"] = 5
},
{
["npcId"] = 33651,
["spellId"] = 64537,
["name"] = "Hand Pulse",
["occurrence"] = 6,
["time"] = 60.844,
["minTime"] = 51.193,
["maxTime"] = 85.989,
["sampleCount"] = 7
},
{
["npcId"] = 33651,
["spellId"] = 64537,
["name"] = "Hand Pulse",
["occurrence"] = 5,
["time"] = 61.085,
["minTime"] = 49.541,
["maxTime"] = 77.72,
["sampleCount"] = 15
},
{
["npcId"] = 33651,
["spellId"] = 64536,
["name"] = "Hand Pulse",
["occurrence"] = 9,
["time"] = 61.238,
["minTime"] = 60.116,
["maxTime"] = 62.36,
["sampleCount"] = 2
},
{
["npcId"] = 33651,
["spellId"] = 64537,
["name"] = "Hand Pulse",
["occurrence"] = 8,
["time"] = 61.261,
["minTime"] = 56.03,
["maxTime"] = 65.728,
["sampleCount"] = 3
},
{
["npcId"] = 33670,
["spellId"] = 65648,
["name"] = "Plasma Ball",
["occurrence"] = 7,
["time"] = 62.018,
["minTime"] = 57.024,
["maxTime"] = 75.058,
["sampleCount"] = 20
},
{
["npcId"] = 33651,
["spellId"] = 64536,
["name"] = "Hand Pulse",
["occurrence"] = 6,
["time"] = 62.606,
["minTime"] = 50.69,
["maxTime"] = 79.374,
["sampleCount"] = 11
},
{
["npcId"] = 33651,
["spellId"] = 64536,
["name"] = "Hand Pulse",
["occurrence"] = 10,
["time"] = 62.8415,
["minTime"] = 61.668,
["maxTime"] = 64.015,
["sampleCount"] = 2
},
{
["npcId"] = 33651,
["spellId"] = 64536,
["name"] = "Hand Pulse",
["occurrence"] = 11,
["time"] = 63.37,
["minTime"] = 63.37,
["maxTime"] = 63.37,
["sampleCount"] = 1
},
{
["npcId"] = 33651,
["spellId"] = 64536,
["name"] = "Hand Pulse",
["occurrence"] = 8,
["time"] = 63.424,
["minTime"] = 55.261,
["maxTime"] = 70.679,
["sampleCount"] = 5
},
{
["npcId"] = 33651,
["spellId"] = 64537,
["name"] = "Hand Pulse",
["occurrence"] = 7,
["time"] = 63.5815,
["minTime"] = 54.403,
["maxTime"] = 92.485,
["sampleCount"] = 6
},
{
["npcId"] = 33651,
["spellId"] = 64537,
["name"] = "Hand Pulse",
["occurrence"] = 9,
["time"] = 64.3115,
["minTime"] = 64.146,
["maxTime"] = 64.477,
["sampleCount"] = 2
},
{
["npcId"] = 33651,
["spellId"] = 64536,
["name"] = "Hand Pulse",
["occurrence"] = 12,
["time"] = 65.053,
["minTime"] = 65.053,
["maxTime"] = 65.053,
["sampleCount"] = 1
},
{
["npcId"] = 33670,
["spellId"] = 65648,
["name"] = "Plasma Ball",
["occurrence"] = 8,
["time"] = 65.2595,
["minTime"] = 60.974,
["maxTime"] = 80.472,
["sampleCount"] = 16
},
{
["npcId"] = 33651,
["spellId"] = 63414,
["name"] = "Spinning Up",
["occurrence"] = 1,
["time"] = 66.471,
["minTime"] = 64.231,
["maxTime"] = 80.1,
["sampleCount"] = 21
},
{
["npcId"] = 33670,
["spellId"] = 65648,
["name"] = "Plasma Ball",
["occurrence"] = 9,
["time"] = 68.509,
["minTime"] = 64.563,
["maxTime"] = 85.358,
["sampleCount"] = 13
},
{
["npcId"] = 33670,
["spellId"] = 65648,
["name"] = "Plasma Ball",
["occurrence"] = 10,
["time"] = 72.385,
["minTime"] = 71.376,
["maxTime"] = 88.588,
["sampleCount"] = 6
},
{
["npcId"] = 33670,
["spellId"] = 65648,
["name"] = "Plasma Ball",
["occurrence"] = 11,
["time"] = 76.589,
["minTime"] = 74.219,
["maxTime"] = 91.829,
["sampleCount"] = 5
},
{
["npcId"] = 33432,
["spellId"] = 63027,
["name"] = "Proximity Mines",
["occurrence"] = 2,
["time"] = 79.926,
["minTime"] = 79.926,
["maxTime"] = 79.926,
["sampleCount"] = 1
},
{
["npcId"] = 33670,
["spellId"] = 65648,
["name"] = "Plasma Ball",
["occurrence"] = 12,
["time"] = 80.838,
["minTime"] = 76.237,
["maxTime"] = 95.067,
["sampleCount"] = 4
},
{
["npcId"] = 33670,
["spellId"] = 65648,
["name"] = "Plasma Ball",
["occurrence"] = 14,
["time"] = 81.079,
["minTime"] = 81.079,
["maxTime"] = 81.079,
["sampleCount"] = 1
},
{
["npcId"] = 33651,
["spellId"] = 64623,
["name"] = "Frost Bomb",
["occurrence"] = 2,
["time"] = 81.871,
["minTime"] = 81.461,
["maxTime"] = 82.281,
["sampleCount"] = 2
},
{
["npcId"] = 33670,
["spellId"] = 65648,
["name"] = "Plasma Ball",
["occurrence"] = 13,
["time"] = 82.8895,
["minTime"] = 79.062,
["maxTime"] = 86.717,
["sampleCount"] = 2
},
{
["npcId"] = 33651,
["spellId"] = 64536,
["name"] = "Hand Pulse",
["occurrence"] = 13,
["time"] = 84.356,
["minTime"] = 84.356,
["maxTime"] = 84.356,
["sampleCount"] = 1
},
{
["npcId"] = 33432,
["spellId"] = 63631,
["name"] = "Shock Blast",
["occurrence"] = 1,
["time"] = 84.878,
["minTime"] = 84.651,
["maxTime"] = 85.105,
["sampleCount"] = 2
},
{
["npcId"] = 33670,
["spellId"] = 65648,
["name"] = "Plasma Ball",
["occurrence"] = 15,
["time"] = 85.506,
["minTime"] = 85.506,
["maxTime"] = 85.506,
["sampleCount"] = 1
},
{
["npcId"] = 33651,
["spellId"] = 64536,
["name"] = "Hand Pulse",
["occurrence"] = 14,
["time"] = 87.607,
["minTime"] = 87.607,
["maxTime"] = 87.607,
["sampleCount"] = 1
},
{
["npcId"] = 33670,
["spellId"] = 65648,
["name"] = "Plasma Ball",
["occurrence"] = 16,
["time"] = 88.758,
["minTime"] = 88.758,
["maxTime"] = 88.758,
["sampleCount"] = 1
}
}
}
},
["collectionFingerprint"] = "7feb662d1c6c3e69d50fac88487297fcae47af067c6b535512171728b9fcbcc7",
["hotfix"] = {

}
} end
