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
["sampleCount"] = 10,
["partition"] = 4,
["captureDigest"] = "0bf314b6721cf9839ca2efa7cdc08663874c36147078bf7ed76710d2e1073049",
["stages"] = {
[1] = {
["duration"] = 89.855,
["sourcePhaseID"] = 1,
["sampleCount"] = 10,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 1,
["time"] = 8.0735,
["minTime"] = 7.774,
["maxTime"] = 9.465,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 1,
["time"] = 8.184,
["minTime"] = 5.787,
["maxTime"] = 14.904,
["sampleCount"] = 10
},
{
["npcId"] = 69078,
["spellId"] = 136521,
["name"] = "Quicksand",
["occurrence"] = 1,
["time"] = 8.327,
["minTime"] = 7.202,
["maxTime"] = 9.837,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 2,
["time"] = 11.4205,
["minTime"] = 8.359,
["maxTime"] = 18.107,
["sampleCount"] = 10
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 1,
["time"] = 11.664,
["minTime"] = 6.596,
["maxTime"] = 18.106,
["sampleCount"] = 9
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 2,
["time"] = 14.4975,
["minTime"] = 14.216,
["maxTime"] = 15.931,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 3,
["time"] = 14.882,
["minTime"] = 13.007,
["maxTime"] = 58.299,
["sampleCount"] = 10
},
{
["npcId"] = 69131,
["spellId"] = 136990,
["name"] = "Frostbite",
["occurrence"] = 1,
["time"] = 15.9995,
["minTime"] = 15.634,
["maxTime"] = 17.456,
["sampleCount"] = 10
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 3,
["time"] = 20.9455,
["minTime"] = 20.687,
["maxTime"] = 22.416,
["sampleCount"] = 10
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 2,
["time"] = 21.33,
["minTime"] = 13.088,
["maxTime"] = 37.29,
["sampleCount"] = 9
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 4,
["time"] = 21.9195,
["minTime"] = 16.218,
["maxTime"] = 61.53,
["sampleCount"] = 10
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 4,
["time"] = 27.47,
["minTime"] = 27.15,
["maxTime"] = 28.917,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137203,
["name"] = "Blessed Loa Spirit",
["occurrence"] = 1,
["time"] = 27.8155,
["minTime"] = 27.388,
["maxTime"] = 32.651,
["sampleCount"] = 8
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 5,
["time"] = 28.0175,
["minTime"] = 19.485,
["maxTime"] = 64.774,
["sampleCount"] = 10
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 3,
["time"] = 28.979,
["minTime"] = 16.537,
["maxTime"] = 50.405,
["sampleCount"] = 9
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 5,
["time"] = 33.9145,
["minTime"] = 33.66,
["maxTime"] = 35.4,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 1,
["time"] = 37.535,
["minTime"] = 27.978,
["maxTime"] = 68.66,
["sampleCount"] = 9
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 6,
["time"] = 40.1635,
["minTime"] = 22.719,
["maxTime"] = 68.003,
["sampleCount"] = 10
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 4,
["time"] = 41.721,
["minTime"] = 19.785,
["maxTime"] = 65,
["sampleCount"] = 8
},
{
["npcId"] = 69078,
["spellId"] = 136521,
["name"] = "Quicksand",
["occurrence"] = 2,
["time"] = 42.3795,
["minTime"] = 40.508,
["maxTime"] = 45.171,
["sampleCount"] = 10
},
{
["npcId"] = 69134,
["spellId"] = 137166,
["name"] = "Discharge",
["occurrence"] = 1,
["time"] = 43.842,
["minTime"] = 33.816,
["maxTime"] = 61.353,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 3,
["time"] = 45.335,
["minTime"] = 37.718,
["maxTime"] = 75.163,
["sampleCount"] = 7
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 4,
["time"] = 46.375,
["minTime"] = 40.532,
["maxTime"] = 71.511,
["sampleCount"] = 3
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 5,
["time"] = 46.382,
["minTime"] = 28.312,
["maxTime"] = 68.19,
["sampleCount"] = 8
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 6,
["time"] = 46.409,
["minTime"] = 40.118,
["maxTime"] = 56.533,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 9,
["time"] = 51.357,
["minTime"] = 44.002,
["maxTime"] = 81.149,
["sampleCount"] = 6
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 2,
["time"] = 52.7345,
["minTime"] = 31.229,
["maxTime"] = 71.895,
["sampleCount"] = 8
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 7,
["time"] = 52.8915,
["minTime"] = 46.581,
["maxTime"] = 63.009,
["sampleCount"] = 10
},
{
["npcId"] = 69131,
["spellId"] = 136904,
["name"] = "Frigid Assault",
["occurrence"] = 1,
["time"] = 53.9385,
["minTime"] = 51.867,
["maxTime"] = 56.843,
["sampleCount"] = 10
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 6,
["time"] = 56.843,
["minTime"] = 31.555,
["maxTime"] = 71.451,
["sampleCount"] = 7
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 8,
["time"] = 56.9015,
["minTime"] = 40.768,
["maxTime"] = 84.574,
["sampleCount"] = 8
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 7,
["time"] = 58.472,
["minTime"] = 34.757,
["maxTime"] = 73.609,
["sampleCount"] = 6
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 10,
["time"] = 58.885,
["minTime"] = 47.245,
["maxTime"] = 78.388,
["sampleCount"] = 4
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 8,
["time"] = 59.1735,
["minTime"] = 53.052,
["maxTime"] = 69.471,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137891,
["name"] = "Twisted Fate",
["occurrence"] = 1,
["time"] = 60.186,
["minTime"] = 34.473,
["maxTime"] = 65.416,
["sampleCount"] = 6
},
{
["npcId"] = 69131,
["spellId"] = 136917,
["name"] = "Biting Cold",
["occurrence"] = 1,
["time"] = 61.365,
["minTime"] = 60.852,
["maxTime"] = 62.852,
["sampleCount"] = 9
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 7,
["time"] = 62.986,
["minTime"] = 24.757,
["maxTime"] = 74.842,
["sampleCount"] = 9
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 9,
["time"] = 63.352,
["minTime"] = 49.33,
["maxTime"] = 79.712,
["sampleCount"] = 3
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 10,
["time"] = 66.602,
["minTime"] = 63.503,
["maxTime"] = 82.948,
["sampleCount"] = 3
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 8,
["time"] = 66.6535,
["minTime"] = 37.646,
["maxTime"] = 77.913,
["sampleCount"] = 4
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 11,
["time"] = 68.48,
["minTime"] = 55.306,
["maxTime"] = 81.654,
["sampleCount"] = 2
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 11,
["time"] = 69.794,
["minTime"] = 69.794,
["maxTime"] = 69.794,
["sampleCount"] = 1
},
{
["npcId"] = 69132,
["spellId"] = 137203,
["name"] = "Blessed Loa Spirit",
["occurrence"] = 2,
["time"] = 69.894,
["minTime"] = 69.434,
["maxTime"] = 74.684,
["sampleCount"] = 3
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 9,
["time"] = 72.833,
["minTime"] = 59.531,
["maxTime"] = 76.032,
["sampleCount"] = 7
},
{
["npcId"] = 69078,
["spellId"] = 136521,
["name"] = "Quicksand",
["occurrence"] = 3,
["time"] = 76.295,
["minTime"] = 74.692,
["maxTime"] = 76.465,
["sampleCount"] = 3
},
{
["npcId"] = 69078,
["spellId"] = 136894,
["name"] = "Sandstorm",
["occurrence"] = 1,
["time"] = 79.031,
["minTime"] = 52.064,
["maxTime"] = 80.656,
["sampleCount"] = 3
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 10,
["time"] = 80.2935,
["minTime"] = 77.525,
["maxTime"] = 82.437,
["sampleCount"] = 4
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 12,
["time"] = 81.251,
["minTime"] = 81.251,
["maxTime"] = 81.251,
["sampleCount"] = 1
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 13,
["time"] = 84.424,
["minTime"] = 84.424,
["maxTime"] = 84.424,
["sampleCount"] = 1
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 11,
["time"] = 88.88,
["minTime"] = 88.88,
["maxTime"] = 88.88,
["sampleCount"] = 1
},
{
["npcId"] = 69134,
["spellId"] = 137166,
["name"] = "Discharge",
["occurrence"] = 2,
["time"] = 88.882,
["minTime"] = 88.882,
["maxTime"] = 88.882,
["sampleCount"] = 1
}
}
}
},
["collectionFingerprint"] = "40335a242c34a5cd1d8551d1594db498622312f35d8389bd6dea59c2b5469493",
["hotfix"] = {

}
} end
