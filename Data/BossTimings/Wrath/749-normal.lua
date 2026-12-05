-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[749] = private.BossTimings[749] or {}
private.BossTimings[749]["normal"] = {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 10,
["partition"] = 9,
["captureDigest"] = "f57aa6ee3631ab3041e7e911658779a5523937202a6633fa4ea59798427a880d",
["stages"] = {
[1] = {
["duration"] = 22.499,
["sourcePhaseID"] = 1,
["sampleCount"] = 10,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 32930,
["spellId"] = 64003,
["name"] = "Overhead Smash",
["occurrence"] = 1,
["time"] = 8.284,
["minTime"] = 6.655,
["maxTime"] = 9.921,
["medianTime"] = 8.284,
["sampleCount"] = 4
},
{
["npcId"] = 32930,
["spellId"] = 63981,
["name"] = "Stone Grip",
["occurrence"] = 1,
["time"] = 13.259,
["minTime"] = 13.259,
["maxTime"] = 13.259,
["medianTime"] = 13.259,
["sampleCount"] = 1
},
{
["npcId"] = 32930,
["spellId"] = 64005,
["name"] = "Stone Shout",
["occurrence"] = 1,
["time"] = 15.795,
["minTime"] = 13.944,
["maxTime"] = 20.828,
["medianTime"] = 15.795,
["sampleCount"] = 6
}
}
}
},
["collectionFingerprint"] = "b7624801ab55029bd5fa2518acc58fb57713d5614b5e137691d75c0f963030d5",
["hotfix"] = {

}
}
