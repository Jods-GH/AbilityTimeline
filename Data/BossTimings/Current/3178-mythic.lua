-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[3178] = private.BossTimings[3178] or {}
private.BossTimings[3178]["mythic"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 64,
["partition"] = 3,
["captureDigest"] = "8af482f091ead256be8456eef0f722ea7d94bc43f4fa8e480046b3bcbf6ffb3a",
["stages"] = {
[1] = {
["duration"] = 251.804,
["sourcePhaseID"] = 1,
["sampleCount"] = 64,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 242056,
["spellId"] = 1244221,
["name"] = "Dread Breath",
["occurrence"] = 1,
["time"] = 11.27,
["minTime"] = 11.201,
["maxTime"] = 11.663,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1265131,
["name"] = "Vaelwing",
["occurrence"] = 1,
["time"] = 13.289,
["minTime"] = 13.202,
["maxTime"] = 13.687,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1264467,
["name"] = "Tail Lash",
["occurrence"] = 1,
["time"] = 13.7885,
["minTime"] = 13.709,
["maxTime"] = 14.194,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1245391,
["name"] = "Gloom",
["occurrence"] = 1,
["time"] = 14.269,
["minTime"] = 14.211,
["maxTime"] = 14.652,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1245645,
["name"] = "Rakfang",
["occurrence"] = 1,
["time"] = 17.7785,
["minTime"] = 17.726,
["maxTime"] = 18.177,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1265152,
["name"] = "Impale",
["occurrence"] = 1,
["time"] = 18.285,
["minTime"] = 18.217,
["maxTime"] = 18.683,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1262623,
["name"] = "Nullbeam",
["occurrence"] = 1,
["time"] = 34.263,
["minTime"] = 34.182,
["maxTime"] = 34.656,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1262651,
["name"] = "Nullbeam",
["occurrence"] = 1,
["time"] = 34.263,
["minTime"] = 34.182,
["maxTime"] = 34.656,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1244917,
["name"] = "Void Howl",
["occurrence"] = 1,
["time"] = 37.7655,
["minTime"] = 37.685,
["maxTime"] = 38.146,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1265131,
["name"] = "Vaelwing",
["occurrence"] = 2,
["time"] = 40.7915,
["minTime"] = 40.699,
["maxTime"] = 41.176,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1264467,
["name"] = "Tail Lash",
["occurrence"] = 2,
["time"] = 41.298,
["minTime"] = 41.205,
["maxTime"] = 41.679,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1245645,
["name"] = "Rakfang",
["occurrence"] = 2,
["time"] = 42.7825,
["minTime"] = 42.693,
["maxTime"] = 43.16,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1265152,
["name"] = "Impale",
["occurrence"] = 2,
["time"] = 43.3,
["minTime"] = 43.205,
["maxTime"] = 43.659,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1265131,
["name"] = "Vaelwing",
["occurrence"] = 3,
["time"] = 57.756,
["minTime"] = 57.699,
["maxTime"] = 58.124,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1264467,
["name"] = "Tail Lash",
["occurrence"] = 3,
["time"] = 58.26,
["minTime"] = 58.194,
["maxTime"] = 58.624,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1245391,
["name"] = "Gloom",
["occurrence"] = 2,
["time"] = 64.267,
["minTime"] = 64.214,
["maxTime"] = 64.633,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1245645,
["name"] = "Rakfang",
["occurrence"] = 3,
["time"] = 67.7795,
["minTime"] = 67.718,
["maxTime"] = 68.151,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1265152,
["name"] = "Impale",
["occurrence"] = 3,
["time"] = 68.2875,
["minTime"] = 68.21,
["maxTime"] = 68.647,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1244221,
["name"] = "Dread Breath",
["occurrence"] = 2,
["time"] = 76.264,
["minTime"] = 76.186,
["maxTime"] = 76.668,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1244917,
["name"] = "Void Howl",
["occurrence"] = 2,
["time"] = 77.7635,
["minTime"] = 77.688,
["maxTime"] = 78.138,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1262623,
["name"] = "Nullbeam",
["occurrence"] = 2,
["time"] = 84.2685,
["minTime"] = 84.2,
["maxTime"] = 84.631,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1262651,
["name"] = "Nullbeam",
["occurrence"] = 2,
["time"] = 84.2685,
["minTime"] = 84.2,
["maxTime"] = 84.631,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1245645,
["name"] = "Rakfang",
["occurrence"] = 4,
["time"] = 88.762,
["minTime"] = 88.687,
["maxTime"] = 89.142,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1265152,
["name"] = "Impale",
["occurrence"] = 4,
["time"] = 89.2715,
["minTime"] = 89.198,
["maxTime"] = 89.641,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1265131,
["name"] = "Vaelwing",
["occurrence"] = 4,
["time"] = 90.78,
["minTime"] = 90.695,
["maxTime"] = 91.151,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1264467,
["name"] = "Tail Lash",
["occurrence"] = 4,
["time"] = 91.291,
["minTime"] = 91.208,
["maxTime"] = 91.649,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1265131,
["name"] = "Vaelwing",
["occurrence"] = 5,
["time"] = 107.758,
["minTime"] = 107.693,
["maxTime"] = 108.133,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1264467,
["name"] = "Tail Lash",
["occurrence"] = 5,
["time"] = 108.2645,
["minTime"] = 108.225,
["maxTime"] = 108.636,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1245391,
["name"] = "Gloom",
["occurrence"] = 3,
["time"] = 114.259,
["minTime"] = 114.202,
["maxTime"] = 114.625,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1245645,
["name"] = "Rakfang",
["occurrence"] = 5,
["time"] = 117.776,
["minTime"] = 117.71,
["maxTime"] = 118.155,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1265152,
["name"] = "Impale",
["occurrence"] = 5,
["time"] = 118.2845,
["minTime"] = 118.209,
["maxTime"] = 118.677,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1249748,
["name"] = "Midnight Flames",
["occurrence"] = 1,
["time"] = 133.294,
["minTime"] = 133.217,
["maxTime"] = 133.647,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1249748,
["name"] = "Midnight Flames",
["occurrence"] = 1,
["time"] = 133.295,
["minTime"] = 133.217,
["maxTime"] = 133.647,
["sampleCount"] = 64
},
{
["npcId"] = 244552,
["spellId"] = 1244917,
["name"] = "Void Howl",
["occurrence"] = 3,
["time"] = 170.516,
["minTime"] = 168.82,
["maxTime"] = 170.839,
["sampleCount"] = 64
},
{
["npcId"] = 242056,
["spellId"] = 1262623,
["name"] = "Nullbeam",
["occurrence"] = 3,
["time"] = 181.978,
["minTime"] = 180.274,
["maxTime"] = 182.304,
["sampleCount"] = 63
},
{
["npcId"] = 242056,
["spellId"] = 1262651,
["name"] = "Nullbeam",
["occurrence"] = 3,
["time"] = 181.978,
["minTime"] = 180.274,
["maxTime"] = 182.304,
["sampleCount"] = 63
},
{
["npcId"] = 244552,
["spellId"] = 1245645,
["name"] = "Rakfang",
["occurrence"] = 6,
["time"] = 186.48,
["minTime"] = 184.777,
["maxTime"] = 186.806,
["sampleCount"] = 63
},
{
["npcId"] = 244552,
["spellId"] = 1265152,
["name"] = "Impale",
["occurrence"] = 6,
["time"] = 186.989,
["minTime"] = 185.279,
["maxTime"] = 187.31,
["sampleCount"] = 63
},
{
["npcId"] = 242056,
["spellId"] = 1265131,
["name"] = "Vaelwing",
["occurrence"] = 6,
["time"] = 188.496,
["minTime"] = 186.803,
["maxTime"] = 188.833,
["sampleCount"] = 63
},
{
["npcId"] = 242056,
["spellId"] = 1264467,
["name"] = "Tail Lash",
["occurrence"] = 6,
["time"] = 189.004,
["minTime"] = 187.302,
["maxTime"] = 189.341,
["sampleCount"] = 63
},
{
["npcId"] = 242056,
["spellId"] = 1244221,
["name"] = "Dread Breath",
["occurrence"] = 3,
["time"] = 197.0295,
["minTime"] = 195.306,
["maxTime"] = 197.39,
["sampleCount"] = 62
},
{
["npcId"] = 242056,
["spellId"] = 1265131,
["name"] = "Vaelwing",
["occurrence"] = 7,
["time"] = 205.484,
["minTime"] = 203.785,
["maxTime"] = 205.797,
["sampleCount"] = 59
},
{
["npcId"] = 244552,
["spellId"] = 1244917,
["name"] = "Void Howl",
["occurrence"] = 4,
["time"] = 205.4855,
["minTime"] = 203.806,
["maxTime"] = 205.83,
["sampleCount"] = 60
},
{
["npcId"] = 242056,
["spellId"] = 1264467,
["name"] = "Tail Lash",
["occurrence"] = 7,
["time"] = 205.995,
["minTime"] = 204.296,
["maxTime"] = 206.308,
["sampleCount"] = 59
},
{
["npcId"] = 244552,
["spellId"] = 1245391,
["name"] = "Gloom",
["occurrence"] = 4,
["time"] = 213.0005,
["minTime"] = 211.325,
["maxTime"] = 213.356,
["sampleCount"] = 58
},
{
["npcId"] = 244552,
["spellId"] = 1245645,
["name"] = "Rakfang",
["occurrence"] = 7,
["time"] = 216.521,
["minTime"] = 214.844,
["maxTime"] = 216.869,
["sampleCount"] = 57
},
{
["npcId"] = 244552,
["spellId"] = 1265152,
["name"] = "Impale",
["occurrence"] = 7,
["time"] = 217.028,
["minTime"] = 215.351,
["maxTime"] = 217.38,
["sampleCount"] = 56
},
{
["npcId"] = 242056,
["spellId"] = 1262623,
["name"] = "Nullbeam",
["occurrence"] = 4,
["time"] = 231.972,
["minTime"] = 230.286,
["maxTime"] = 232.301,
["sampleCount"] = 49
},
{
["npcId"] = 242056,
["spellId"] = 1262651,
["name"] = "Nullbeam",
["occurrence"] = 4,
["time"] = 231.972,
["minTime"] = 230.286,
["maxTime"] = 232.301,
["sampleCount"] = 49
},
{
["npcId"] = 244552,
["spellId"] = 1245645,
["name"] = "Rakfang",
["occurrence"] = 8,
["time"] = 236.472,
["minTime"] = 234.787,
["maxTime"] = 236.561,
["sampleCount"] = 42
},
{
["npcId"] = 244552,
["spellId"] = 1265152,
["name"] = "Impale",
["occurrence"] = 8,
["time"] = 236.982,
["minTime"] = 235.301,
["maxTime"] = 237.07,
["sampleCount"] = 41
},
{
["npcId"] = 242056,
["spellId"] = 1265131,
["name"] = "Vaelwing",
["occurrence"] = 8,
["time"] = 238.4865,
["minTime"] = 236.788,
["maxTime"] = 238.605,
["sampleCount"] = 40
},
{
["npcId"] = 242056,
["spellId"] = 1264467,
["name"] = "Tail Lash",
["occurrence"] = 8,
["time"] = 239.0035,
["minTime"] = 237.299,
["maxTime"] = 239.094,
["sampleCount"] = 40
},
{
["npcId"] = 244552,
["spellId"] = 1244917,
["name"] = "Void Howl",
["occurrence"] = 5,
["time"] = 245.486,
["minTime"] = 245.424,
["maxTime"] = 245.702,
["sampleCount"] = 20
}
}
}
},
["collectionFingerprint"] = "30bbb19250b53fd2ec214e2262ad6c09862fe9def3c6ec39e13ded40ac8eb405",
["hotfix"] = {

}
} end
