-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[3178] = private.BossTimings[3178] or {}
private.BossTimings[3178]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "occurrence",
["sampleCount"] = 50,
["partition"] = 3,
["captureDigest"] = "74662543fdc05b16a8cd04cfd2cd85974799bed760f193a8c0b8d35d0dd56853",
["stages"] = {
[1] = {
["duration"] = 126.933,
["sourcePhaseID"] = 1,
["sampleCount"] = 50,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 242056,
["spellId"] = 1265131,
["name"] = "Vaelwing",
["occurrence"] = 1,
["time"] = 8.082,
["minTime"] = 3.711,
["maxTime"] = 8.599,
["sampleCount"] = 50
},
{
["npcId"] = 242056,
["spellId"] = 1264467,
["name"] = "Tail Lash",
["occurrence"] = 1,
["time"] = 8.5895,
["minTime"] = 4.23,
["maxTime"] = 9.121,
["sampleCount"] = 50
},
{
["npcId"] = 242056,
["spellId"] = 1262623,
["name"] = "Nullbeam",
["occurrence"] = 1,
["time"] = 14.8065,
["minTime"] = 10.464,
["maxTime"] = 15.337,
["sampleCount"] = 50
},
{
["npcId"] = 242056,
["spellId"] = 1262651,
["name"] = "Nullbeam",
["occurrence"] = 1,
["time"] = 14.8065,
["minTime"] = 10.464,
["maxTime"] = 15.337,
["sampleCount"] = 50
},
{
["npcId"] = 244552,
["spellId"] = 1245645,
["name"] = "Rakfang",
["occurrence"] = 1,
["time"] = 14.866,
["minTime"] = 10.085,
["maxTime"] = 15.384,
["sampleCount"] = 50
},
{
["npcId"] = 244552,
["spellId"] = 1265152,
["name"] = "Impale",
["occurrence"] = 1,
["time"] = 15.372,
["minTime"] = 10.573,
["maxTime"] = 15.9,
["sampleCount"] = 50
},
{
["npcId"] = 244552,
["spellId"] = 1280458,
["name"] = "Grappling Maw",
["occurrence"] = 1,
["time"] = 20.7805,
["minTime"] = 16.463,
["maxTime"] = 21.277,
["sampleCount"] = 50
},
{
["npcId"] = 242056,
["spellId"] = 1244221,
["name"] = "Dread Breath",
["occurrence"] = 1,
["time"] = 34.589,
["minTime"] = 30.225,
["maxTime"] = 35.157,
["sampleCount"] = 50
},
{
["npcId"] = 244552,
["spellId"] = 1244917,
["name"] = "Void Howl",
["occurrence"] = 1,
["time"] = 34.5975,
["minTime"] = 30.276,
["maxTime"] = 35.182,
["sampleCount"] = 50
},
{
["npcId"] = 242056,
["spellId"] = 1265131,
["name"] = "Vaelwing",
["occurrence"] = 2,
["time"] = 36.131,
["minTime"] = 36.063,
["maxTime"] = 36.673,
["sampleCount"] = 49
},
{
["npcId"] = 242056,
["spellId"] = 1264467,
["name"] = "Tail Lash",
["occurrence"] = 2,
["time"] = 36.636,
["minTime"] = 36.561,
["maxTime"] = 37.192,
["sampleCount"] = 49
},
{
["npcId"] = 244552,
["spellId"] = 1245645,
["name"] = "Rakfang",
["occurrence"] = 2,
["time"] = 41.0275,
["minTime"] = 39.284,
["maxTime"] = 48.314,
["sampleCount"] = 50
},
{
["npcId"] = 244552,
["spellId"] = 1265152,
["name"] = "Impale",
["occurrence"] = 2,
["time"] = 41.537,
["minTime"] = 39.777,
["maxTime"] = 48.819,
["sampleCount"] = 50
},
{
["npcId"] = 244552,
["spellId"] = 1280458,
["name"] = "Grappling Maw",
["occurrence"] = 2,
["time"] = 47.415,
["minTime"] = 47.229,
["maxTime"] = 48.012,
["sampleCount"] = 45
},
{
["npcId"] = 242056,
["spellId"] = 1244221,
["name"] = "Dread Breath",
["occurrence"] = 2,
["time"] = 55.6385,
["minTime"] = 55.582,
["maxTime"] = 55.673,
["sampleCount"] = 22
},
{
["npcId"] = 242056,
["spellId"] = 1265131,
["name"] = "Vaelwing",
["occurrence"] = 3,
["time"] = 60.717,
["minTime"] = 60.676,
["maxTime"] = 60.748,
["sampleCount"] = 18
},
{
["npcId"] = 242056,
["spellId"] = 1264467,
["name"] = "Tail Lash",
["occurrence"] = 3,
["time"] = 61.221,
["minTime"] = 61.16,
["maxTime"] = 61.268,
["sampleCount"] = 18
},
{
["npcId"] = 244552,
["spellId"] = 1245645,
["name"] = "Rakfang",
["occurrence"] = 3,
["time"] = 62.7545,
["minTime"] = 51.785,
["maxTime"] = 74.493,
["sampleCount"] = 50
},
{
["npcId"] = 244552,
["spellId"] = 1265152,
["name"] = "Impale",
["occurrence"] = 3,
["time"] = 63.5675,
["minTime"] = 52.258,
["maxTime"] = 75.002,
["sampleCount"] = 50
},
{
["npcId"] = 244552,
["spellId"] = 1245391,
["name"] = "Gloom",
["occurrence"] = 1,
["time"] = 65.1965,
["minTime"] = 56.278,
["maxTime"] = 80.683,
["sampleCount"] = 50
},
{
["npcId"] = 242056,
["spellId"] = 1262623,
["name"] = "Nullbeam",
["occurrence"] = 2,
["time"] = 67.455,
["minTime"] = 67.382,
["maxTime"] = 67.49,
["sampleCount"] = 15
},
{
["npcId"] = 242056,
["spellId"] = 1262651,
["name"] = "Nullbeam",
["occurrence"] = 2,
["time"] = 67.455,
["minTime"] = 67.382,
["maxTime"] = 67.487,
["sampleCount"] = 15
},
{
["npcId"] = 244552,
["spellId"] = 1244917,
["name"] = "Void Howl",
["occurrence"] = 2,
["time"] = 67.777,
["minTime"] = 44.271,
["maxTime"] = 90.09,
["sampleCount"] = 50
},
{
["npcId"] = 244552,
["spellId"] = 1280458,
["name"] = "Grappling Maw",
["occurrence"] = 3,
["time"] = 73.607,
["minTime"] = 73.397,
["maxTime"] = 73.744,
["sampleCount"] = 15
},
{
["npcId"] = 244552,
["spellId"] = 1245645,
["name"] = "Rakfang",
["occurrence"] = 4,
["time"] = 75.562,
["minTime"] = 64.605,
["maxTime"] = 93.867,
["sampleCount"] = 49
},
{
["npcId"] = 244552,
["spellId"] = 1265152,
["name"] = "Impale",
["occurrence"] = 4,
["time"] = 77.994,
["minTime"] = 65.1,
["maxTime"] = 94.374,
["sampleCount"] = 49
},
{
["npcId"] = 242056,
["spellId"] = 1244221,
["name"] = "Dread Breath",
["occurrence"] = 3,
["time"] = 80.945,
["minTime"] = 80.884,
["maxTime"] = 80.997,
["sampleCount"] = 12
},
{
["npcId"] = 244552,
["spellId"] = 1244917,
["name"] = "Void Howl",
["occurrence"] = 3,
["time"] = 85.94,
["minTime"] = 64.763,
["maxTime"] = 122.909,
["sampleCount"] = 39
},
{
["npcId"] = 242056,
["spellId"] = 1265131,
["name"] = "Vaelwing",
["occurrence"] = 4,
["time"] = 87.0365,
["minTime"] = 86.996,
["maxTime"] = 87.106,
["sampleCount"] = 12
},
{
["npcId"] = 242056,
["spellId"] = 1264467,
["name"] = "Tail Lash",
["occurrence"] = 4,
["time"] = 87.5385,
["minTime"] = 87.496,
["maxTime"] = 87.576,
["sampleCount"] = 12
},
{
["npcId"] = 244552,
["spellId"] = 1245645,
["name"] = "Rakfang",
["occurrence"] = 5,
["time"] = 87.944,
["minTime"] = 76.806,
["maxTime"] = 117.936,
["sampleCount"] = 39
},
{
["npcId"] = 244552,
["spellId"] = 1265152,
["name"] = "Impale",
["occurrence"] = 5,
["time"] = 89.429,
["minTime"] = 77.306,
["maxTime"] = 118.435,
["sampleCount"] = 39
},
{
["npcId"] = 242056,
["spellId"] = 1244221,
["name"] = "Dread Breath",
["occurrence"] = 4,
["time"] = 97.748,
["minTime"] = 97.736,
["maxTime"] = 97.798,
["sampleCount"] = 11
},
{
["npcId"] = 244552,
["spellId"] = 1245645,
["name"] = "Rakfang",
["occurrence"] = 6,
["time"] = 98.07,
["minTime"] = 89.289,
["maxTime"] = 112.589,
["sampleCount"] = 37
},
{
["npcId"] = 244552,
["spellId"] = 1265152,
["name"] = "Impale",
["occurrence"] = 6,
["time"] = 98.8845,
["minTime"] = 89.785,
["maxTime"] = 116.727,
["sampleCount"] = 30
},
{
["npcId"] = 244552,
["spellId"] = 1280458,
["name"] = "Grappling Maw",
["occurrence"] = 4,
["time"] = 99.872,
["minTime"] = 99.67,
["maxTime"] = 100.16,
["sampleCount"] = 11
},
{
["npcId"] = 244552,
["spellId"] = 1245391,
["name"] = "Gloom",
["occurrence"] = 2,
["time"] = 100.569,
["minTime"] = 81.304,
["maxTime"] = 105.684,
["sampleCount"] = 37
},
{
["npcId"] = 244552,
["spellId"] = 1244917,
["name"] = "Void Howl",
["occurrence"] = 4,
["time"] = 105.816,
["minTime"] = 85.288,
["maxTime"] = 116.701,
["sampleCount"] = 33
},
{
["npcId"] = 244552,
["spellId"] = 1245645,
["name"] = "Rakfang",
["occurrence"] = 7,
["time"] = 110.167,
["minTime"] = 101.774,
["maxTime"] = 120.739,
["sampleCount"] = 31
},
{
["npcId"] = 244552,
["spellId"] = 1245391,
["name"] = "Gloom",
["occurrence"] = 3,
["time"] = 110.4115,
["minTime"] = 106.978,
["maxTime"] = 121.278,
["sampleCount"] = 6
},
{
["npcId"] = 244552,
["spellId"] = 1265152,
["name"] = "Impale",
["occurrence"] = 7,
["time"] = 110.928,
["minTime"] = 102.261,
["maxTime"] = 121.047,
["sampleCount"] = 25
},
{
["npcId"] = 242056,
["spellId"] = 1265131,
["name"] = "Vaelwing",
["occurrence"] = 5,
["time"] = 113.717,
["minTime"] = 113.717,
["maxTime"] = 113.717,
["sampleCount"] = 1
},
{
["npcId"] = 242056,
["spellId"] = 1264467,
["name"] = "Tail Lash",
["occurrence"] = 5,
["time"] = 114.247,
["minTime"] = 114.247,
["maxTime"] = 114.247,
["sampleCount"] = 1
},
{
["npcId"] = 242056,
["spellId"] = 1262623,
["name"] = "Nullbeam",
["occurrence"] = 3,
["time"] = 118.242,
["minTime"] = 118.242,
["maxTime"] = 118.242,
["sampleCount"] = 1
},
{
["npcId"] = 242056,
["spellId"] = 1262651,
["name"] = "Nullbeam",
["occurrence"] = 3,
["time"] = 118.242,
["minTime"] = 118.242,
["maxTime"] = 118.242,
["sampleCount"] = 1
},
{
["npcId"] = 242056,
["spellId"] = 1244221,
["name"] = "Dread Breath",
["occurrence"] = 5,
["time"] = 118.781,
["minTime"] = 118.768,
["maxTime"] = 118.782,
["sampleCount"] = 3
},
{
["npcId"] = 244552,
["spellId"] = 1245645,
["name"] = "Rakfang",
["occurrence"] = 8,
["time"] = 121.144,
["minTime"] = 116.741,
["maxTime"] = 123.503,
["sampleCount"] = 10
},
{
["npcId"] = 244552,
["spellId"] = 1265152,
["name"] = "Impale",
["occurrence"] = 8,
["time"] = 121.6505,
["minTime"] = 117.246,
["maxTime"] = 124.018,
["sampleCount"] = 6
}
}
}
},
["collectionFingerprint"] = "2cfc094d2786f077ba8508b6cd0c68749cca863e2b67b3850e19849554009b15",
["hotfix"] = {

}
} end
