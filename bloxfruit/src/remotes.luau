function waitFor(parent, name)
local obj = parent:WaitForChild(name, 20)
if not obj then
warn("[Crystal] หา " .. name .. " ไม่เจอ (เกมอาจอัปเดต)")
pcall(function() Window:Destroy() end)
error("Crystal: missing " .. name, 0)
end
return obj
end
local Net = waitFor(waitFor(ReplicatedStorage, "Modules"), "Net")
local RegisterAttack = waitFor(Net, "RE/RegisterAttack")
local RegisterHit = waitFor(Net, "RE/RegisterHit")
function needModule(inst)
local ok, res = pcall(require, inst)
if ok then return res end
if setthreadidentity and getthreadidentity then
local old = getthreadidentity()
setthreadidentity(2)
local ok2, res2 = pcall(require, inst)
setthreadidentity(old)
if ok2 then return res2 end
end
return nil
end
local HitSender, HitSenderName, HitSenderTriedAt = nil, nil, -math.huge
function resolveHitSender()
if HitSender then return HitSender end
if os.clock() - HitSenderTriedAt < 5 then return nil end
HitSenderTriedAt = os.clock()
local globalInst = ReplicatedStorage:FindFirstChild("Global")
local globalModule = globalInst and needModule(globalInst)
if type(globalModule) == "table" and type(globalModule.SendHitsToServer) == "function" then
HitSender, HitSenderName = globalModule.SendHitsToServer, "Global.SendHitsToServer"
else
local ok, fn = pcall(function()
return (getsenv or getmenv)(Net)._G.SendHitsToServer
end)
if ok and type(fn) == "function" then
HitSender, HitSenderName = fn, "Net._G.SendHitsToServer"
end
end
if HitSender then
task.spawn(warn, "[Crystal] hit sender: " .. HitSenderName)
else
task.spawn(warn, "[Crystal] SendHitsToServer not found, using raw RegisterHit (needs HitToken: hit a mob by hand once)")
end
return HitSender
end
local CommF = waitFor(waitFor(ReplicatedStorage, "Remotes"), "CommF_")
local AntiAfkConn = LocalPlayer.Idled:Connect(function()
pcall(function()
local vu = game:GetService("VirtualUser")
vu:CaptureController()
vu:ClickButton2(Vector2.new(0, 0))
end)
end)
local HitToken = "21193a3f"
local HitTokenLearned = false
pcall(function()
local oldNC
oldNC = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
if getnamecallmethod() == "FireServer" and not checkcaller()
and typeof(self) == "Instance" and self.Name == "RE/RegisterHit" then
local tk = select(4, ...)
if tk ~= nil and (tk ~= HitToken or not HitTokenLearned) then
HitToken = tk
HitTokenLearned = true
task.spawn(warn, "[Crystal] เรียนรู้ HitToken แล้ว: " .. tostring(tk))
end
end
return oldNC(self, ...)
end))
end)
task.delay(15, function()
if not HitTokenLearned then
warn("[Crystal] ยังไม่ได้ HitToken จากเกม: ตีมอนมือเอง 1 ครั้ง (ตอนนี้ใช้ค่าสำรอง อาจตีไม่เข้า)")
end
end)
local MaxStat = 3000
local QuestGrace = 1
local QuestRetryDelay = 1.5
local FarmEnabled = false
local BossFarmEnabled = false
local BossRun = 0
local FarmRun = 0
local AttackRange = 100
local AutoStatsEnabled = false
local AutoStatsRun = 0
local AutoHakiEnabled = false
local AutoHakiRun = 0
local FarmMobName = nil
local AttackTarget = nil
local ActiveTween = nil
local LastQuestAttempt = 0
local HoverBV = nil
local IsTweening = false
local ActiveQuestKey = nil
local QuestStartFails = 0
local QuestNpcVisited = {}
local QuestIslandSince = {}
local QuestMismatchCount = {}
local LastMismatchCheck = 0
local QuestDetectBroken = false
local SecondSeaBusyKey = false
local SecondSeaDone = false
local LastProgressCheck = 0
local CachedProgress = nil
local MultiAttack = {
Interval = 0.12,
Burst = 1,
}
local StatMap = {
Melee = "Melee",
Defense = "Defense",
Sword = "Sword",
Gun = "Gun",
["Blox Fruit"] = "Demon Fruit",
}
function invoke(timeout, ...)
local args = table.pack(...)
local finished, result = false, nil
task.spawn(function()
local ok, res = pcall(function()
return CommF:InvokeServer(table.unpack(args, 1, args.n))
end)
result = ok and res or nil
finished = true
end)
local started = os.clock()
while not finished and os.clock() - started < timeout do
task.wait()
end
return finished, result
end
function getPlayerLevel()
local data = LocalPlayer:FindFirstChild("Data")
local level = data and data:FindFirstChild("Level")
return level and tonumber(level.Value) or 1
end
function getStatPoints()
local data = LocalPlayer:FindFirstChild("Data")
local points = data and data:FindFirstChild("Points")
return points and tonumber(points.Value) or 0
end
function getStatLevel(statArg)
local data = LocalPlayer:FindFirstChild("Data")
local stats = data and data:FindFirstChild("Stats")
local stat = stats and stats:FindFirstChild(statArg)
local level = stat and stat:FindFirstChild("Level")
return level and tonumber(level.Value) or nil
end
function getCharacterRoot()
local char = LocalPlayer.Character
return char and char:FindFirstChild("HumanoidRootPart")
end
function getHumanoid()
local char = LocalPlayer.Character
return char and char:FindFirstChildOfClass("Humanoid")
end
function isAlive(model)
local hum = model and model:FindFirstChildOfClass("Humanoid")
return hum ~= nil and hum.Health > 0
end
function getHitPart(model)
return model:FindFirstChild("HumanoidRootPart")
or model:FindFirstChild("LeftLowerLeg")
or model:FindFirstChild("UpperTorso")
or model:FindFirstChild("Head")
end
local Sea1Quests = {
    BanditQuest1        = { lvl = { 1, 9 }, Npc = "Bandit Quest Giver" },
    JungleQuest         = { lvl = { 10, 29 }, Npc = "Adventurer" },
    BuggyQuest1         = { lvl = { 30, 59 }, Npc = "Pirate Adventurer" },
    DesertQuest         = { lvl = { 60, 89 }, Npc = "Desert Adventurer" },
    SnowQuest           = { lvl = { 90, 119 }, Npc = "Villager" },
    MarineQuest2        = { lvl = { 120, 149 }, Npc = "Marine Quest Giver" },
    SkyQuest            = { lvl = { 150, 189 }, Npc = "Sky Adventurer" },
    ImpelQuest          = { lvl = { 220, 249 }, Npc = "Head Jailer" },
    PrisonerQuest       = { lvl = { 190, 249 }, Npc = "Jailor", Alt = { "Jail Keeper" } },
    ColosseumQuest      = { lvl = { 250, 299 }, Npc = "Colosseum Quest Giver" },
    MagmaQuest          = { lvl = { 300, 374 }, Npc = "The Mayor", Alt = { "Magma Quest Giver" } },
    FishmanQuest        = { lvl = { 375, 449 }, Npc = "King Neptune" },
    SkyExp1Quest        = { lvl = { 450, 524 }, Npc = "Mole", Alt = { "Wysper" }, Main = true },
    SkyExp2Quest        = { lvl = { 525, 624 }, Npc = "Sky Quest Giver 2" },
    FountainQuest       = { lvl = { 625, 699 }, Npc = "Freezeburg", Alt = { "Freezeburg Quest Giver" } },
    MarineQuest         = { lvl = { 1, 9 }, Npc = "Marine Leader" },
}
local Sea2Quests = {
    Area1Quest          = { lvl = { 700, 774 }, Npc = "Area 1 Quest Giver" },
    Area2Quest          = { lvl = { 775, 874 }, Npc = "Area 2 Quest Giver" },
    MarineQuest3        = { lvl = { 875, 949 }, Npc = "Marine Quest Giver" },
    ZombieQuest         = { lvl = { 950, 999 }, Npc = "Graveyard Quest Giver" },
    SnowMountainQuest   = { lvl = { 1000, 1099 }, Npc = "Snow Quest Giver" },
    IceSideQuest        = { lvl = { 1100, 1174 }, Npc = "Ice Quest Giver" },
    FireSideQuest       = { lvl = { 1175, 1249 }, Npc = "Fire Quest Giver" },
    ShipQuest1          = { lvl = { 1250, 1299 }, Npc = "Rear Crew Quest Giver" },
    ShipQuest2          = { lvl = { 1300, 1349 }, Npc = "Front Crew Quest Giver" },
    FrostQuest          = { lvl = { 1350, 1424 }, Npc = "Frost Quest Giver" },
    ForgottenQuest      = { lvl = { 1425, 1499 }, Npc = "Forgotten Quest Giver" },
    PiratePortQuest     = { lvl = { 1500, 1574 }, Npc = "Pirate Port Quest Giver" },
}
local Sea3Quests = {
    DragonCrewQuest     = { lvl = { 1575, 1624 }, Npc = "Dragon Crew Quest Giver" },
    VenomCrewQuest      = { lvl = { 1625, 1699 }, Npc = "Hydra Town Quest Giver" },
    MarineTreeIsland    = { lvl = { 1700, 1774 }, Npc = "Marine Tree Quest Giver" },
    DeepForestIsland    = { lvl = { 1825, 1899 }, Npc = "Deep Forest Quest Giver" },
    DeepForestIsland2   = { lvl = { 1900, 1974 }, Npc = "Deep Forest Area 2 Quest Giver" },
    DeepForestIsland3   = { lvl = { 1775, 1824 }, Npc = "Turtle Adventure Quest Giver" },
    HauntedQuest1       = { lvl = { 1975, 2024 }, Npc = "Haunted Castle Quest Giver 1" },
    HauntedQuest2       = { lvl = { 2025, 2074 }, Npc = "Haunted Castle Quest Giver 2" },
    NutsIslandQuest     = { lvl = { 2075, 2124 }, Npc = "Peanut Quest Giver" },
    IceCreamIslandQuest = { lvl = { 2125, 2199 }, Npc = "Ice Cream Quest Giver" },
    CakeQuest1          = { lvl = { 2200, 2249 }, Npc = "Cake Quest Giver 1" },
    CakeQuest2          = { lvl = { 2250, 2299 }, Npc = "Cake Quest Giver 2" },
    ChocQuest1          = { lvl = { 2300, 2349 }, Npc = "Chocolate Quest Giver 1" },
    ChocQuest2          = { lvl = { 2350, 2399 }, Npc = "Chocolate Quest Giver 2" },
    CandyQuest1         = { lvl = { 2400, 2449 }, Npc = "Candy Cane Quest Giver" },
    TikiQuest1          = { lvl = { 2450, 2499 }, Npc = "Tiki Quest Giver 1" },
    TikiQuest2          = { lvl = { 2500, 2549 }, Npc = "Tiki Quest Giver 2" },
    TikiQuest3          = { lvl = { 2550, 2599 }, Npc = "Tiki Quest Giver 3" },
    SubmergedQuest1     = { lvl = { 2600, 2649 }, Npc = "Submerged Quest Giver 1" },
    SubmergedQuest2     = { lvl = { 2650, 2699 }, Npc = "Submerged Quest Giver 2" },
    SubmergedQuest3     = { lvl = { 2700, 2800 }, Npc = "Submerged Quest Giver 3" },
}
local QuestBySea = {
[1] = Sea1Quests,
[2] = Sea2Quests,
[3] = Sea3Quests,
}
local SeaByPlace = {
[85211729168715]  = 1,
[79091703265657]  = 2,
[100117331123089] = 3,
}
local SeaLevelRange = {
[1] = { 0, 699 },
[2] = { 700, 1499 },
[3] = { 1500, 9999 },
}
local SeaTravelRemote = {
[1] = "TravelMain",
[2] = "TravelDressrosa",
[3] = "TravelZou",
}
local LastSeaTravelAttempt = 0
local SeaTravelCooldown = 20
