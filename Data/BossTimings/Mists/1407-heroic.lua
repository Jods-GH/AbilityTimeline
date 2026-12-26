-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1407] = private.BossTimings[1407] or {}
private.BossTimings[1407]["heroic"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "occurrence",
["sampleCount"] = 25,
["partition"] = 1,
["captureDigest"] = "80e9730251a2e8006e0d71cae3c4918b3dd6a914838c7d0c3d2cacfd9ce8f0e7",
["stages"] = {
[1] = {
["duration"] = 97.866,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {

}
},
[2] = {
["duration"] = 178.848,
["sourcePhaseID"] = 2,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 60399,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 1,
["time"] = 27.709,
["minTime"] = 26.655,
["maxTime"] = 40.593,
["sampleCount"] = 25
},
{
["npcId"] = 60400,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 1,
["time"] = 28.303,
["minTime"] = 26.704,
["maxTime"] = 51.288,
["sampleCount"] = 25
},
{
["npcId"] = 60400,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 1,
["time"] = 30.213,
["minTime"] = 26.773,
["maxTime"] = 41.423,
["sampleCount"] = 25
},
{
["npcId"] = 60399,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 1,
["time"] = 30.972,
["minTime"] = 26.665,
["maxTime"] = 53.416,
["sampleCount"] = 25
},
{
["npcId"] = 60400,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 1,
["time"] = 33.459,
["minTime"] = 29.794,
["maxTime"] = 48.838,
["sampleCount"] = 25
},
{
["npcId"] = 60399,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 1,
["time"] = 35.968,
["minTime"] = 30.014,
["maxTime"] = 54.189,
["sampleCount"] = 25
},
{
["npcId"] = 60400,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 2,
["time"] = 40.368,
["minTime"] = 34.426,
["maxTime"] = 84.102,
["sampleCount"] = 25
},
{
["npcId"] = 60399,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 2,
["time"] = 40.721,
["minTime"] = 34.303,
["maxTime"] = 47.767,
["sampleCount"] = 25
},
{
["npcId"] = 60400,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 2,
["time"] = 41.444,
["minTime"] = 34.252,
["maxTime"] = 100.915,
["sampleCount"] = 25
},
{
["npcId"] = 60399,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 2,
["time"] = 42.872,
["minTime"] = 34.587,
["maxTime"] = 91.136,
["sampleCount"] = 25
},
{
["npcId"] = 60400,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 2,
["time"] = 46.123,
["minTime"] = 37.914,
["maxTime"] = 98.091,
["sampleCount"] = 25
},
{
["npcId"] = 60399,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 3,
["time"] = 51.08,
["minTime"] = 41.092,
["maxTime"] = 88.95,
["sampleCount"] = 25
},
{
["npcId"] = 60399,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 2,
["time"] = 51.287,
["minTime"] = 43.621,
["maxTime"] = 87.553,
["sampleCount"] = 25
},
{
["npcId"] = 60400,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 3,
["time"] = 52.517,
["minTime"] = 42.457,
["maxTime"] = 94.503,
["sampleCount"] = 25
},
{
["npcId"] = 60400,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 3,
["time"] = 53.265,
["minTime"] = 41.216,
["maxTime"] = 131.33,
["sampleCount"] = 25
},
{
["npcId"] = 60400,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 3,
["time"] = 54.587,
["minTime"] = 44.592,
["maxTime"] = 106.041,
["sampleCount"] = 25
},
{
["npcId"] = 60399,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 3,
["time"] = 55.84,
["minTime"] = 44.447,
["maxTime"] = 103.569,
["sampleCount"] = 25
},
{
["npcId"] = 60399,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 4,
["time"] = 82.096,
["minTime"] = 51.179,
["maxTime"] = 102.688,
["sampleCount"] = 25
},
{
["npcId"] = 60399,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 4,
["time"] = 82.438,
["minTime"] = 53.244,
["maxTime"] = 136.647,
["sampleCount"] = 25
},
{
["npcId"] = 60400,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 4,
["time"] = 82.443,
["minTime"] = 50.623,
["maxTime"] = 134.597,
["sampleCount"] = 25
},
{
["npcId"] = 60400,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 4,
["time"] = 82.666,
["minTime"] = 48.051,
["maxTime"] = 143.866,
["sampleCount"] = 25
},
{
["npcId"] = 60399,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 3,
["time"] = 89.1525,
["minTime"] = 81.93,
["maxTime"] = 133.245,
["sampleCount"] = 24
},
{
["npcId"] = 60400,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 5,
["time"] = 93.0845,
["minTime"] = 78.041,
["maxTime"] = 151.194,
["sampleCount"] = 24
},
{
["npcId"] = 60399,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 5,
["time"] = 93.116,
["minTime"] = 78.92,
["maxTime"] = 134.675,
["sampleCount"] = 25
},
{
["npcId"] = 60400,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 4,
["time"] = 93.888,
["minTime"] = 54.112,
["maxTime"] = 151.277,
["sampleCount"] = 25
},
{
["npcId"] = 60399,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 5,
["time"] = 95.184,
["minTime"] = 77.743,
["maxTime"] = 143.12,
["sampleCount"] = 25
},
{
["npcId"] = 60400,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 5,
["time"] = 96.832,
["minTime"] = 57.903,
["maxTime"] = 150.996,
["sampleCount"] = 25
},
{
["npcId"] = 60399,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 6,
["time"] = 101.349,
["minTime"] = 85.467,
["maxTime"] = 148.485,
["sampleCount"] = 25
},
{
["npcId"] = 60400,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 5,
["time"] = 103.7585,
["minTime"] = 82.544,
["maxTime"] = 148.484,
["sampleCount"] = 22
},
{
["npcId"] = 60400,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 6,
["time"] = 105.962,
["minTime"] = 84.448,
["maxTime"] = 151.915,
["sampleCount"] = 23
},
{
["npcId"] = 60400,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 6,
["time"] = 106.328,
["minTime"] = 87.992,
["maxTime"] = 160.256,
["sampleCount"] = 23
},
{
["npcId"] = 60399,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 6,
["time"] = 106.5825,
["minTime"] = 86.963,
["maxTime"] = 164.157,
["sampleCount"] = 24
},
{
["npcId"] = 60399,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 4,
["time"] = 107.61,
["minTime"] = 96.16,
["maxTime"] = 153.021,
["sampleCount"] = 23
},
{
["npcId"] = 60399,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 7,
["time"] = 130.432,
["minTime"] = 98.976,
["maxTime"] = 155.006,
["sampleCount"] = 25
},
{
["npcId"] = 60399,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 7,
["time"] = 131.876,
["minTime"] = 93.888,
["maxTime"] = 161.683,
["sampleCount"] = 23
},
{
["npcId"] = 60400,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 7,
["time"] = 134.391,
["minTime"] = 96.366,
["maxTime"] = 159.804,
["sampleCount"] = 21
},
{
["npcId"] = 60400,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 7,
["time"] = 134.669,
["minTime"] = 91.809,
["maxTime"] = 158.683,
["sampleCount"] = 20
},
{
["npcId"] = 60399,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 8,
["time"] = 137.5965,
["minTime"] = 106.294,
["maxTime"] = 161.438,
["sampleCount"] = 22
},
{
["npcId"] = 60399,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 5,
["time"] = 141.314,
["minTime"] = 132.971,
["maxTime"] = 155.464,
["sampleCount"] = 18
},
{
["npcId"] = 60400,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 6,
["time"] = 141.429,
["minTime"] = 91.469,
["maxTime"] = 157.988,
["sampleCount"] = 21
},
{
["npcId"] = 60400,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 8,
["time"] = 141.683,
["minTime"] = 108.047,
["maxTime"] = 162.741,
["sampleCount"] = 17
},
{
["npcId"] = 60399,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 8,
["time"] = 144.242,
["minTime"] = 100.391,
["maxTime"] = 160.625,
["sampleCount"] = 21
},
{
["npcId"] = 60399,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 9,
["time"] = 146.274,
["minTime"] = 129.518,
["maxTime"] = 164.349,
["sampleCount"] = 16
},
{
["npcId"] = 60400,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 7,
["time"] = 147.205,
["minTime"] = 98.989,
["maxTime"] = 158.113,
["sampleCount"] = 16
},
{
["npcId"] = 60400,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 8,
["time"] = 147.564,
["minTime"] = 105.207,
["maxTime"] = 162.541,
["sampleCount"] = 17
},
{
["npcId"] = 60399,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 11,
["time"] = 150.994,
["minTime"] = 149.713,
["maxTime"] = 152.275,
["sampleCount"] = 2
},
{
["npcId"] = 60399,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 9,
["time"] = 151.3265,
["minTime"] = 126.499,
["maxTime"] = 167.478,
["sampleCount"] = 14
},
{
["npcId"] = 60400,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 10,
["time"] = 151.95,
["minTime"] = 144.452,
["maxTime"] = 162.255,
["sampleCount"] = 7
},
{
["npcId"] = 60400,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 9,
["time"] = 152.533,
["minTime"] = 134.809,
["maxTime"] = 165.689,
["sampleCount"] = 13
},
{
["npcId"] = 60399,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 10,
["time"] = 152.97,
["minTime"] = 140.303,
["maxTime"] = 161.137,
["sampleCount"] = 6
},
{
["npcId"] = 60400,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 9,
["time"] = 153.3675,
["minTime"] = 112.442,
["maxTime"] = 165.547,
["sampleCount"] = 14
},
{
["npcId"] = 60400,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 9,
["time"] = 153.9205,
["minTime"] = 136.821,
["maxTime"] = 162.328,
["sampleCount"] = 6
},
{
["npcId"] = 60399,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 10,
["time"] = 154.001,
["minTime"] = 139.9,
["maxTime"] = 163.361,
["sampleCount"] = 9
},
{
["npcId"] = 60399,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 6,
["time"] = 156.1025,
["minTime"] = 147.669,
["maxTime"] = 163.952,
["sampleCount"] = 12
},
{
["npcId"] = 60400,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 10,
["time"] = 156.191,
["minTime"] = 152.061,
["maxTime"] = 166.87,
["sampleCount"] = 6
},
{
["npcId"] = 60400,
["spellId"] = 116971,
["name"] = "Arc Right",
["occurrence"] = 11,
["time"] = 157.247,
["minTime"] = 154.872,
["maxTime"] = 164.109,
["sampleCount"] = 3
},
{
["npcId"] = 60400,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 8,
["time"] = 157.715,
["minTime"] = 109.11,
["maxTime"] = 164.208,
["sampleCount"] = 12
},
{
["npcId"] = 60400,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 11,
["time"] = 157.827,
["minTime"] = 157.827,
["maxTime"] = 157.827,
["sampleCount"] = 1
},
{
["npcId"] = 60399,
["spellId"] = 116968,
["name"] = "Arc Left",
["occurrence"] = 11,
["time"] = 158.8505,
["minTime"] = 146.31,
["maxTime"] = 160.717,
["sampleCount"] = 6
},
{
["npcId"] = 60400,
["spellId"] = 116972,
["name"] = "Arc Center",
["occurrence"] = 10,
["time"] = 169.227,
["minTime"] = 146.94,
["maxTime"] = 170.269,
["sampleCount"] = 3
}
}
}
},
["collectionFingerprint"] = "085d8cb9ff3bae7b2d834faa7b402cc38f9ee53ce4758152ad860ddc83c50f6e",
["hotfix"] = {

}
} end
