-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[3181] = private.BossTimings[3181] or {}
private.BossTimings[3181]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "occurrence",
["sampleCount"] = 25,
["partition"] = 3,
["captureDigest"] = "a8a5b1714292db46a272a12d1a2a46b4786e791c7c028632e584550b6b919059",
["stages"] = {
[1] = {
["duration"] = 67.053,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 1,
["time"] = 3.719,
["minTime"] = 3.537,
["maxTime"] = 31.519,
["sampleCount"] = 21
},
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 2,
["time"] = 6.252,
["minTime"] = 6.049,
["maxTime"] = 23.346,
["sampleCount"] = 20
},
{
["npcId"] = 243805,
["spellId"] = 1233787,
["name"] = "Dark Hand",
["occurrence"] = 1,
["time"] = 6.664,
["minTime"] = 6.459,
["maxTime"] = 37.128,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1232467,
["name"] = "Grasp of Emptiness",
["occurrence"] = 1,
["time"] = 7.031,
["minTime"] = 6.987,
["maxTime"] = 7.063,
["sampleCount"] = 25
},
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 3,
["time"] = 8.765,
["minTime"] = 8.567,
["maxTime"] = 9.268,
["sampleCount"] = 19
},
{
["npcId"] = 243810,
["spellId"] = 1243743,
["name"] = "Interrupting Tremor",
["occurrence"] = 1,
["time"] = 9.653,
["minTime"] = 9.452,
["maxTime"] = 26.598,
["sampleCount"] = 25
},
{
["npcId"] = 243805,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 1,
["time"] = 11.033,
["minTime"] = 3.634,
["maxTime"] = 29.405,
["sampleCount"] = 13
},
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 4,
["time"] = 11.304,
["minTime"] = 11.132,
["maxTime"] = 11.803,
["sampleCount"] = 19
},
{
["npcId"] = 243805,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 4,
["time"] = 11.408,
["minTime"] = 11.23,
["maxTime"] = 15.881,
["sampleCount"] = 3
},
{
["npcId"] = 243805,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 3,
["time"] = 13.354,
["minTime"] = 8.71,
["maxTime"] = 28.18,
["sampleCount"] = 5
},
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 5,
["time"] = 13.833,
["minTime"] = 13.665,
["maxTime"] = 14.341,
["sampleCount"] = 19
},
{
["npcId"] = 243805,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 5,
["time"] = 13.935,
["minTime"] = 13.748,
["maxTime"] = 18.406,
["sampleCount"] = 3
},
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 6,
["time"] = 16.382,
["minTime"] = 16.192,
["maxTime"] = 16.877,
["sampleCount"] = 19
},
{
["npcId"] = 243805,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 6,
["time"] = 16.527,
["minTime"] = 16.282,
["maxTime"] = 20.927,
["sampleCount"] = 3
},
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 7,
["time"] = 18.89,
["minTime"] = 18.297,
["maxTime"] = 27.033,
["sampleCount"] = 17
},
{
["npcId"] = 243805,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 7,
["time"] = 19.107,
["minTime"] = 18.804,
["maxTime"] = 23.458,
["sampleCount"] = 3
},
{
["npcId"] = 243810,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 1,
["time"] = 19.514,
["minTime"] = 3.634,
["maxTime"] = 23.34,
["sampleCount"] = 11
},
{
["npcId"] = 243805,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 2,
["time"] = 19.598,
["minTime"] = 6.185,
["maxTime"] = 29.187,
["sampleCount"] = 8
},
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 8,
["time"] = 21.419,
["minTime"] = 20.836,
["maxTime"] = 29.554,
["sampleCount"] = 15
},
{
["npcId"] = 243810,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 2,
["time"] = 22.053,
["minTime"] = 6.238,
["maxTime"] = 25.862,
["sampleCount"] = 10
},
{
["npcId"] = 243805,
["spellId"] = 1233787,
["name"] = "Dark Hand",
["occurrence"] = 2,
["time"] = 23.8695,
["minTime"] = 23.481,
["maxTime"] = 55.346,
["sampleCount"] = 24
},
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 9,
["time"] = 24,
["minTime"] = 23.371,
["maxTime"] = 32.088,
["sampleCount"] = 15
},
{
["npcId"] = 243810,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 3,
["time"] = 24.545,
["minTime"] = 8.77,
["maxTime"] = 34.27,
["sampleCount"] = 8
},
{
["npcId"] = 243810,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 5,
["time"] = 25.1585,
["minTime"] = 13.844,
["maxTime"] = 39.329,
["sampleCount"] = 4
},
{
["npcId"] = 243805,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 8,
["time"] = 25.554,
["minTime"] = 21.65,
["maxTime"] = 26.038,
["sampleCount"] = 3
},
{
["npcId"] = 243810,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 4,
["time"] = 25.806,
["minTime"] = 11.299,
["maxTime"] = 36.8,
["sampleCount"] = 5
},
{
["npcId"] = 243805,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 9,
["time"] = 26.136,
["minTime"] = 24.187,
["maxTime"] = 28.085,
["sampleCount"] = 2
},
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 10,
["time"] = 26.5095,
["minTime"] = 26.295,
["maxTime"] = 31.539,
["sampleCount"] = 12
},
{
["npcId"] = 243810,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 6,
["time"] = 27.718,
["minTime"] = 16.371,
["maxTime"] = 41.852,
["sampleCount"] = 4
},
{
["npcId"] = 243805,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 10,
["time"] = 28.6925,
["minTime"] = 26.738,
["maxTime"] = 30.647,
["sampleCount"] = 2
},
{
["npcId"] = 243811,
["spellId"] = 1243753,
["name"] = "Ravenous Abyss",
["occurrence"] = 1,
["time"] = 28.753,
["minTime"] = 8.978,
["maxTime"] = 49.313,
["sampleCount"] = 25
},
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 11,
["time"] = 28.985,
["minTime"] = 27.795,
["maxTime"] = 34.074,
["sampleCount"] = 11
},
{
["npcId"] = 243805,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 11,
["time"] = 31.2125,
["minTime"] = 29.272,
["maxTime"] = 33.153,
["sampleCount"] = 2
},
{
["npcId"] = 243810,
["spellId"] = 1243743,
["name"] = "Interrupting Tremor",
["occurrence"] = 2,
["time"] = 31.304,
["minTime"] = 30.342,
["maxTime"] = 47.224,
["sampleCount"] = 5
},
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 12,
["time"] = 31.526,
["minTime"] = 30.374,
["maxTime"] = 36.604,
["sampleCount"] = 10
},
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 13,
["time"] = 34.031,
["minTime"] = 33.24,
["maxTime"] = 34.407,
["sampleCount"] = 5
},
{
["npcId"] = 240430,
["spellId"] = 1232467,
["name"] = "Grasp of Emptiness",
["occurrence"] = 2,
["time"] = 35.029,
["minTime"] = 34.984,
["maxTime"] = 35.058,
["sampleCount"] = 25
},
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 14,
["time"] = 36.585,
["minTime"] = 36.585,
["maxTime"] = 36.585,
["sampleCount"] = 1
},
{
["npcId"] = 243805,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 12,
["time"] = 37.185,
["minTime"] = 31.824,
["maxTime"] = 42.546,
["sampleCount"] = 2
},
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 15,
["time"] = 39.12,
["minTime"] = 39.12,
["maxTime"] = 39.12,
["sampleCount"] = 1
},
{
["npcId"] = 243805,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 13,
["time"] = 39.71,
["minTime"] = 34.351,
["maxTime"] = 45.069,
["sampleCount"] = 2
},
{
["npcId"] = 243810,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 7,
["time"] = 41.435,
["minTime"] = 18.978,
["maxTime"] = 44.37,
["sampleCount"] = 3
},
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 16,
["time"] = 41.64,
["minTime"] = 41.64,
["maxTime"] = 41.64,
["sampleCount"] = 1
},
{
["npcId"] = 243805,
["spellId"] = 1233787,
["name"] = "Dark Hand",
["occurrence"] = 3,
["time"] = 41.845,
["minTime"] = 40.715,
["maxTime"] = 46.637,
["sampleCount"] = 3
},
{
["npcId"] = 243811,
["spellId"] = 1243753,
["name"] = "Ravenous Abyss",
["occurrence"] = 2,
["time"] = 42.6735,
["minTime"] = 28.864,
["maxTime"] = 59.964,
["sampleCount"] = 18
},
{
["npcId"] = 243810,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 8,
["time"] = 43.943,
["minTime"] = 21.506,
["maxTime"] = 46.899,
["sampleCount"] = 3
},
{
["npcId"] = 243811,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 17,
["time"] = 44.207,
["minTime"] = 44.207,
["maxTime"] = 44.207,
["sampleCount"] = 1
},
{
["npcId"] = 243805,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 14,
["time"] = 44.5425,
["minTime"] = 41.498,
["maxTime"] = 47.587,
["sampleCount"] = 2
},
{
["npcId"] = 243810,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 9,
["time"] = 46.498,
["minTime"] = 46.498,
["maxTime"] = 46.498,
["sampleCount"] = 1
},
{
["npcId"] = 243805,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 15,
["time"] = 47.0745,
["minTime"] = 44.046,
["maxTime"] = 50.103,
["sampleCount"] = 2
},
{
["npcId"] = 240430,
["spellId"] = 1233865,
["name"] = "Null Corona",
["occurrence"] = 1,
["time"] = 48.035,
["minTime"] = 47.971,
["maxTime"] = 48.067,
["sampleCount"] = 25
},
{
["npcId"] = 243811,
["spellId"] = 1243753,
["name"] = "Ravenous Abyss",
["occurrence"] = 3,
["time"] = 50.349,
["minTime"] = 50.27,
["maxTime"] = 50.508,
["sampleCount"] = 4
},
{
["npcId"] = 243810,
["spellId"] = 1243743,
["name"] = "Interrupting Tremor",
["occurrence"] = 3,
["time"] = 50.785,
["minTime"] = 50.785,
["maxTime"] = 50.785,
["sampleCount"] = 1
},
{
["npcId"] = 243805,
["spellId"] = 1239279,
["name"] = "Echoing Darkness",
["occurrence"] = 16,
["time"] = 59.704,
["minTime"] = 59.704,
["maxTime"] = 59.704,
["sampleCount"] = 1
},
{
["npcId"] = 240430,
["spellId"] = 1234546,
["name"] = "Silversunder Catastrophe",
["occurrence"] = 1,
["time"] = 61.1955,
["minTime"] = 59.169,
["maxTime"] = 73.251,
["sampleCount"] = 24
},
{
["npcId"] = 240430,
["spellId"] = 1233819,
["name"] = "Void Expulsion",
["occurrence"] = 1,
["time"] = 63.039,
["minTime"] = 63.038,
["maxTime"] = 63.064,
["sampleCount"] = 3
},
{
["npcId"] = 240430,
["spellId"] = 1232467,
["name"] = "Grasp of Emptiness",
["occurrence"] = 3,
["time"] = 67.053,
["minTime"] = 67.053,
["maxTime"] = 67.053,
["sampleCount"] = 1
}
}
},
[2] = {
["duration"] = 24.805,
["sourcePhaseID"] = 2,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {

}
},
[3] = {
["duration"] = 63.813,
["sourcePhaseID"] = 3,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 245113,
["spellId"] = 1246349,
["name"] = "Voidlink",
["occurrence"] = 1,
["time"] = 10.343,
["minTime"] = 9.861,
["maxTime"] = 10.96,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 1,
["time"] = 15.799,
["minTime"] = 15.356,
["maxTime"] = 16.254,
["sampleCount"] = 25
},
{
["npcId"] = 245113,
["spellId"] = 1261165,
["name"] = "Empowering Darkness",
["occurrence"] = 1,
["time"] = 16.267,
["minTime"] = 15.494,
["maxTime"] = 16.758,
["sampleCount"] = 25
},
{
["npcId"] = 245113,
["spellId"] = 1246461,
["name"] = "Rift Slash",
["occurrence"] = 1,
["time"] = 17.839,
["minTime"] = 17.076,
["maxTime"] = 19.175,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237837,
["name"] = "Call of the Void",
["occurrence"] = 1,
["time"] = 21.802,
["minTime"] = 21.352,
["maxTime"] = 22.256,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 2,
["time"] = 21.843,
["minTime"] = 21.358,
["maxTime"] = 22.306,
["sampleCount"] = 25
},
{
["npcId"] = 245113,
["spellId"] = 1233865,
["name"] = "Null Corona",
["occurrence"] = 1,
["time"] = 23.328,
["minTime"] = 22.877,
["maxTime"] = 23.824,
["sampleCount"] = 24
},
{
["npcId"] = 240430,
["spellId"] = 1233819,
["name"] = "Void Expulsion",
["occurrence"] = 1,
["time"] = 26.803,
["minTime"] = 26.348,
["maxTime"] = 27.255,
["sampleCount"] = 24
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 3,
["time"] = 27.7945,
["minTime"] = 27.332,
["maxTime"] = 28.278,
["sampleCount"] = 24
},
{
["npcId"] = 245113,
["spellId"] = 1246461,
["name"] = "Rift Slash",
["occurrence"] = 2,
["time"] = 29.851,
["minTime"] = 29.197,
["maxTime"] = 31.321,
["sampleCount"] = 24
},
{
["npcId"] = 240430,
["spellId"] = 1237614,
["name"] = "Ranger Captain's Mark",
["occurrence"] = 1,
["time"] = 30.7905,
["minTime"] = 30.342,
["maxTime"] = 31.245,
["sampleCount"] = 24
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 4,
["time"] = 32.7945,
["minTime"] = 32.356,
["maxTime"] = 33.264,
["sampleCount"] = 24
},
{
["npcId"] = 245113,
["spellId"] = 1246918,
["name"] = "Cosmic Barrier",
["occurrence"] = 1,
["time"] = 34.794,
["minTime"] = 34.36,
["maxTime"] = 35.254,
["sampleCount"] = 23
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 5,
["time"] = 37.787,
["minTime"] = 37.349,
["maxTime"] = 38.254,
["sampleCount"] = 23
},
{
["npcId"] = 245113,
["spellId"] = 1246461,
["name"] = "Rift Slash",
["occurrence"] = 3,
["time"] = 42.213,
["minTime"] = 41.359,
["maxTime"] = 43.466,
["sampleCount"] = 21
},
{
["npcId"] = 240430,
["spellId"] = 1233819,
["name"] = "Void Expulsion",
["occurrence"] = 2,
["time"] = 46.795,
["minTime"] = 46.329,
["maxTime"] = 47.277,
["sampleCount"] = 21
},
{
["npcId"] = 240430,
["spellId"] = 1237614,
["name"] = "Ranger Captain's Mark",
["occurrence"] = 2,
["time"] = 49.788,
["minTime"] = 49.345,
["maxTime"] = 50.263,
["sampleCount"] = 17
},
{
["npcId"] = 245113,
["spellId"] = 1246461,
["name"] = "Rift Slash",
["occurrence"] = 4,
["time"] = 54.369,
["minTime"] = 53.851,
["maxTime"] = 55.594,
["sampleCount"] = 11
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 6,
["time"] = 57.796,
["minTime"] = 57.439,
["maxTime"] = 58.27,
["sampleCount"] = 5
},
{
["npcId"] = 240430,
["spellId"] = 1237837,
["name"] = "Call of the Void",
["occurrence"] = 2,
["time"] = 63.813,
["minTime"] = 63.444,
["maxTime"] = 64.182,
["sampleCount"] = 2
}
}
},
[4] = {
["duration"] = 19.805,
["sourcePhaseID"] = 4,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {

}
},
[5] = {
["duration"] = 62.11,
["sourcePhaseID"] = 5,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 240430,
["spellId"] = 1239080,
["name"] = "Aspect of the End",
["occurrence"] = 1,
["time"] = 17.585,
["minTime"] = 17.514,
["maxTime"] = 17.621,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 1,
["time"] = 21.068,
["minTime"] = 21.029,
["maxTime"] = 21.116,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1232467,
["name"] = "Grasp of Emptiness",
["occurrence"] = 1,
["time"] = 27.081,
["minTime"] = 27.031,
["maxTime"] = 27.136,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1233865,
["name"] = "Null Corona",
["occurrence"] = 1,
["time"] = 37.58,
["minTime"] = 37.505,
["maxTime"] = 37.62,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 2,
["time"] = 39.074,
["minTime"] = 39.02,
["maxTime"] = 39.129,
["sampleCount"] = 25
},
{
["npcId"] = 240430,
["spellId"] = 1232467,
["name"] = "Grasp of Emptiness",
["occurrence"] = 2,
["time"] = 47.0865,
["minTime"] = 47.013,
["maxTime"] = 47.128,
["sampleCount"] = 16
},
{
["npcId"] = 240430,
["spellId"] = 1237035,
["name"] = "Voidstalker Sting",
["occurrence"] = 3,
["time"] = 51.076,
["minTime"] = 51.027,
["maxTime"] = 51.124,
["sampleCount"] = 12
},
{
["npcId"] = 240430,
["spellId"] = 1239080,
["name"] = "Aspect of the End",
["occurrence"] = 2,
["time"] = 56.571,
["minTime"] = 56.542,
["maxTime"] = 56.64,
["sampleCount"] = 5
}
}
}
},
["collectionFingerprint"] = "17fc8dfc15e530272f99463e9e6e073289d528790dbdc76d3de75e3bc26e3de7",
["hotfix"] = {

}
} end
