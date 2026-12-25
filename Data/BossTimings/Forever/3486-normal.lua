-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[3486] = private.BossTimings[3486] or {}
private.BossTimings[3486]["normal"] = {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 1,
["captureDigest"] = "0d5a085e851f4a08729fb018fb76ad208200679ab8998b5b08feccf2ec2f6a9b",
["stages"] = {
[1] = {
["duration"] = 92.753,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 259904,
["spellId"] = 1302131,
["name"] = "Chain Lightning",
["occurrence"] = 1,
["time"] = 8.783,
["minTime"] = 7.525,
["maxTime"] = 9.28,
["medianTime"] = 8.783,
["sampleCount"] = 25
},
{
["npcId"] = 259904,
["spellId"] = 1298801,
["name"] = "Summon Totem",
["occurrence"] = 1,
["time"] = 14.272,
["minTime"] = 12.883,
["maxTime"] = 14.608,
["medianTime"] = 14.272,
["sampleCount"] = 25
},
{
["npcId"] = 259904,
["spellId"] = 1302131,
["name"] = "Chain Lightning",
["occurrence"] = 2,
["time"] = 22.406,
["minTime"] = 20.038,
["maxTime"] = 24.898,
["medianTime"] = 22.406,
["sampleCount"] = 25
},
{
["npcId"] = 259904,
["spellId"] = 1302131,
["name"] = "Chain Lightning",
["occurrence"] = 3,
["time"] = 36.678,
["minTime"] = 33.393,
["maxTime"] = 39.479,
["medianTime"] = 36.678,
["sampleCount"] = 25
},
{
["npcId"] = 259904,
["spellId"] = 1302131,
["name"] = "Chain Lightning",
["occurrence"] = 4,
["time"] = 51.259,
["minTime"] = 47.874,
["maxTime"] = 54.052,
["medianTime"] = 51.259,
["sampleCount"] = 25
},
{
["npcId"] = 259904,
["spellId"] = 1298801,
["name"] = "Summon Totem",
["occurrence"] = 2,
["time"] = 59.433,
["minTime"] = 56.151,
["maxTime"] = 66.842,
["medianTime"] = 59.433,
["sampleCount"] = 13
},
{
["npcId"] = 259904,
["spellId"] = 1302496,
["name"] = "Totemic Resurgence",
["occurrence"] = 1,
["time"] = 63.091,
["minTime"] = 52.222,
["maxTime"] = 69.59,
["medianTime"] = 63.091,
["sampleCount"] = 25
},
{
["npcId"] = 259904,
["spellId"] = 1302131,
["name"] = "Chain Lightning",
["occurrence"] = 5,
["time"] = 64.735,
["minTime"] = 61.225,
["maxTime"] = 68.918,
["medianTime"] = 64.735,
["sampleCount"] = 25
},
{
["npcId"] = 259904,
["spellId"] = 1302131,
["name"] = "Chain Lightning",
["occurrence"] = 6,
["time"] = 78.31,
["minTime"] = 75.893,
["maxTime"] = 84.683,
["medianTime"] = 78.31,
["sampleCount"] = 21
},
{
["npcId"] = 259904,
["spellId"] = 1302131,
["name"] = "Chain Lightning",
["occurrence"] = 7,
["time"] = 90.433,
["minTime"] = 89.249,
["maxTime"] = 91.617,
["medianTime"] = 90.433,
["sampleCount"] = 2
}
}
}
},
["collectionFingerprint"] = "d4d591e1f7f8a1f3e0a906196c378af996b2d760eb144765c67f83105f258d7f",
["hotfix"] = {
["date"] = 1797465600,
["digest"] = "1cd5aeed754c768c80f616c3d7d390272b468582eaff4d1155b33e50c1e3fa3c",
["notes"] = {
"developers' notes: with this fix, affected players should now have credit for the previous completion of the raid, but will only receive the expected legacy point with their next successful completion of barrow deeps.",
"fixed a bug that prevented conquerer of the deeps credit from being granted to players upon killing del'lynar songwood and sonya darkhallow.",
"players who die inside the barrow deeps raid instance may now speak with a ghostly fallen warden near the winterspring entrance while in ghost form to teleport their spirit to the mount hyjal entrance."
},
["source"] = "https://worldofwarcraft.blizzard.com/en-us/news/24315281/wow-forever-hotfixes-december-18-2026"
}
}
