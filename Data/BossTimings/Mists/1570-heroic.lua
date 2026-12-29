-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1570] = private.BossTimings[1570] or {}
private.BossTimings[1570]["heroic"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 4,
["captureDigest"] = "3fe61a7d2750025a5e4a20d7deb26593d63d336d0e3e1f3d7de2c5911b76ffdb",
["stages"] = {
[1] = {
["duration"] = 108.715,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 1,
["time"] = 7.979,
["minTime"] = 7.684,
["maxTime"] = 9.465,
["sampleCount"] = 25
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 1,
["time"] = 8.135,
["minTime"] = 2.094,
["maxTime"] = 14.941,
["sampleCount"] = 25
},
{
["npcId"] = 69078,
["spellId"] = 136521,
["name"] = "Quicksand",
["occurrence"] = 1,
["time"] = 8.31,
["minTime"] = 6.907,
["maxTime"] = 13.11,
["sampleCount"] = 25
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 2,
["time"] = 11.398,
["minTime"] = 4.932,
["maxTime"] = 18.169,
["sampleCount"] = 25
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 1,
["time"] = 11.609,
["minTime"] = 1.96,
["maxTime"] = 37.309,
["sampleCount"] = 24
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 2,
["time"] = 14.461,
["minTime"] = 14.216,
["maxTime"] = 15.931,
["sampleCount"] = 25
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 3,
["time"] = 14.674,
["minTime"] = 8.256,
["maxTime"] = 58.299,
["sampleCount"] = 25
},
{
["npcId"] = 69131,
["spellId"] = 136990,
["name"] = "Frostbite",
["occurrence"] = 1,
["time"] = 15.972,
["minTime"] = 15.634,
["maxTime"] = 17.514,
["sampleCount"] = 25
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 4,
["time"] = 19.746,
["minTime"] = 16.218,
["maxTime"] = 74.748,
["sampleCount"] = 25
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 3,
["time"] = 20.945,
["minTime"] = 20.648,
["maxTime"] = 22.416,
["sampleCount"] = 25
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 2,
["time"] = 21.366,
["minTime"] = 5.127,
["maxTime"] = 63.159,
["sampleCount"] = 24
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 5,
["time"] = 26.69,
["minTime"] = 19.483,
["maxTime"] = 77.975,
["sampleCount"] = 25
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 4,
["time"] = 27.438,
["minTime"] = 27.124,
["maxTime"] = 28.917,
["sampleCount"] = 25
},
{
["npcId"] = 69132,
["spellId"] = 137203,
["name"] = "Blessed Loa Spirit",
["occurrence"] = 1,
["time"] = 28.956,
["minTime"] = 27.388,
["maxTime"] = 32.651,
["sampleCount"] = 23
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 3,
["time"] = 28.979,
["minTime"] = 16.487,
["maxTime"] = 66.409,
["sampleCount"] = 23
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 5,
["time"] = 33.907,
["minTime"] = 33.605,
["maxTime"] = 35.4,
["sampleCount"] = 25
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 6,
["time"] = 35.719,
["minTime"] = 22.719,
["maxTime"] = 81.226,
["sampleCount"] = 25
},
{
["npcId"] = 69134,
["spellId"] = 137166,
["name"] = "Discharge",
["occurrence"] = 1,
["time"] = 40.193,
["minTime"] = 33.711,
["maxTime"] = 66.289,
["sampleCount"] = 25
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 6,
["time"] = 41.539,
["minTime"] = 40.06,
["maxTime"] = 64.407,
["sampleCount"] = 25
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 7,
["time"] = 41.739,
["minTime"] = 24.757,
["maxTime"] = 74.842,
["sampleCount"] = 22
},
{
["npcId"] = 69078,
["spellId"] = 136521,
["name"] = "Quicksand",
["occurrence"] = 2,
["time"] = 42.375,
["minTime"] = 39.001,
["maxTime"] = 47.504,
["sampleCount"] = 25
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 4,
["time"] = 44.061,
["minTime"] = 19.785,
["maxTime"] = 69.667,
["sampleCount"] = 22
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 8,
["time"] = 47.588,
["minTime"] = 32.479,
["maxTime"] = 85.965,
["sampleCount"] = 21
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 5,
["time"] = 48.91,
["minTime"] = 28.312,
["maxTime"] = 72.89,
["sampleCount"] = 21
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 9,
["time"] = 55.189,
["minTime"] = 36.07,
["maxTime"] = 95.685,
["sampleCount"] = 19
},
{
["npcId"] = 69131,
["spellId"] = 136904,
["name"] = "Frigid Assault",
["occurrence"] = 1,
["time"] = 56.66,
["minTime"] = 51.867,
["maxTime"] = 61.615,
["sampleCount"] = 25
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 4,
["time"] = 59.3945,
["minTime"] = 40.532,
["maxTime"] = 84.664,
["sampleCount"] = 8
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 7,
["time"] = 59.981,
["minTime"] = 46.581,
["maxTime"] = 70.878,
["sampleCount"] = 25
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 6,
["time"] = 60.677,
["minTime"] = 31.555,
["maxTime"] = 84.184,
["sampleCount"] = 18
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 7,
["time"] = 60.925,
["minTime"] = 34.757,
["maxTime"] = 79.42,
["sampleCount"] = 14
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 10,
["time"] = 60.9355,
["minTime"] = 38.908,
["maxTime"] = 100.376,
["sampleCount"] = 14
},
{
["npcId"] = 69131,
["spellId"] = 136917,
["name"] = "Biting Cold",
["occurrence"] = 1,
["time"] = 61.3365,
["minTime"] = 60.852,
["maxTime"] = 64.366,
["sampleCount"] = 24
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 1,
["time"] = 63.2825,
["minTime"] = 27.978,
["maxTime"] = 87.51,
["sampleCount"] = 24
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 9,
["time"] = 63.352,
["minTime"] = 49.33,
["maxTime"] = 79.712,
["sampleCount"] = 7
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 8,
["time"] = 64.954,
["minTime"] = 37.646,
["maxTime"] = 77.913,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137891,
["name"] = "Twisted Fate",
["occurrence"] = 1,
["time"] = 65.315,
["minTime"] = 34.473,
["maxTime"] = 94.011,
["sampleCount"] = 14
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 10,
["time"] = 65.8385,
["minTime"] = 63.204,
["maxTime"] = 82.948,
["sampleCount"] = 6
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 8,
["time"] = 66.449,
["minTime"] = 53.052,
["maxTime"] = 77.338,
["sampleCount"] = 25
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 3,
["time"] = 68.262,
["minTime"] = 37.718,
["maxTime"] = 84.207,
["sampleCount"] = 15
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 11,
["time"] = 68.308,
["minTime"] = 65.215,
["maxTime"] = 69.794,
["sampleCount"] = 3
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 2,
["time"] = 68.3425,
["minTime"] = 31.229,
["maxTime"] = 90.775,
["sampleCount"] = 22
},
{
["npcId"] = 69132,
["spellId"] = 137203,
["name"] = "Blessed Loa Spirit",
["occurrence"] = 2,
["time"] = 69.434,
["minTime"] = 59.989,
["maxTime"] = 84.503,
["sampleCount"] = 11
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 12,
["time"] = 70.012,
["minTime"] = 68.483,
["maxTime"] = 71.541,
["sampleCount"] = 2
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 11,
["time"] = 73.138,
["minTime"] = 42.156,
["maxTime"] = 98.782,
["sampleCount"] = 11
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 15,
["time"] = 73.307,
["minTime"] = 52.282,
["maxTime"] = 94.332,
["sampleCount"] = 2
},
{
["npcId"] = 69078,
["spellId"] = 136521,
["name"] = "Quicksand",
["occurrence"] = 3,
["time"] = 74.733,
["minTime"] = 72.934,
["maxTime"] = 80.95,
["sampleCount"] = 8
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 9,
["time"] = 75.2585,
["minTime"] = 59.531,
["maxTime"] = 83.802,
["sampleCount"] = 22
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 12,
["time"] = 75.544,
["minTime"] = 45.382,
["maxTime"] = 99.058,
["sampleCount"] = 8
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 16,
["time"] = 76.3205,
["minTime"] = 55.084,
["maxTime"] = 97.557,
["sampleCount"] = 2
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 13,
["time"] = 77.8875,
["minTime"] = 47.994,
["maxTime"] = 102.273,
["sampleCount"] = 6
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 17,
["time"] = 78.983,
["minTime"] = 57.145,
["maxTime"] = 100.821,
["sampleCount"] = 2
},
{
["npcId"] = 69078,
["spellId"] = 136894,
["name"] = "Sandstorm",
["occurrence"] = 1,
["time"] = 79.031,
["minTime"] = 30.292,
["maxTime"] = 93.839,
["sampleCount"] = 5
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 10,
["time"] = 82.437,
["minTime"] = 66.225,
["maxTime"] = 90.289,
["sampleCount"] = 19
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 13,
["time"] = 84.492,
["minTime"] = 84.492,
["maxTime"] = 84.492,
["sampleCount"] = 1
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 5,
["time"] = 84.5565,
["minTime"] = 48.855,
["maxTime"] = 87.89,
["sampleCount"] = 4
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 14,
["time"] = 87.727,
["minTime"] = 87.727,
["maxTime"] = 87.727,
["sampleCount"] = 1
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 6,
["time"] = 87.727,
["minTime"] = 87.727,
["maxTime"] = 87.727,
["sampleCount"] = 1
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 14,
["time"] = 91.093,
["minTime"] = 50.284,
["maxTime"] = 92.57,
["sampleCount"] = 3
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 11,
["time"] = 91.3925,
["minTime"] = 85.86,
["maxTime"] = 96.758,
["sampleCount"] = 14
},
{
["npcId"] = 69134,
["spellId"] = 137166,
["name"] = "Discharge",
["occurrence"] = 2,
["time"] = 95.251,
["minTime"] = 88.882,
["maxTime"] = 103.229,
["sampleCount"] = 4
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 19,
["time"] = 95.974,
["minTime"] = 95.974,
["maxTime"] = 95.974,
["sampleCount"] = 1
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 15,
["time"] = 97.44,
["minTime"] = 97.44,
["maxTime"] = 97.44,
["sampleCount"] = 1
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 18,
["time"] = 98.4,
["minTime"] = 92.744,
["maxTime"] = 104.056,
["sampleCount"] = 2
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 12,
["time"] = 98.796,
["minTime"] = 92.383,
["maxTime"] = 103.228,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 20,
["time"] = 99.177,
["minTime"] = 99.177,
["maxTime"] = 99.177,
["sampleCount"] = 1
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 13,
["time"] = 101.906,
["minTime"] = 98.823,
["maxTime"] = 106.531,
["sampleCount"] = 3
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 21,
["time"] = 102.009,
["minTime"] = 102.009,
["maxTime"] = 102.009,
["sampleCount"] = 1
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 22,
["time"] = 104.034,
["minTime"] = 104.034,
["maxTime"] = 104.034,
["sampleCount"] = 1
}
}
}
},
["collectionFingerprint"] = "40335a242c34a5cd1d8551d1594db498622312f35d8389bd6dea59c2b5469493",
["hotfix"] = {

}
} end
