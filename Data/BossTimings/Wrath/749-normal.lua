-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[749] = private.BossTimings[749] or {}
private.BossTimings[749]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 9,
["captureDigest"] = "f39cb2ac1aeceb0076a6e1f9e672308d059f8d7ee9814074afb28b2a76dca7a2",
["stages"] = {
[1] = {
["duration"] = 26.583,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 32930,
["spellId"] = 64003,
["name"] = "Overhead Smash",
["occurrence"] = 1,
["time"] = 8.284,
["minTime"] = 6.387,
["maxTime"] = 9.921,
["sampleCount"] = 9
},
{
["npcId"] = 32930,
["spellId"] = 63981,
["name"] = "Stone Grip",
["occurrence"] = 1,
["time"] = 13.71,
["minTime"] = 13.259,
["maxTime"] = 14.161,
["sampleCount"] = 2
},
{
["npcId"] = 32930,
["spellId"] = 64005,
["name"] = "Stone Shout",
["occurrence"] = 1,
["time"] = 21.713,
["minTime"] = 13.968,
["maxTime"] = 25.475,
["sampleCount"] = 18
}
}
}
},
["collectionFingerprint"] = "b7624801ab55029bd5fa2518acc58fb57713d5614b5e137691d75c0f963030d5",
["hotfix"] = {

}
} end
