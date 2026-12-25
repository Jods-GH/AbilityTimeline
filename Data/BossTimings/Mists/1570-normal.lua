-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1570] = private.BossTimings[1570] or {}
private.BossTimings[1570]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 10,
["partition"] = 4,
["captureDigest"] = "77b6f2143f67fd65fcf8d5c2eeda72cbf3aca6c854739af313ebc938115c5596",
["stages"] = {
[1] = {
["duration"] = 162.128,
["sourcePhaseID"] = 1,
["sampleCount"] = 10,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 1,
["time"] = 7.785,
["minTime"] = 2.782,
["maxTime"] = 13.134,
["sampleCount"] = 10
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 1,
["time"] = 8.1465,
["minTime"] = 7.931,
["maxTime"] = 9.395,
["sampleCount"] = 10
},
{
["npcId"] = 69078,
["spellId"] = 136521,
["name"] = "Quicksand",
["occurrence"] = 1,
["time"] = 8.3965,
["minTime"] = 7.089,
["maxTime"] = 13.019,
["sampleCount"] = 10
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 1,
["time"] = 11.5965,
["minTime"] = 1.863,
["maxTime"] = 22.977,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 2,
["time"] = 11.6265,
["minTime"] = 6.508,
["maxTime"] = 16.31,
["sampleCount"] = 10
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 2,
["time"] = 14.5075,
["minTime"] = 14.339,
["maxTime"] = 15.861,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 3,
["time"] = 14.893,
["minTime"] = 9.737,
["maxTime"] = 23.44,
["sampleCount"] = 10
},
{
["npcId"] = 69131,
["spellId"] = 136990,
["name"] = "Frostbite",
["occurrence"] = 1,
["time"] = 15.9705,
["minTime"] = 15.642,
["maxTime"] = 17.372,
["sampleCount"] = 10
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 3,
["time"] = 16.312,
["minTime"] = 14.896,
["maxTime"] = 38.913,
["sampleCount"] = 5
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 4,
["time"] = 18.799,
["minTime"] = 12.98,
["maxTime"] = 26.651,
["sampleCount"] = 10
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 2,
["time"] = 20.23,
["minTime"] = 11.693,
["maxTime"] = 35.7,
["sampleCount"] = 9
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 3,
["time"] = 21.001,
["minTime"] = 20.81,
["maxTime"] = 22.365,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 5,
["time"] = 22.042,
["minTime"] = 16.24,
["maxTime"] = 37.432,
["sampleCount"] = 10
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 4,
["time"] = 27.4825,
["minTime"] = 27.297,
["maxTime"] = 28.847,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 6,
["time"] = 28.678,
["minTime"] = 19.468,
["maxTime"] = 41.241,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137203,
["name"] = "Blessed Loa Spirit",
["occurrence"] = 1,
["time"] = 29.3435,
["minTime"] = 27.519,
["maxTime"] = 34.199,
["sampleCount"] = 10
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 5,
["time"] = 33.956,
["minTime"] = 33.798,
["maxTime"] = 35.317,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 7,
["time"] = 36.7435,
["minTime"] = 22.708,
["maxTime"] = 51.961,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 8,
["time"] = 39.22,
["minTime"] = 25.957,
["maxTime"] = 92.499,
["sampleCount"] = 9
},
{
["npcId"] = 69134,
["spellId"] = 137149,
["name"] = "Overload",
["occurrence"] = 1,
["time"] = 40.671,
["minTime"] = 33.8,
["maxTime"] = 80.568,
["sampleCount"] = 10
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 6,
["time"] = 41.2905,
["minTime"] = 40.336,
["maxTime"] = 66.293,
["sampleCount"] = 10
},
{
["npcId"] = 69078,
["spellId"] = 136521,
["name"] = "Quicksand",
["occurrence"] = 2,
["time"] = 42.387,
["minTime"] = 42.111,
["maxTime"] = 46.995,
["sampleCount"] = 7
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 9,
["time"] = 43.2235,
["minTime"] = 32.434,
["maxTime"] = 95.744,
["sampleCount"] = 8
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 4,
["time"] = 43.763,
["minTime"] = 18.144,
["maxTime"] = 45.524,
["sampleCount"] = 5
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 10,
["time"] = 47.293,
["minTime"] = 35.685,
["maxTime"] = 71.34,
["sampleCount"] = 7
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 5,
["time"] = 48.568,
["minTime"] = 21.399,
["maxTime"] = 61.651,
["sampleCount"] = 5
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 6,
["time"] = 50.361,
["minTime"] = 31.097,
["maxTime"] = 64.904,
["sampleCount"] = 4
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 12,
["time"] = 53.76,
["minTime"] = 46.924,
["maxTime"] = 116.697,
["sampleCount"] = 5
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 7,
["time"] = 55.052,
["minTime"] = 40.795,
["maxTime"] = 68.132,
["sampleCount"] = 3
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 14,
["time"] = 58.523,
["minTime"] = 58.252,
["maxTime"] = 92.525,
["sampleCount"] = 3
},
{
["npcId"] = 69131,
["spellId"] = 136904,
["name"] = "Frigid Assault",
["occurrence"] = 1,
["time"] = 59.338,
["minTime"] = 33.996,
["maxTime"] = 63.879,
["sampleCount"] = 10
},
{
["npcId"] = 69131,
["spellId"] = 136917,
["name"] = "Biting Cold",
["occurrence"] = 1,
["time"] = 61.322,
["minTime"] = 60.986,
["maxTime"] = 64.615,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137203,
["name"] = "Blessed Loa Spirit",
["occurrence"] = 2,
["time"] = 63.442,
["minTime"] = 60.106,
["maxTime"] = 102.042,
["sampleCount"] = 9
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 7,
["time"] = 66.5025,
["minTime"] = 46.802,
["maxTime"] = 72.788,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 13,
["time"] = 66.676,
["minTime"] = 55.032,
["maxTime"] = 131.192,
["sampleCount"] = 5
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 2,
["time"] = 69.776,
["minTime"] = 64.77,
["maxTime"] = 106.973,
["sampleCount"] = 5
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 15,
["time"] = 70.541,
["minTime"] = 69.856,
["maxTime"] = 71.226,
["sampleCount"] = 2
},
{
["npcId"] = 69078,
["spellId"] = 136189,
["name"] = "Sand Bolt",
["occurrence"] = 8,
["time"] = 71.226,
["minTime"] = 47.268,
["maxTime"] = 71.376,
["sampleCount"] = 3
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 11,
["time"] = 71.242,
["minTime"] = 43.705,
["maxTime"] = 97.495,
["sampleCount"] = 7
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 16,
["time"] = 73.78,
["minTime"] = 73.094,
["maxTime"] = 74.466,
["sampleCount"] = 2
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 1,
["time"] = 73.8645,
["minTime"] = 38.928,
["maxTime"] = 105.252,
["sampleCount"] = 8
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 8,
["time"] = 74.448,
["minTime"] = 54.636,
["maxTime"] = 87.81,
["sampleCount"] = 10
},
{
["npcId"] = 69078,
["spellId"] = 136521,
["name"] = "Quicksand",
["occurrence"] = 3,
["time"] = 74.553,
["minTime"] = 74.467,
["maxTime"] = 74.639,
["sampleCount"] = 2
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 4,
["time"] = 76.257,
["minTime"] = 76.257,
["maxTime"] = 76.257,
["sampleCount"] = 1
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 3,
["time"] = 77.925,
["minTime"] = 73.004,
["maxTime"] = 82.846,
["sampleCount"] = 2
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 5,
["time"] = 79.486,
["minTime"] = 79.486,
["maxTime"] = 79.486,
["sampleCount"] = 1
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 6,
["time"] = 82.757,
["minTime"] = 82.757,
["maxTime"] = 82.757,
["sampleCount"] = 1
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 9,
["time"] = 83.144,
["minTime"] = 61.155,
["maxTime"] = 94.291,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 7,
["time"] = 85.974,
["minTime"] = 85.974,
["maxTime"] = 85.974,
["sampleCount"] = 1
},
{
["npcId"] = 69134,
["spellId"] = 137149,
["name"] = "Overload",
["occurrence"] = 2,
["time"] = 86.018,
["minTime"] = 66.75,
["maxTime"] = 106.497,
["sampleCount"] = 9
},
{
["npcId"] = 69132,
["spellId"] = 137347,
["name"] = "Wrath of the Loa",
["occurrence"] = 8,
["time"] = 89.248,
["minTime"] = 89.248,
["maxTime"] = 89.248,
["sampleCount"] = 1
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 10,
["time"] = 90.524,
["minTime"] = 67.625,
["maxTime"] = 100.764,
["sampleCount"] = 10
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 17,
["time"] = 94.005,
["minTime"] = 77.7,
["maxTime"] = 110.31,
["sampleCount"] = 2
},
{
["npcId"] = 69132,
["spellId"] = 137350,
["name"] = "Shadowed Loa Spirit",
["occurrence"] = 1,
["time"] = 96.8295,
["minTime"] = 61.581,
["maxTime"] = 103.752,
["sampleCount"] = 6
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 11,
["time"] = 97.12,
["minTime"] = 74.11,
["maxTime"] = 107.233,
["sampleCount"] = 9
},
{
["npcId"] = 69131,
["spellId"] = 136904,
["name"] = "Frigid Assault",
["occurrence"] = 2,
["time"] = 97.351,
["minTime"] = 97.143,
["maxTime"] = 124.793,
["sampleCount"] = 3
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 18,
["time"] = 103.732,
["minTime"] = 87.433,
["maxTime"] = 120.031,
["sampleCount"] = 2
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 12,
["time"] = 104.324,
["minTime"] = 80.567,
["maxTime"] = 113.718,
["sampleCount"] = 8
},
{
["npcId"] = 69131,
["spellId"] = 136917,
["name"] = "Biting Cold",
["occurrence"] = 2,
["time"] = 109.78,
["minTime"] = 107.982,
["maxTime"] = 111.56,
["sampleCount"] = 4
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 13,
["time"] = 114.771,
["minTime"] = 106.497,
["maxTime"] = 120.196,
["sampleCount"] = 5
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 14,
["time"] = 122.675,
["minTime"] = 116.315,
["maxTime"] = 132.414,
["sampleCount"] = 5
},
{
["npcId"] = 69134,
["spellId"] = 137149,
["name"] = "Overload",
["occurrence"] = 3,
["time"] = 122.775,
["minTime"] = 121.233,
["maxTime"] = 126.692,
["sampleCount"] = 3
},
{
["npcId"] = 69132,
["spellId"] = 137344,
["name"] = "Wrath of the Loa",
["occurrence"] = 19,
["time"] = 123.252,
["minTime"] = 123.252,
["maxTime"] = 123.252,
["sampleCount"] = 1
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 15,
["time"] = 129.164,
["minTime"] = 122.774,
["maxTime"] = 138.863,
["sampleCount"] = 3
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 16,
["time"] = 135.618,
["minTime"] = 135.618,
["maxTime"] = 135.618,
["sampleCount"] = 1
},
{
["npcId"] = 69132,
["spellId"] = 137203,
["name"] = "Blessed Loa Spirit",
["occurrence"] = 3,
["time"] = 136.095,
["minTime"] = 136.095,
["maxTime"] = 136.095,
["sampleCount"] = 1
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 17,
["time"] = 142.097,
["minTime"] = 142.097,
["maxTime"] = 142.097,
["sampleCount"] = 1
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 18,
["time"] = 148.56,
["minTime"] = 148.56,
["maxTime"] = 148.56,
["sampleCount"] = 1
},
{
["npcId"] = 69131,
["spellId"] = 136990,
["name"] = "Frostbite",
["occurrence"] = 2,
["time"] = 154.933,
["minTime"] = 154.933,
["maxTime"] = 154.933,
["sampleCount"] = 1
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 19,
["time"] = 155.04,
["minTime"] = 155.04,
["maxTime"] = 155.04,
["sampleCount"] = 1
},
{
["npcId"] = 69134,
["spellId"] = 137122,
["name"] = "Reckless Charge",
["occurrence"] = 20,
["time"] = 161.519,
["minTime"] = 161.519,
["maxTime"] = 161.519,
["sampleCount"] = 1
}
}
}
},
["collectionFingerprint"] = "c2609fd698b0b9b466e578d7a9713d8207d12ca5600738f7cfea5d52893c7c99",
["hotfix"] = {

}
} end
