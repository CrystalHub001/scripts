if not game:IsLoaded() then game.Loaded:Wait() end

-- เช็กว่าเลือกทีมแล้วหรือยัง ถ้ายังไม่เลือกค่อยยิงเลือกทีม
do
    local plr = game:GetService("Players").LocalPlayer
    local function hasTeam()
        local t = plr.Team
        return t ~= nil and (t.Name == "Pirates" or t.Name == "Marines")
    end

    local waited = os.clock()
    while not hasTeam() and os.clock() - waited < 3 do
        task.wait(0.2)
    end

    if not hasTeam() then
        local Event = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_")
        pcall(function()
            Event:InvokeServer("SetTeam2", "Pirates")
        end)
    end
end

local env = getgenv()

if type(env.CrystalHubCleanup) == "function" then
    pcall(env.CrystalHubCleanup)
    env.CrystalHubCleanup = nil
    task.wait(0.3)
end

function guiParents()
    local list = {}
    pcall(function() if gethui then list[#list + 1] = gethui() end end)
    pcall(function() list[#list + 1] = game:GetService("CoreGui") end)
    pcall(function() list[#list + 1] = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui") end)
    return list
end

local GuiBefore = {}
for _, parent in ipairs(guiParents()) do
    pcall(function()
        for _, g in ipairs(parent:GetChildren()) do GuiBefore[g] = true end
    end)
end

local okUI, CrystalUI = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/CrystalUI.luau"))()
end)
if not okUI or type(CrystalUI) ~= "table" then
    warn("[Crystal] โหลด UI ไม่สำเร็จ:", CrystalUI)
    return
end
pcall(function() CrystalUI:SetFont("Fredoka") end)

local Window = CrystalUI:CreateWindow({
    Title = "Crystal Hub",
    Author = "Premium",
    Icon = "129839496275500",
    Folder = "CrystalHub",
    ConfigName = "bloxfruit",
    AutoSaveLoad = true,
    Theme = "Purple",
    Size = UDim2.fromOffset(560, 340),
    Columns = 1,
    ToggleKey = Enum.KeyCode.RightShift,
    InfoKey = Enum.KeyCode.RightControl,
    KeepPill = true,
    Loading = true,
    Sound = true,
    ConfirmClose = true,
})

local TweenSpeed = 200
local NearSpeed = 300
local NearDist = 300

local FarmSettings = Window:Tab({ Title = "Farm Settings", Icon = "settings" })
FarmSettings:Section({ Title = "Weapon" })

local Main = Window:Tab({ Title = "Main", Icon = "house" })
Main:Section({ Title = "Combat / Farm" })

local QuestTab = Window:Tab({ Title = "Quest", Icon = "scroll" })
QuestTab:Section({ Title = "Sea Progression" })

local StatsTab = Window:Tab({ Title = "Stats", Icon = "chart-bar" })
StatsTab:Section({ Title = "Auto Stats" })

local ShopTab = Window:Tab({ Title = "Shop", Icon = "shopping-cart" })
ShopTab:Section({ Title = "Haki" })

-- =====================================================================
-- ส่วน UI
-- =====================================================================
local SelectedToolTip = "Melee"
local LastEquip = 0
local FarmHeightOffset = 20
local FarmOffsetX = 0
local FarmOffsetZ = 0
local BringMobEnabled = true
local Dodge = {
    Enabled = false,
    Until = 0,        -- เวลาที่หลบจบ
    Cooldown = 0,     -- กันหลบถี่เกินไป
    Duration = 0.5,   -- หลบนานกี่วินาที
    Lift = 25,        -- ยกตัวขึ้นเพิ่ม (studs)
    Side = 18,        -- ขยับออกด้านข้าง (studs)
    Dir = 1,
    Radius = 45,      -- ตรวจมอนที่โจมตีในรัศมีนี้
}
local AutoSecondSeaEnabled = false
local AutoSecondSeaRun = 0

local FarmCfg = {
    Mode = "Level",
}

local AttackCfg = {
    Fast = true,
    DelayMs = 50,
    Players = false,
}
local SelectedStats = { "Melee" }

local Logic = {}
local Pending = {}
function fire(name, ...)
    local fn = Logic[name]
    if fn then return fn(...) end
    Pending[name] = table.pack(...)
end

function normalizeMultiSelection(v)
    local result = {}
    if type(v) == "table" then
        if #v > 0 then
            for _, item in ipairs(v) do
                if type(item) == "string" then
                    table.insert(result, item)
                end
            end
        else
            for key, enabled in pairs(v) do
                if enabled and type(key) == "string" then
                    table.insert(result, key)
                end
            end
        end
    elseif type(v) == "string" and v ~= "" then
        table.insert(result, v)
    end
    return result
end

-- ---------- Farm Settings ----------
FarmSettings:Dropdown({
    Title = "Select Weapon",
    Values = { "Melee", "Sword", "Blox Fruit", "Gun" },
    Value = "Melee",
    Flag = "SelectWeapon",
    Callback = function(v)
        SelectedToolTip = v
        LastEquip = 0
    end,
})

FarmSettings:Section({ Title = "Movement" })

FarmSettings:Slider({
    Title = "Tween Speed",
    Min = 50,
    Max = 500,
    Default = TweenSpeed,
    Increment = 10,
    Flag = "TweenSpeed",
    Callback = function(v)
        TweenSpeed = tonumber(v) or 200
        if NearSpeed < TweenSpeed then
            NearSpeed = TweenSpeed
        end
    end,
})

FarmSettings:Section({ Title = "Position Offset" })

FarmSettings:Slider({
    Title = "Offset X",
    Min = -100,
    Max = 100,
    Default = 0,
    Increment = 1,
    Flag = "FarmOffsetX",
    Callback = function(v) FarmOffsetX = v end,
})

FarmSettings:Slider({
    Title = "Offset Y",
    Min = -50,
    Max = 150,
    Default = FarmHeightOffset,
    Increment = 1,
    Flag = "FarmOffsetY",
    Callback = function(v) FarmHeightOffset = v end,
})

FarmSettings:Slider({
    Title = "Offset Z",
    Min = -100,
    Max = 100,
    Default = 0,
    Increment = 1,
    Flag = "FarmOffsetZ",
    Callback = function(v) FarmOffsetZ = v end,
})

FarmSettings:Section({ Title = "Bring Mob" })

FarmSettings:Toggle({
    Title = "Bring Mob",
    Default = true,
    Flag = "BringMob",
    Callback = function(v) BringMobEnabled = v end,
})

FarmSettings:Section({ Title = "Attack" })

FarmSettings:Toggle({
    Title = "Fast Attack",
    Default = AttackCfg.Fast,
    Flag = "FastAttack",
    Callback = function(v) AttackCfg.Fast = v end,
})

FarmSettings:Toggle({
    Title = "Attack Players",
    Default = AttackCfg.Players,
    Flag = "AttackPlayers",
    Callback = function(v) AttackCfg.Players = v end,
})

FarmSettings:Toggle({
    Title = "Auto Use Aura Haki",
    Default = false,
    Flag = "AutoAuraHaki",
    Callback = function(v) fire("AutoHaki", v) end,
})

FarmSettings:Section({ Title = "Defense" })

FarmSettings:Toggle({
    Title = "Auto Dodge Mob Attacks",
    Desc = "หลบการโจมตีของมอน (ยกตัว/ขยับข้าง ชั่วคราว) ขณะฟาร์ม",
    Default = false,
    Flag = "AutoDodge",
    Callback = function(v) fire("AutoDodge", v) end,
})

-- ---------- Main ----------
Main:Dropdown({
    Title = "Farm Mode",
    Values = { "Level", "Bone", "Cake Mobs" },
    Value = "Level",
    Flag = "FarmMode",
    Callback = function(v)
        if type(v) == "table" then v = v[1] end
        if type(v) == "string" then FarmCfg.Mode = v end
    end,
})

Main:Toggle({
    Title = "auto farm",
    Desc = "เช็ก QuestWindow, รับเควส, Tween และตีเร็วสุด",
    Default = false,
    Flag = "AutoQuestTweenFarm",
    Callback = function(v) fire("FarmToggle", v) end,
})

-- ---------- Quest ----------
QuestTab:Toggle({
    Title = "Auto Second Sea",
    Desc = "ทำเควสไปโลก 2 อัตโนมัติ (Lv. 700+)",
    Default = false,
    Flag = "AutoSecondSea",
    Callback = function(v) fire("AutoSecondSea", v) end,
})

-- ---------- Stats ----------
StatsTab:Dropdown({
    Title = "Select Stat",
    Values = { "Melee", "Defense", "Sword", "Gun", "Blox Fruit" },
    Value = { "Melee" },
    Multi = true,
    Flag = "SelectStat",
    Callback = function(v) SelectedStats = normalizeMultiSelection(v) end,
})

StatsTab:Toggle({
    Title = "Auto Stats",
    Default = false,
    Flag = "AutoStats",
    Callback = function(v) fire("AutoStats", v) end,
})

-- ---------- Shop ----------
ShopTab:Button({
    Title = "Buy Geppo",
    Callback = function() fire("BuyHaki", "Geppo", "Geppo") end,
})

ShopTab:Button({
    Title = "Buy Soru",
    Callback = function() fire("BuyHaki", "Soru", "Soru") end,
})

ShopTab:Button({
    Title = "Buy Aura Haki",
    Callback = function() fire("BuyHaki", "Aura Haki", "Buso") end,
})

-- =====================================================================
-- จบส่วน UI
-- =====================================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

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

local MaxStat = 2800
local QuestGrace = 1
local QuestRetryDelay = 1.5

local FarmEnabled = false
local FarmRun = 0
local AttackRange = 60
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
    BatchSize = math.huge, -- ไม่จำกัด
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

-- =====================================================================
-- ตารางเควสแยกตามโลก + ตรวจโลกจาก PlaceId ปัจจุบัน + วาปตามเลเวล
-- =====================================================================
-- lvl = { เริ่ม, สิ้นสุด } = ช่วงเลเวลผู้เล่นที่ใช้เควสนี้ (ใส่หรือไม่ใส่ก็ได้)
local Sea1Quests = {
    BanditQuest1        = { lvl = { 1, 9 }, Npc = "Bandit Quest Giver",          Pos = Vector3.new(1059.37, 15.45, 1550.42) },
    JungleQuest         = { lvl = { 10, 29 }, Npc = "Adventurer",                  Pos = Vector3.new(-1598.08, 35.55, 153.37) },
    BuggyQuest1         = { lvl = { 30, 59 }, Npc = "Pirate Adventurer",           Pos = Vector3.new(-1141.07, 4.75, 3827.62) },
    DesertQuest         = { lvl = { 60, 89 }, Npc = "Desert Adventurer",           Pos = Vector3.new(894.48, 5.45, 4390.38) },
    SnowQuest           = { lvl = { 90, 119 }, Npc = "Villager",                    Pos = Vector3.new(1389.74, 88.15, -1298.90) },
    MarineQuest2        = { lvl = { 120, 149 }, Npc = "Marine Quest Giver",          Pos = Vector3.new(-5039.58, 27.35, 4324.68) },
    SkyQuest            = { lvl = { 150, 189 }, Npc = "Sky Adventurer",              Pos = Vector3.new(-5406.29, 410.11, -694.04) },
    ImpelQuest          = { lvl = { 220, 249 }, Npc = "Head Jailer" },
    PrisonerQuest       = { lvl = { 190, 249 }, Npc = "Jailor",                      Alt = { "Jail Keeper" }, Pos = Vector3.new(5308.93, 1.65, 474.99) },
    ColosseumQuest      = { lvl = { 250, 299 }, Npc = "Colosseum Quest Giver",       Pos = Vector3.new(-1580.04, 6.35, -2986.47) },
    MagmaQuest          = { lvl = { 300, 374 }, Npc = "The Mayor",                   Alt = { "Magma Quest Giver" }, Pos = Vector3.new(-5313.37, 10.95, 8515.29) },
    FishmanQuest        = { lvl = { 375, 449 }, Npc = "King Neptune",                Pos = Vector3.new(61122.65, 18.49, 1569.39) },
    SkyExp1Quest        = { lvl = { 450, 524 }, Npc = "Mole",                        Alt = { "Wysper" }, Pos = Vector3.new(-4309.37, 1086.10, -555.56), Main = true },
    SkyExp2Quest        = { lvl = { 525, 624 }, Npc = "Sky Quest Giver 2",           Pos = Vector3.new(-7906.81, 5635.98, -1411.98) },
    FountainQuest       = { lvl = { 625, 699 }, Npc = "Freezeburg",                  Alt = { "Freezeburg Quest Giver" }, Pos = Vector3.new(5258.27, 38.52, 4050.03) },
    MarineQuest         = { lvl = { 1, 9 }, Npc = "Marine Leader" },
}

local Sea2Quests = {
    Area1Quest          = { lvl = { 700, 774 }, Npc = "Area 1 Quest Giver",          Pos = Vector3.new(-429.54, 71.77, 1836.18) },
    Area2Quest          = { lvl = { 775, 874 }, Npc = "Area 2 Quest Giver", Pos = Vector3.new(638.45, 71.77, 918.24) },
    MarineQuest3        = { lvl = { 875, 949 }, Npc = "Marine Quest Giver",          Pos = Vector3.new(-2440.80, 71.71, -3216.07) },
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

function resolveSeaFromPlaceId()
    local mapped = SeaByPlace[game.PlaceId]
    if mapped then
        return mapped, false
    end
    local lv = getPlayerLevel()
    local guessed = lv >= 1500 and 3 or (lv >= 700 and 2 or 1)
    warn(("[Crystal] PlaceId %s ยังไม่ถูกแมป ใช้ค่าเดาจากเลเวล -> Sea %d"):format(tostring(game.PlaceId), guessed))
    return guessed, true
end

local Sea, SeaIsFallback = resolveSeaFromPlaceId()

function getExpectedSeaForLevel(lv)
    lv = tonumber(lv) or getPlayerLevel()
    if lv >= 1500 then return 3 end
    if lv >= 700 then return 2 end
    return 1
end

function getQuestTableForSea(seaNum)
    return QuestBySea[seaNum] or Sea1Quests
end

function getQuestEntry(questName)
    local tbl = getQuestTableForSea(Sea)
    return tbl and tbl[questName] or nil
end

function cleanMobName(n)
    return (tostring(n):gsub("%s*%[Lv%.?%s*%d+%]", ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

function sameMobName(a, b)
    if a == b then return true end
    return cleanMobName(a):lower() == cleanMobName(b):lower()
end

function buildQuestList()
    local list = {}
    local ok, mod = pcall(function()
        return require(ReplicatedStorage:WaitForChild("Quests", 10))
    end)
    if not ok or type(mod) ~= "table" then
        warn("[Crystal] อ่าน module Quests ไม่ได้:", mod)
        return list
    end
    local seaQuests = getQuestTableForSea(Sea)
    local lo, hi = SeaLevelRange[Sea][1], SeaLevelRange[Sea][2]
    for questName, tiers in pairs(mod) do
        local known = seaQuests[questName] ~= nil
        -- เควสใหม่ที่ยังไม่อยู่ในตารางของโลกไหนเลย ก็รับได้ (คัดตามช่วงเลเวล)
        local unlisted = not (Sea1Quests[questName] or Sea2Quests[questName] or Sea3Quests[questName])
        if (known or (unlisted and not SeaIsFallback)) and type(tiers) == "table" then
            for questId, q in pairs(tiers) do
                if type(q) == "table" and type(q.Task) == "table" and tonumber(q.LevelReq) then
                    local mob, count = next(q.Task)
                    local lv = tonumber(q.LevelReq)
                    local inRange = (known and SeaIsFallback) or (lv >= lo and lv <= hi)
                    if mob and (tonumber(count) or 0) >= 1 and inRange then
                        table.insert(list, {
                            QuestName = questName,
                            QuestId = questId,
                            MinLevel = lv,
                            MobName = cleanMobName(mob),
                            Name = q.Name,
                            Count = count,
                        })
                    end
                end
            end
        end
    end
    table.sort(list, function(a, b)
        if a.MinLevel ~= b.MinLevel then return a.MinLevel < b.MinLevel end
        return tostring(a.QuestName) < tostring(b.QuestName)
    end)
    return list
end

local QuestList = buildQuestList()
local SpawnCache = {}

function getSpawnPos(mobName)
    if not mobName then return nil end
    local cached = SpawnCache[mobName]
    if cached and os.clock() - cached.t < 5 then return cached.pos end

    local origin = workspace:FindFirstChild("_WorldOrigin")
    local spawns = origin and origin:FindFirstChild("EnemySpawns")
    if not spawns then return nil end

    local points = {}
    for _, s in ipairs(spawns:GetChildren()) do
        if s:IsA("BasePart") and string.find(s.Name, mobName, 1, true) then
            points[#points + 1] = s.Position
        end
    end
    if #points == 0 then return nil end

    local anchor = points[1]
    local root = getCharacterRoot()
    if root then
        local best = math.huge
        for _, p in ipairs(points) do
            local d = (p - root.Position).Magnitude
            if d < best then best, anchor = d, p end
        end
    end

    local sum, n = Vector3.zero, 0
    for _, p in ipairs(points) do
        if (p - anchor).Magnitude <= 200 then
            sum += p
            n += 1
        end
    end

    local pos = sum / n + Vector3.new(0, 20, 0)
    SpawnCache[mobName] = { pos = pos, t = os.clock() }
    return pos
end

local LastNpcStream = {}

function requestNpcStream(pos)
    if not pos then return end
    local key = string.format("%.0f,%.0f", pos.X, pos.Z)
    local now = os.clock()
    if LastNpcStream[key] and now - LastNpcStream[key] < 3 then return end
    LastNpcStream[key] = now
    task.spawn(function()
        pcall(function()
            LocalPlayer:RequestStreamAroundAsync(pos, 2)
        end)
    end)
end

function findNpcPos(info)
    if not info then return nil end
    local names = { info.Npc }
    for _, alt in ipairs(info.Alt or {}) do names[#names + 1] = alt end
    for _, root in ipairs({ workspace, ReplicatedStorage }) do
        local folder = root:FindFirstChild("NPCs")
        for _, name in ipairs(names) do
            local npc = folder and folder:FindFirstChild(name)
            if npc and npc:IsA("Model") then return npc:GetPivot().Position end
        end
    end
    return nil
end

function isBossAvailable(mobName)
    for _, root in ipairs({ workspace:FindFirstChild("Enemies"), ReplicatedStorage }) do
        for _, m in ipairs(root and root:GetChildren() or {}) do
            if m:IsA("Model") and sameMobName(m.Name, mobName) and isAlive(m) then return true end
        end
    end
    return false
end

function getQuestNpcDirectGoal(quest)
    local info = getQuestEntry(quest.QuestName)
    -- ลำดับ: พิกัดในตาราง -> ตัว NPC ในเกม -> จุดเกิดมอนของเควส
    local base = (info and info.Pos) or findNpcPos(info) or getSpawnPos(quest.MobName)
    if base then
        local pos = base + Vector3.new(0, 4, 0)
        requestNpcStream(pos)
        return pos, true
    end
    return nil, false
end

function getWaitPos(quest)
    local info = getQuestEntry(quest.QuestName)
    if info and info.WaitPos then
        return info.WaitPos
    end
    return getSpawnPos(quest.MobName)
end

local QuestChoiceLevel, QuestChoice, QuestChoiceMode = nil, nil, nil
local QuestChoiceAt = 0
local LastQuestListTry = 0
local LastModeWarn = 0

local FarmModeMobs = {
    Bone = {
        ["Reborn Skeleton"] = true, ["Living Zombie"] = true,
        ["Demonic Soul"] = true, ["Posessed Mummy"] = true,
    },
    ["Cake Mobs"] = {
        ["Cookie Crafter"] = true, ["Cake Guard"] = true,
        ["Baking Staff"] = true, ["Head Baker"] = true,
    },
}

function getQuestForLevel()
    if #QuestList == 0 and os.clock() - LastQuestListTry > 5 then
        LastQuestListTry = os.clock()
        QuestList = buildQuestList()
        QuestChoice = nil
    end
    local lv = getPlayerLevel()
    local mode = FarmCfg.Mode
    if QuestChoice and QuestChoiceLevel == lv and QuestChoiceMode == mode and os.clock() - QuestChoiceAt < 3 then return QuestChoice end

    local chosen
    local modeMobs = FarmModeMobs[mode]
    if modeMobs then
        for _, q in ipairs(QuestList) do
            if modeMobs[q.MobName] and lv >= q.MinLevel then chosen = q end
        end
        if not chosen and os.clock() - LastModeWarn > 10 then
            LastModeWarn = os.clock()
            warn(("[Crystal] Farm mode '%s' is not available here (needs Sea 3 and a high enough level), using Level mode"):format(mode))
        end
    end

    if not chosen then
        -- รอบแรก: เลือกเฉพาะเควสที่ lvl = { เริ่ม, สิ้นสุด } ครอบคลุมเลเวลเราอยู่
        for _, q in ipairs(QuestList) do
            local info = getQuestEntry(q.QuestName)
            local r = info and info.lvl
            if type(r) == "table" and lv >= (r[1] or 0) and lv <= (r[2] or math.huge) and lv >= q.MinLevel then
                local isBoss = (tonumber(q.Count) or 0) == 1
                if not isBoss or isBossAvailable(q.MobName) then
                    if not chosen or q.MinLevel > chosen.MinLevel then chosen = q end
                end
            end
        end
    end
    if not chosen then
        for _, q in ipairs(QuestList) do
            local isBoss = (tonumber(q.Count) or 0) == 1
            if not isBoss or isBossAvailable(q.MobName) then
                if not chosen or lv >= q.MinLevel then chosen = q end
            end
        end
    end
    if not chosen then return nil end

    local info = getQuestEntry(chosen.QuestName)
    chosen.NpcName = info and info.Npc or nil
    QuestChoiceLevel, QuestChoice, QuestChoiceMode = lv, chosen, mode
    QuestChoiceAt = os.clock()
    return chosen
end

function DumpNpcs()
    local out = {}
    local npcs = workspace:FindFirstChild("NPCs")
    if npcs then
        for _, npc in ipairs(npcs:GetChildren()) do
            local p = npc:IsA("Model") and npc:GetPivot().Position or (npc:IsA("BasePart") and npc.Position)
            if p then
                table.insert(out, string.format('{ Npc = "%s", Pos = Vector3.new(%.2f, %.2f, %.2f) },', npc.Name, p.X, p.Y, p.Z))
            end
        end
    end
    local text = table.concat(out, "\n")
    print(text)
    if setclipboard then setclipboard(text) end
    return text
end
pcall(function() env.DumpNpcs = DumpNpcs end)

print(("[Crystal] Sea %d (PlaceId %d) | โหลดเควส %d รายการ"):format(Sea, game.PlaceId, #QuestList))

local QuestWindowPaths = {
    { "HUDRoot", "Root", "HUD", "CoreSafeArea", "QuestWindow" },
    { "Main", "Quest" },
}

function findPath(root, path)
    local cur = root
    for _, name in ipairs(path) do
        cur = cur and cur:FindFirstChild(name)
        if not cur then return nil end
    end
    return cur
end

function isGuiChainVisible(obj)
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    local curr = obj
    while curr and curr ~= pg do
        if curr:IsA("GuiObject") and not curr.Visible then
            return false
        end
        if curr:IsA("ScreenGui") and not curr.Enabled then
            return false
        end
        curr = curr.Parent
    end
    return true
end

function readQuestWindow()
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    if not pg then return nil end
    for _, path in ipairs(QuestWindowPaths) do
        local parentPath = table.move(path, 1, #path - 1, 1, {})
        local container = findPath(pg, parentPath)
        if container then
            local w = container:FindFirstChild(path[#path])
            if w then
                return isGuiChainVisible(w)
            end
            return false
        end
    end
    return false
end

local ActiveQuestCache = { value = false, t = 0 }

function invalidateQuestCache()
    ActiveQuestCache.t = 0
end

function readQuestWindowText()
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    if not pg then return nil end
    for _, path in ipairs(QuestWindowPaths) do
        local w = findPath(pg, path)
        if w then
            local parts = {}
            for _, d in ipairs(w:GetDescendants()) do
                if (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Text ~= "" then
                    parts[#parts + 1] = d.Text
                end
            end
            if #parts == 0 then return nil end
            return string.lower(table.concat(parts, " "))
        end
    end
    return nil
end

local GuideDataRef, GuideDataTriedAt = nil, -math.huge
function getQuestData()
    if not GuideDataRef and os.clock() - GuideDataTriedAt > 5 then
        GuideDataTriedAt = os.clock()
        local gm = ReplicatedStorage:FindFirstChild("GuideModule")
        local gd = gm and gm:FindFirstChild("GuideData")
        local mod = gd and needModule(gd)
        if type(mod) == "table" and type(mod.Data) == "table" then
            GuideDataRef = mod.Data
        end
    end
    if not GuideDataRef then return nil, false end
    return GuideDataRef.QuestData, true
end

-- อ่านเวลเควสจาก QuestData (ลองหลายชื่อฟิลด์ เผื่อเกมเปลี่ยนชื่อ)
function getQuestDataLevel(qd)
    if type(qd) ~= "table" then return nil end
    local keys = { "LevelReq", "Level", "QuestLevel", "MinLevel" }
    for _, k in ipairs(keys) do
        local v = tonumber(qd[k])
        if v then return v end
    end
    local info = qd.Info
    if type(info) == "table" then
        for _, k in ipairs(keys) do
            local v = tonumber(info[k])
            if v then return v end
        end
    end
    return nil
end

function questTextMatches(quest)
    local qd, available = getQuestData()
    if available and type(qd) == "table" then
        if qd.InternalQuestName ~= quest.QuestName then return false end
        -- เช็กเวลเควสใน QuestData ด้วย (ถ้าเกมมีฟิลด์นี้)
        local qdLevel = getQuestDataLevel(qd)
        if qdLevel and quest.MinLevel and qdLevel ~= quest.MinLevel then return false end
        local info = qd.Info
        if quest.Name and type(info) == "table" and info.Name ~= nil then
            return info.Name == quest.Name
        end
        return true
    end
    local text = readQuestWindowText()
    if not text then return true end
    return string.find(text, string.lower(quest.MobName), 1, true) ~= nil
end

function hasActiveQuest(force)
    local now = os.clock()
    if not force and now - ActiveQuestCache.t < 0 then
        return ActiveQuestCache.value
    end

    local qd, available = getQuestData()
    if available then
        QuestStartFails = 0
        QuestDetectBroken = false
        local v = qd ~= nil
        if not v and ActiveQuestKey and now - LastQuestAttempt < QuestGrace then
            v = true
        end
        ActiveQuestCache.value = v
        ActiveQuestCache.t = now
        return v
    end

    local seen = readQuestWindow()
    if seen then
        QuestStartFails = 0
        QuestDetectBroken = false
    end

    local value
    if QuestDetectBroken and not seen then
        value = ActiveQuestKey ~= nil and now - LastQuestAttempt < 90
    else
        value = seen
    end
    if not value and ActiveQuestKey and now - LastQuestAttempt < QuestGrace then
        value = true
    end

    ActiveQuestCache.value = value
    ActiveQuestCache.t = now
    return value
end

local CharParts = setmetatable({}, { __mode = "k" })
local OrigCollide = setmetatable({}, { __mode = "k" })
local NoclipOn = false
local NoclipConn = nil
local PartAddedConn = nil

function rebuildCharParts(char)
    CharParts = setmetatable({}, { __mode = "k" })
    if PartAddedConn then
        PartAddedConn:Disconnect()
        PartAddedConn = nil
    end
    if not char then return end
    for _, d in ipairs(char:GetDescendants()) do
        if d:IsA("BasePart") then CharParts[d] = true end
    end
    PartAddedConn = char.DescendantAdded:Connect(function(d)
        if d:IsA("BasePart") then CharParts[d] = true end
    end)
end

function setNoclip(state)
    state = state and true or false
    if state == NoclipOn then return end
    NoclipOn = state

    if state then
        NoclipConn = RunService.Stepped:Connect(function()
            for part in pairs(CharParts) do
                if part.Parent then
                    if OrigCollide[part] == nil then OrigCollide[part] = part.CanCollide end
                    if part.CanCollide then part.CanCollide = false end
                end
            end
        end)
    else
        if NoclipConn then
            NoclipConn:Disconnect()
            NoclipConn = nil
        end
        for part, original in pairs(OrigCollide) do
            if part.Parent then part.CanCollide = original end
        end
        table.clear(OrigCollide)
    end
end

local FlyHighlight = nil
function setFlyHighlight(state)
    if FlyHighlight then
        FlyHighlight:Destroy()
        FlyHighlight = nil
    end
    local char = LocalPlayer.Character
    local old = char and char:FindFirstChild("CrystalFlyHighlight")
    if old then old:Destroy() end
    if not state or not char then return end

    local h = Instance.new("Highlight")
    h.Name = "CrystalFlyHighlight"
    h.FillColor = Color3.fromRGB(150, 60, 255)
    h.OutlineColor = Color3.fromRGB(190, 120, 255)
    h.FillTransparency = 0.5
    h.OutlineTransparency = 0
    h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    h.Adornee = char
    h.Parent = char
    FlyHighlight = h
end

function clearHoverVelocity()
    if HoverBV then
        HoverBV:Destroy()
        HoverBV = nil
    end
    local root = getCharacterRoot()
    if root then
        local old = root:FindFirstChild("CrystalHoverBV")
        if old then old:Destroy() end
        local oldAtt = root:FindFirstChild("CrystalHoverAtt")
        if oldAtt then oldAtt:Destroy() end
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
    end
    local hum = getHumanoid()
    if hum then
        hum.PlatformStand = false
        hum.AutoRotate = true
    end
end

function ensureHoverVelocity(root)
    if not root then return end
    local hum = getHumanoid()
    if hum then
        hum.PlatformStand = false
        hum.Sit = false
        hum.AutoRotate = false
    end
    if HoverBV and HoverBV.Parent == root then
        HoverBV.MaxForce = math.huge
        HoverBV.VectorVelocity = Vector3.zero
        return
    end
    clearHoverVelocity()
    local att = Instance.new("Attachment")
    att.Name = "CrystalHoverAtt"
    att.Parent = root
    local bv = Instance.new("LinearVelocity")
    bv.Name = "CrystalHoverBV"
    bv.Attachment0 = att
    bv.RelativeTo = Enum.ActuatorRelativeTo.World
    bv.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
    bv.MaxForce = math.huge
    bv.VectorVelocity = Vector3.zero
    bv.Parent = root
    HoverBV = bv
end

function stopTween()
    IsTweening = false
    if ActiveTween then
        ActiveTween:Cancel()
        ActiveTween = nil
    end
    clearHoverVelocity()
    setNoclip(false)
end

function isAnyAutomationActive()
    return FarmEnabled or AutoSecondSeaEnabled
end

function tweenTo(runId, targetCFrame, abortFn, speedOverride)
    if not isAnyAutomationActive() then return false end

    local root = getCharacterRoot()
    if not root then return false end

    if ActiveTween then
        pcall(function() ActiveTween:Cancel() end)
        ActiveTween = nil
    end

    IsTweening = true
    setNoclip(true)
    ensureHoverVelocity(root)

    local goal = targetCFrame.Position
    local finished = false
    local startT = os.clock()
    local moveSpeed = speedOverride or TweenSpeed
    local timeout = (root.Position - goal).Magnitude / math.max(moveSpeed, 1) * 2 + 5
    local startChar = LocalPlayer.Character

    while isAnyAutomationActive() do
        if LocalPlayer.Character ~= startChar then break end
        root = getCharacterRoot()
        if not root then break end
        local tweenHum = getHumanoid()
        if not tweenHum or tweenHum.Health <= 0 then break end
        if abortFn and abortFn() then break end
        ensureHoverVelocity(root)

        local off = goal - root.Position
        local dist = off.Magnitude
        if dist <= 3 then
            finished = true
            break
        end
        if os.clock() - startT > timeout then break end

        if HoverBV then
            local spd = speedOverride or (dist <= NearDist and NearSpeed or TweenSpeed)
            HoverBV.VectorVelocity = off.Unit * math.min(spd, dist * 30)
        end
        RunService.Heartbeat:Wait()
    end

    if HoverBV then HoverBV.VectorVelocity = Vector3.zero end
    if finished then
        local r = getCharacterRoot()
        if r then r.CFrame = CFrame.new(goal) * r.CFrame.Rotation end
    end
    IsTweening = false
    return finished
end

rebuildCharParts(LocalPlayer.Character)

local UnderwaterX = 30000

function isUnderwaterPos(pos)
    return pos.X > UnderwaterX
end

local EntranceMaxTries = 4
local EntranceTouchWindow = 6
local EntranceFailUntil = 0
local LastEntrancePos = nil

function getEntrance()
    local map = workspace:FindFirstChild("Map")
    local ts = map and map:FindFirstChild("TeleportSpawn")
    local e = ts and ts:FindFirstChild("Entrance")
    if not e then return nil, nil end

    local parts = {}
    if e:IsA("BasePart") then parts[#parts + 1] = e end
    for _, d in ipairs(e:GetDescendants()) do
        if d:IsA("BasePart") then parts[#parts + 1] = d end
    end
    if #parts == 0 then return nil, nil end

    local main = parts[1]
    for _, p in ipairs(parts) do
        if p:FindFirstChild("TouchInterest") then
            main = p
            break
        end
    end
    return main, parts
end

function waitForEntrance(runId, timeout)
    local t0 = os.clock()
    local lastStream = 0
    while isAnyAutomationActive() and os.clock() - t0 < timeout do
        local main, parts = getEntrance()
        if main then
            LastEntrancePos = main.Position
            return main, parts
        end
        if LastEntrancePos and os.clock() - lastStream > 3 then
            lastStream = os.clock()
            task.spawn(function()
                pcall(function() LocalPlayer:RequestStreamAroundAsync(LastEntrancePos, 1) end)
            end)
        end
        task.wait(0.3)
    end
    return nil, nil
end

function touchEntrance(root, parts)
    if not firetouchinterest then return end
    pcall(function()
        for _, p in ipairs(parts) do firetouchinterest(root, p, 0) end
        task.wait()
        for _, p in ipairs(parts) do firetouchinterest(root, p, 1) end
    end)
end

function enterUnderwater(runId, abortFn)
    if os.clock() < EntranceFailUntil then
        task.wait(0.2)
        return false
    end

    local entrance, parts = waitForEntrance(runId, 8)
    if not entrance then
        EntranceFailUntil = os.clock() + 2
        return false
    end

    for attempt = 1, EntranceMaxTries do
        if not isAnyAutomationActive() then return false end
        if abortFn and abortFn() then return false end

        if not entrance.Parent then
            entrance, parts = waitForEntrance(runId, 5)
            if not entrance then
                EntranceFailUntil = os.clock() + 2
                return false
            end
        end

        local r0 = getCharacterRoot()
        local hum0 = getHumanoid()
        if not r0 or not hum0 or hum0.Health <= 0 then return false end
        local startChar = LocalPlayer.Character
        local entrancePos = entrance.Position

        if (r0.Position - entrancePos).Magnitude > 4 then
            if not tweenTo(runId, CFrame.new(entrancePos), abortFn) then
                if not isAnyAutomationActive() then return false end
                task.wait(0.3)
                continue
            end
        end

        local t0 = os.clock()
        local lastTouch = 0
        local prevPos = (getCharacterRoot() or r0).Position
        local requested = false

        while isAnyAutomationActive() and os.clock() - t0 < EntranceTouchWindow do
            if LocalPlayer.Character ~= startChar then return false end
            local r = getCharacterRoot()
            if not r then return false end

            if isUnderwaterPos(r.Position) or (r.Position - prevPos).Magnitude > 1000 then
                task.wait(0.5)
                return getCharacterRoot() ~= nil
            end
            prevPos = r.Position

            if os.clock() - t0 > 0.5 and os.clock() - lastTouch > 0.5 then
                lastTouch = os.clock()
                if (r.Position - entrance.Position).Magnitude > 8 then
                    tweenTo(runId, CFrame.new(entrance.Position), abortFn)
                    r = getCharacterRoot()
                    if not r then return false end
                end
                touchEntrance(r, parts)

                if attempt >= 2 and not requested and os.clock() - t0 > 2 then
                    requested = true
                    task.spawn(invoke, 3, "requestEntrance", entrance.Position)
                end
            end
            task.wait(0.15)
        end
    end

    EntranceFailUntil = os.clock() + 1.5
    return false
end

local ExitPortalPos = Vector3.new(61163.85, 11.68, 1819.78)
local ExitFailUntil = 0

function getExitParts()
    local map = workspace:FindFirstChild("Map")
    local ts = map and map:FindFirstChild("TeleportSpawn")
    local e = ts and ts:FindFirstChild("Exit")
    if not e then return nil, nil end
    local parts = {}
    if e:IsA("BasePart") then parts[#parts + 1] = e end
    for _, d in ipairs(e:GetDescendants()) do
        if d:IsA("BasePart") then parts[#parts + 1] = d end
    end
    if #parts == 0 then return nil, nil end
    local main = parts[1]
    for _, p in ipairs(parts) do
        if p:FindFirstChild("TouchInterest") then main = p break end
    end
    return main, parts
end

function flyOutViaExit(runId, abortFn)
    local startChar = LocalPlayer.Character
    for _ = 1, 3 do
        if not isAnyAutomationActive() then return false end
        local r = getCharacterRoot()
        if not r or LocalPlayer.Character ~= startChar then return false end
        if not isUnderwaterPos(r.Position) then return true end

        local exitPart, parts = getExitParts()
        local t0 = os.clock()
        while not exitPart and os.clock() - t0 < 4 and isAnyAutomationActive() do
            task.wait(0.3)
            exitPart, parts = getExitParts()
        end
        if not exitPart then return false end

        if (r.Position - exitPart.Position).Magnitude > 4 then
            if not tweenTo(runId, CFrame.new(exitPart.Position), abortFn) then
                if not isAnyAutomationActive() or LocalPlayer.Character ~= startChar then return false end
                task.wait(0.3)
                continue
            end
        end

        local t1 = os.clock()
        local lastTouch = 0
        while isAnyAutomationActive() and os.clock() - t1 < 4 do
            if LocalPlayer.Character ~= startChar then return false end
            local r2 = getCharacterRoot()
            if not r2 then return false end
            if not isUnderwaterPos(r2.Position) then
                task.wait(0.5)
                return true
            end
            if os.clock() - lastTouch > 0.5 then
                lastTouch = os.clock()
                if (r2.Position - exitPart.Position).Magnitude > 8 then
                    tweenTo(runId, CFrame.new(exitPart.Position), abortFn)
                    r2 = getCharacterRoot()
                    if not r2 then return false end
                end
                touchEntrance(r2, parts)
            end
            task.wait(0.15)
        end
    end
    return false
end

function exitUnderwater(runId, abortFn)
    if flyOutViaExit(runId, abortFn) then
        return true
    end
    for attempt = 1, 2 do
        if not isAnyAutomationActive() then return false end
        local r = getCharacterRoot()
        if not r then return false end
        if not isUnderwaterPos(r.Position) then return true end

        if (r.Position - ExitPortalPos).Magnitude > 15 then
            tweenTo(runId, CFrame.new(ExitPortalPos), abortFn)
        end

        local startChar = LocalPlayer.Character
        invoke(4, "requestEntrance", ExitPortalPos)

        local t0 = os.clock()
        while isAnyAutomationActive() and os.clock() - t0 < 3 do
            if LocalPlayer.Character ~= startChar then return false end
            local r2 = getCharacterRoot()
            if not r2 then return false end
            if not isUnderwaterPos(r2.Position) then
                task.wait(0.5)
                return true
            end
            task.wait(0.15)
        end
    end

    if not isAnyAutomationActive() then return false end
    local hum = getHumanoid()
    if hum and hum.Health > 0 then
        warn("[Crystal] ออกจากใต้น้ำด้วย requestEntrance ไม่ได้ -> รีเซ็ตตัวละคร")
        hum.Health = 0
    end
    local t1 = os.clock()
    while isAnyAutomationActive() and os.clock() - t1 < 15 do
        local r = getCharacterRoot()
        local h = getHumanoid()
        if r and h and h.Health > 0 and not isUnderwaterPos(r.Position) then
            task.wait(0.5)
            return true
        end
        task.wait(0.3)
    end
    return false
end

function travelTo(runId, goalCF, abortFn, speedOverride)
    local root = getCharacterRoot()
    if not root then return false end

    local goalUnderwater = isUnderwaterPos(goalCF.Position)
    if not goalUnderwater and isUnderwaterPos(root.Position) then
        if os.clock() < ExitFailUntil then
            task.wait(0.2)
            return false
        end
        if not exitUnderwater(runId, abortFn) then
            ExitFailUntil = os.clock() + 2
            return false
        end
        root = getCharacterRoot()
        if not root then return false end
    end

    if goalUnderwater and not isUnderwaterPos(root.Position) then
        if not enterUnderwater(runId, abortFn) then return false end
    end

    if goalUnderwater then
        task.spawn(function()
            pcall(function() LocalPlayer:RequestStreamAroundAsync(goalCF.Position, 2) end)
        end)
    end

    return tweenTo(runId, goalCF, abortFn, speedOverride)
end

function findNearestMob(mobName)
    local root = getCharacterRoot()
    local enemies = workspace:FindFirstChild("Enemies")
    if not root or not enemies then return nil end

    local best, bestDist = nil, math.huge
    for _, mob in ipairs(enemies:GetChildren()) do
        if mob:IsA("Model") and isAlive(mob) and (not mobName or sameMobName(mob.Name, mobName)) then
            local part = getHitPart(mob)
            if part then
                local d = (part.Position - root.Position).Magnitude
                if d < bestDist then
                    bestDist = d
                    best = mob
                end
            end
        end
    end
    return best
end

function findIceAdmiral()
    local enemies = workspace:FindFirstChild("Enemies")
    if enemies then
        for _, m in ipairs(enemies:GetChildren()) do
            if m:IsA("Model") and string.find(string.lower(m.Name), "ice admiral", 1, true) and isAlive(m) then
                return m
            end
        end
    end
    return nil
end

function hasValidCombatTarget(target)
    return target ~= nil and target.Parent ~= nil and isAlive(target)
end

function equipWeapon(target)
    local activeTarget = target or AttackTarget
    if not hasValidCombatTarget(activeTarget) then
        return false
    end

    -- หยิบอาวุธเมื่อถึงเป้าแล้วเท่านั้น (ระยะลอยเหนือมอน + 10 studs)
    local myRoot, targetPart = getCharacterRoot(), getHitPart(activeTarget)
    if not myRoot or not targetPart then return false end
    local hoverDist = Vector3.new(FarmOffsetX, FarmHeightOffset, FarmOffsetZ).Magnitude
    if (myRoot.Position - targetPart.Position).Magnitude > hoverDist + 10 then return false end

    local char = LocalPlayer.Character
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    if not char or not backpack then return false end

    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return false end

    local wanted = string.lower(SelectedToolTip)

    for _, tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") and string.lower(tostring(tool.ToolTip)) == wanted then
            return true
        end
    end

    local now = os.clock()
    if now - LastEquip < 0.2 then return false end
    LastEquip = now

    for _, tool in ipairs(backpack:GetChildren()) do
        if tool:IsA("Tool") and string.lower(tostring(tool.ToolTip)) == wanted then
            hum:EquipTool(tool)
            return true
        end
    end
    return false
end

-- =====================================================================
-- ระบบ BringMob: บินเก็บมอนทุกตัวก่อน แล้วดึงมารวมตี
-- =====================================================================
local PosMon = nil
local NameM = nil
local lastBringErr = 0
local BringRange = math.huge -- ไม่จำกัดระยะ (เดิม 200)
local FirstMobPos = nil -- จุดของมอนตัวแรกในกลุ่ม ใช้วัดระยะ
local Gathered = setmetatable({}, { __mode = "k" })

function isEnemyMob(model)
    if not model or not model:IsA("Model") then return false end
    local enemies = workspace:FindFirstChild("Enemies")
    if not enemies or model.Parent ~= enemies then return false end
    if Players:GetPlayerFromCharacter(model) then return false end
    return isAlive(model)
end

local AnchoredRoot = nil

-- ล็อก (Anchor) ได้ทีละตัว ตัวเก่าจะถูกปลดก่อน
function setAnchorRoot(hrp)
    if AnchoredRoot and AnchoredRoot ~= hrp then AnchoredRoot.Anchored = false end
    AnchoredRoot = hrp
    if hrp then hrp.Anchored = true end
end

function clearPullState()
    setAnchorRoot(nil)
    table.clear(Gathered)
    FirstMob = nil
    FirstMobPos = nil
    HoldCF = nil
end

-- ขอสิทธิ์ควบคุมมอน (network owner): เซิร์ฟเวอร์เป็นคนตัดสิน เราทำได้แค่เข้าใกล้ ตี และขยายรัศมีจำลอง
lastSimRadiusAt = 0
function ownsMob(mob)
    -- ตั้ง SimulationRadius ไม่เกิน 5 ครั้งต่อวินาที (เดิมตั้งทุกมอน ทุกเฟรม)
    if sethiddenproperty and os.clock() - lastSimRadiusAt >= 0 then
        lastSimRadiusAt = os.clock()
        pcall(sethiddenproperty, LocalPlayer, "SimulationRadius", math.huge)
    end
    local hrp = mob:FindFirstChild("HumanoidRootPart")
    if not hrp or not isnetworkowner then return nil end -- nil = ตัวรันเช็กไม่ได้
    local ok, owned = pcall(isnetworkowner, hrp)
    if ok then return owned end
    return nil
end

function getAliveMobs(mobName)
    local list = {}
    local enemies = workspace:FindFirstChild("Enemies")
    if not enemies then return list end
    for _, mob in ipairs(enemies:GetChildren()) do
        if isEnemyMob(mob) and sameMobName(mob.Name, mobName) and getHitPart(mob) then
            list[#list + 1] = mob
        end
    end
    return list
end

-- ตัวแรก = ตัวที่ใกล้สุดตอนเริ่มกลุ่ม ล็อกไว้จนตาย แล้วดึงทุกตัวที่ได้สิทธิ์มาหา
-- คืนค่า: เป้าหมาย, false (ไม่มีการบินเก็บแล้ว)
function pickTarget(mobName)
    local root = getCharacterRoot()
    if not root then return nil, false end
    local mobs = getAliveMobs(mobName)

    local first = FirstMob
    -- มีตัวอื่นใกล้กว่าเป้าปัจจุบันเกิน 30 studs: ปล่อยกลุ่มเดิมแล้วเลือกตัวที่ใกล้สุด
    if first and isEnemyMob(first) and getHitPart(first) then
        local limit = (getHitPart(first).Position - root.Position).Magnitude - 30
        for _, mob in ipairs(mobs) do
            if mob ~= first and (getHitPart(mob).Position - root.Position).Magnitude < limit then
                clearPullState()
                first = nil
                break
            end
        end
    end
    if not (first and isEnemyMob(first) and sameMobName(first.Name, mobName) and getHitPart(first)) then
        setAnchorRoot(nil)
        first = nil
        -- ตัวแรกตาย: เลือกตัวใหม่จากที่ดึงมาแล้วก่อน และใช้จุดยึดเดิม
        local pool = {}
        for _, mob in ipairs(mobs) do
            if Gathered[mob] then pool[#pool + 1] = mob end
        end
        if #pool == 0 then
            clearPullState()
            pool = mobs
        end
        local nearestDist = math.huge
        for _, mob in ipairs(pool) do
            local d = (getHitPart(mob).Position - root.Position).Magnitude
            if d < nearestDist then
                first, nearestDist = mob, d
            end
        end
        if not first then return nil, false end
        FirstMob = first
        FirstMobPos = FirstMobPos or getHitPart(first).Position
        local hrp = first:FindFirstChild("HumanoidRootPart")
        if hrp then
            if HoldCF then hrp.CFrame = HoldCF else HoldCF = hrp.CFrame end
            setAnchorRoot(hrp) -- ตัวแรก Anchored = true
        end
    end

    Gathered[first] = Gathered[first] or os.clock()
    for _, mob in ipairs(mobs) do
        if mob ~= first then
            -- ขอสิทธิ์ทุกตัว ได้สิทธิ์ (หรือเช็กไม่ได้) จึงดึง
            if ownsMob(mob) ~= false then
                Gathered[mob] = Gathered[mob] or os.clock()
            else
                Gathered[mob] = nil
            end
        end
    end
    return first, false
end

function BringMob(Pos)
    if not Pos or not NameM then return end
    -- ตัวยึด = ตัวแรกของกลุ่ม
    if FirstMob and Gathered[FirstMob] and isEnemyMob(FirstMob) then
        setAnchorRoot(FirstMob:FindFirstChild("HumanoidRootPart"))
    end
    for mob in pairs(Gathered) do
        if mob ~= FirstMob and isEnemyMob(mob) and sameMobName(mob.Name, NameM) then
            if ownsMob(mob) == false then
                -- เสียสิทธิ์นานเกิน 5 วินาที ขอสิทธิ์ใหม่รอบหน้า
                if os.clock() - Gathered[mob] > 5 then Gathered[mob] = nil end
                continue
            end
            local hrp = mob:FindFirstChild("HumanoidRootPart")
            if hrp and FirstMobPos and (hrp.Position - FirstMobPos).Magnitude <= BringRange then
                hrp.CanCollide = true
                hrp.CFrame = Pos
            end
        end
    end
end

local CharAddedConn = LocalPlayer.CharacterAdded:Connect(function(char)
    HoverBV = nil
    IsTweening = false
    if ActiveTween then
        pcall(function() ActiveTween:Cancel() end)
        ActiveTween = nil
    end
    AttackTarget = nil
    NameM = nil
    PosMon = nil
    SecondSeaBusyKey = false
    clearPullState()
    rebuildCharParts(char)
    LastEquip = 0
    char:WaitForChild("HumanoidRootPart", 10)
    task.wait(0.5)
    if FarmEnabled or AutoSecondSeaEnabled then
        setFlyHighlight(true)
    end
end)

local bringLoopId = (env.CrystalBringLoop or 0) + 1
env.CrystalBringLoop = bringLoopId

task.spawn(function()
    while env.CrystalBringLoop == bringLoopId do
        if FarmEnabled and BringMobEnabled and NameM then
            local now = os.clock()
            -- เก็บมอนต่อเนื่องระหว่างบิน: เดิมอัปเดตกลุ่มเฉพาะตอนลูปฟาร์มว่าง (ถึงเป้าแล้ว)
            if AttackTarget and now - (LastGatherAt or 0) >= 0 then
                LastGatherAt = now
                pcall(function()
                    pickTarget(NameM)
                    local holder = FirstMob and Gathered[FirstMob] and isEnemyMob(FirstMob)
                        and FirstMob:FindFirstChild("HumanoidRootPart")
                    PosMon = holder and holder.CFrame or nil
                end)
            end
            local okBring, errBring = pcall(BringMob, PosMon)
            if not okBring and os.clock() - lastBringErr > 8 then
                lastBringErr = os.clock()
                task.spawn(warn, "[Crystal] BringMob error: " .. tostring(errBring))
            end
            task.wait()
        else
            task.wait(0.1) -- ไม่ได้ฟาร์ม ไม่ต้องเช็กทุกเฟรม
        end
    end
end)

function hasToolEquipped()
    local char = LocalPlayer.Character
    return char ~= nil and char:FindFirstChildOfClass("Tool") ~= nil
end

function collectTargets(mobName, includeMobs)
    local root = getCharacterRoot()
    local enemies = workspace:FindFirstChild("Enemies")
    if not root then return nil end

    local origin = root.Position
    local found = {}
    if enemies and includeMobs ~= false then
        for _, mob in ipairs(enemies:GetChildren()) do
            if mob:IsA("Model") and (not mobName or sameMobName(mob.Name, mobName)) and isAlive(mob) then
                local part = getHitPart(mob)
                if part then
                    local d = (part.Position - origin).Magnitude
                    if d <= AttackRange then
                        found[#found + 1] = { mob = mob, part = part, dist = d }
                    end
                end
            end
        end
    end
    if FarmEnabled and AttackCfg.Players then
        for _, plr in ipairs(Players:GetPlayers()) do
            local char = plr ~= LocalPlayer and plr.Character
            if char and isAlive(char) and not char:FindFirstChildOfClass("ForceField") then
                local part = getHitPart(char)
                if part then
                    local d = (part.Position - origin).Magnitude
                    if d <= AttackRange then
                        found[#found + 1] = { mob = char, part = part, dist = d }
                    end
                end
            end
        end
    end
    if #found == 0 then return nil end
    table.sort(found, function(a, b) return a.dist < b.dist end)
    return found
end

-- =====================================================================
-- ระบบโจมตี (สไตล์ FastAttack + รีโมตของเดิม)
-- =====================================================================
local ComboIndex = 0

function swing(targets)
    if not targets then return false end

    local sender = resolveHitSender()
    local size = MultiAttack.BatchSize
    local ok = true
    for i = 1, #targets, size do
        local last = math.min(i + size - 1, #targets)
        local primary = targets[i].part
        local extra = {}
        for j = i + 1, last do
            extra[#extra + 1] = { targets[j].mob, targets[j].part }
        end
        ComboIndex = ComboIndex % 3 + 1
        local r = pcall(function()
            RegisterAttack:FireServer(0.5, ComboIndex)
            if not (sender and pcall(sender, primary, extra)) then
                RegisterHit:FireServer(primary, extra, nil, HitToken)
            end
        end)
        ok = ok and r
    end
    return ok
end

function FastAttack()
    local char = LocalPlayer.Character
    local root = getCharacterRoot()
    if not char or not root then return false end
    if not char:FindFirstChildOfClass("Tool") then return false end

    local okNet, enemiesFolder = pcall(function()
        local netMod = ReplicatedStorage:WaitForChild("Modules", 2):WaitForChild("Net", 2)
        if netMod ~= Net then return nil end
        return workspace:FindFirstChild("Enemies")
    end)
    if not okNet or not enemiesFolder then return false end

    local t = AttackTarget
    local hasTarget = t ~= nil and t.Parent ~= nil and isAlive(t)
    local targets = collectTargets(nil, hasTarget)
    if not targets then return false end
    local burst = AttackCfg.Fast and MultiAttack.Burst or 1
    for _ = 1, burst do
        swing(targets)
    end
    return true
end

local attackLoopId = (env.CrystalAttackLoop or 0) + 1
env.CrystalAttackLoop = attackLoopId
task.spawn(function()
    local lastWarn = 0
    while env.CrystalAttackLoop == attackLoopId do
        local ok, err = pcall(function()
            if FarmEnabled or (AutoSecondSeaEnabled and not SecondSeaBusyKey) then
                local char = LocalPlayer.Character
                local holdingKey = SecondSeaBusyKey or (char and char:FindFirstChild("Key") ~= nil)
                if not holdingKey then
                    local t = AttackTarget
                    local hasMob = (t and t.Parent and isAlive(t))
                        or (AutoSecondSeaEnabled and findIceAdmiral())
                    if hasMob and (not FarmEnabled or hasActiveQuest()) then
                        equipWeapon(AttackTarget)
                        FastAttack()
                    end
                end
            end
        end)
        if not ok and os.clock() - lastWarn > 5 then
            lastWarn = os.clock()
            warn("[Crystal] attack loop error:", err)
        end
        task.wait(AttackCfg.Fast and (AttackCfg.DelayMs / 1000) or 0.5)
    end
end)

function tryTravelToExpectedSea(myRun)
    if SeaIsFallback then return false end
    local expectedSea = getExpectedSeaForLevel()
    if expectedSea == Sea then return false end

    local now = os.clock()
    if now - LastSeaTravelAttempt < SeaTravelCooldown then
        return true
    end
    LastSeaTravelAttempt = now

    local remoteArg = SeaTravelRemote[expectedSea]
    if not remoteArg then return false end

    if expectedSea >= 3 then
        AutoSecondSeaEnabled = false
    end

    local lv = getPlayerLevel()
    warn(("[Crystal] Lv %d ไม่ตรงกับ Sea %d -> วาปไป Sea %d"):format(lv, Sea, expectedSea))
    AttackTarget = nil
    NameM = nil
    PosMon = nil
    clearPullState()
    stopTween()

    task.spawn(function()
        invoke(5, remoteArg)
    end)

    local t0 = os.clock()
    while FarmEnabled and myRun == FarmRun and os.clock() - t0 < 8 do
        if SeaByPlace[game.PlaceId] == expectedSea then
            break
        end
        task.wait(0.5)
    end
    return true
end

-- =====================================================================
-- ระบบหลบการโจมตีมอน
-- ตรวจ 2 อย่าง: (1) เลือดเราลดลง (2) มอนใกล้ ๆ เล่นแอนิเมชันโจมตี (Priority = Action*)
-- เมื่อตรวจเจอ จะเลื่อนจุดลอยตัวขึ้น + ไปด้านข้างชั่วคราว (ยังอยู่ในระยะตี)
-- =====================================================================
function dodgeOffset()
    if not Dodge.Enabled or os.clock() >= Dodge.Until then return Vector3.zero end
    return Vector3.new(Dodge.Side * Dodge.Dir, Dodge.Lift, Dodge.Side * -Dodge.Dir)
end

function triggerDodge()
    local now = os.clock()
    if now < Dodge.Cooldown then return end
    Dodge.Dir = -Dodge.Dir
    Dodge.Until = now + Dodge.Duration
    Dodge.Cooldown = Dodge.Until + 0.15
end

local ActionPriorities = {
    [Enum.AnimationPriority.Action] = true,
    [Enum.AnimationPriority.Action2] = true,
    [Enum.AnimationPriority.Action3] = true,
    [Enum.AnimationPriority.Action4] = true,
}

function mobIsAttacking(mob, rootPos)
    local part = getHitPart(mob)
    if not part or (part.Position - rootPos).Magnitude > Dodge.Radius then return false end
    local hum = mob:FindFirstChildOfClass("Humanoid")
    local animator = hum and hum:FindFirstChildOfClass("Animator")
    if not animator then return false end
    local ok, tracks = pcall(function() return animator:GetPlayingAnimationTracks() end)
    if not ok then return false end
    for _, tr in ipairs(tracks) do
        if ActionPriorities[tr.Priority] and tr.IsPlaying then return true end
    end
    return false
end

local dodgeLoopId = (env.CrystalDodgeLoop or 0) + 1
env.CrystalDodgeLoop = dodgeLoopId
task.spawn(function()
    local lastHP = nil
    while env.CrystalDodgeLoop == dodgeLoopId do
        task.wait(0.1)
        pcall(function()
            if not (Dodge.Enabled and FarmEnabled) then lastHP = nil return end
            local hum, root = getHumanoid(), getCharacterRoot()
            if not hum or not root or hum.Health <= 0 then lastHP = nil return end

            if lastHP and hum.Health < lastHP - 1 then triggerDodge() end
            lastHP = hum.Health

            local enemies = workspace:FindFirstChild("Enemies")
            if not enemies then return end
            for _, mob in ipairs(enemies:GetChildren()) do
                if mob:IsA("Model") and isAlive(mob) and mobIsAttacking(mob, root.Position) then
                    triggerDodge()
                    break
                end
            end
        end)
    end
end)

function farmLoopInner(myRun)

    while FarmEnabled and myRun == FarmRun do
        if tryTravelToExpectedSea(myRun) then
            task.wait(1)
            continue
        end

        local quest = getQuestForLevel()
        FarmMobName = quest and quest.MobName or nil
        NameM = FarmMobName
        local root = getCharacterRoot()
        local hum = getHumanoid()

        if root and hum and hum.Health > 0 and quest then
            setNoclip(true)
            ensureHoverVelocity(root)

            local questKey = quest.QuestName .. ":" .. tostring(quest.QuestId)
            local active = hasActiveQuest()

            if ActiveQuestKey and ActiveQuestKey ~= questKey and active then
                invoke(3, "AbandonQuest")
                ActiveQuestKey = nil
                invalidateQuestCache()
                task.wait(0.4)
                active = hasActiveQuest(true)
            end

            if active and quest.QuestName ~= "MarineQuest3" and (QuestMismatchCount[questKey] or 0) < 2 and os.clock() - LastMismatchCheck > 1
                and (ActiveQuestKey ~= questKey or os.clock() - LastQuestAttempt > 5) then
                LastMismatchCheck = os.clock()
                if not questTextMatches(quest) then
                    QuestMismatchCount[questKey] = (QuestMismatchCount[questKey] or 0) + 1
                    invoke(3, "AbandonQuest")
                    ActiveQuestKey = nil
                    invalidateQuestCache()
                    task.wait(0.4)
                    active = hasActiveQuest(true)
                end
            end

            if not active then
                -- เควสจบแล้ว: หยุดตีและปล่อยกลุ่มมอนก่อนบินไปรับเควสใหม่
                AttackTarget = nil
                PosMon = nil
                clearPullState()
                ActiveQuestKey = nil
                local goal = getQuestNpcDirectGoal(quest)
                if goal then
                    while FarmEnabled and myRun == FarmRun and not hasActiveQuest() do
                        local rNow = getCharacterRoot()
                        if not rNow then break end

                        local distToGoal = (rNow.Position - goal).Magnitude
                        if distToGoal > 12 then
                            travelTo(myRun, CFrame.new(goal), function()
                                return not FarmEnabled or myRun ~= FarmRun or hasActiveQuest()
                            end)
                        else
                            ensureHoverVelocity(rNow)
                            rNow.AssemblyLinearVelocity = Vector3.zero
                            rNow.CFrame = CFrame.new(goal) * rNow.CFrame.Rotation
                            break
                        end
                        task.wait(0.1)
                    end

                    local r2 = getCharacterRoot()
                    local atGoal = r2 and (r2.Position - goal).Magnitude <= 30
                    if atGoal and not QuestIslandSince[questKey] then
                        QuestIslandSince[questKey] = os.clock()
                    end
                    local islandTimeout = QuestIslandSince[questKey] and os.clock() - QuestIslandSince[questKey] > 2
                    if FarmEnabled and myRun == FarmRun and (atGoal or islandTimeout) and (os.clock() - LastQuestAttempt) > QuestRetryDelay then
                        LastQuestAttempt = os.clock()
                        QuestNpcVisited[questKey] = true
                        invoke(3, "StartQuest", quest.QuestName, quest.QuestId)
                        warn("[Debug] StartQuest", quest.QuestName, quest.QuestId, "lv", getPlayerLevel())
                        QuestIslandSince[questKey] = nil
                        ActiveQuestKey = questKey
                        invalidateQuestCache()

                        QuestStartFails += 1
                        if QuestStartFails >= 3 and not QuestDetectBroken then
                            QuestDetectBroken = true
                            warn("[Crystal] ตรวจสถานะเควสจาก UI ไม่ได้ ใช้สถานะภายในแทน")
                        end
                        task.wait(0.15)
                    end
                end
                active = hasActiveQuest(true)
            else
                ActiveQuestKey = ActiveQuestKey or questKey
            end

            if FarmEnabled and myRun == FarmRun and not active then
                AttackTarget = nil
                PosMon = nil
                clearPullState()
            end

            if FarmEnabled and myRun == FarmRun and active then
                local mob = pickTarget(quest.MobName)
                local mobRoot = mob and getHitPart(mob)
                if mob and mobRoot then
                    root = getCharacterRoot()
                    if root then
                        local hoverPos = mobRoot.Position + Vector3.new(FarmOffsetX, FarmHeightOffset, FarmOffsetZ) + dodgeOffset()
                        local _, yaw, _ = root.CFrame:ToEulerAnglesYXZ()
                        local hoverCF = CFrame.new(hoverPos) * CFrame.Angles(0, yaw, 0)
                        local dist = (root.Position - hoverPos).Magnitude

                        AttackTarget = mob
                        -- ดึงตัวที่เก็บแล้วมาที่ตัวแรกตลอด
                        local holder = FirstMob and Gathered[FirstMob] and isEnemyMob(FirstMob)
                            and FirstMob:FindFirstChild("HumanoidRootPart")
                        PosMon = holder and holder.CFrame or nil
                        equipWeapon(mob)

                        if dist > 4 then
                            travelTo(myRun, hoverCF, function()
                                -- หยุดบินถ้าเป้าตาย หรือเปลี่ยนไปตัวที่ใกล้กว่าแล้ว
                                return not isAlive(mob) or (FirstMob ~= nil and FirstMob ~= mob) or not hasActiveQuest()
                            end)
                        elseif not IsTweening then
                            ensureHoverVelocity(root)
                            root.AssemblyLinearVelocity = Vector3.zero
                            root.AssemblyAngularVelocity = Vector3.zero
                            root.CFrame = hoverCF
                        end

                    end
                else
                    AttackTarget = nil
                    PosMon = nil
                    local waitPos = getWaitPos(quest)
                    root = getCharacterRoot()
                    if waitPos and root then
                        if (root.Position - waitPos).Magnitude > 8 then
                            local lastLook = 0
                            travelTo(myRun, CFrame.new(waitPos), function()
                                local t = os.clock()
                                if t - lastLook < 0.2 then return false end
                                lastLook = t
                                return findNearestMob(quest.MobName) ~= nil
                            end)
                        else
                            ensureHoverVelocity(root)
                        end
                    end
                end
            end
        end

        RunService.Heartbeat:Wait()
    end

    if myRun == FarmRun then
        FarmMobName = nil
        AttackTarget = nil
        NameM = nil
        PosMon = nil
        clearPullState()
        if not AutoSecondSeaEnabled then
            setFlyHighlight(false)
            stopTween()
        end
    end
end

function farmLoop(myRun)
    local lastWarn = 0
    while FarmEnabled and myRun == FarmRun do
        local ok, err = pcall(farmLoopInner, myRun)
        if ok then return end
        if os.clock() - lastWarn > 5 then
            lastWarn = os.clock()
            warn("[Crystal] farm error (รีสตาร์ทอัตโนมัติ):", err)
        end
        IsTweening = false
        if ActiveTween then
            pcall(function() ActiveTween:Cancel() end)
            ActiveTween = nil
        end
        task.wait(0.5)
    end
end

-- =====================================================================
-- ฟังก์ชันทำเควสไปโลก 2 (Second Sea)
-- =====================================================================
local DetectiveFallbackPos = Vector3.new(4850.5, 7.2, 716.8)
local IceAdmiralFallbackPos = Vector3.new(1347.0, 38.0, -1325.0)
local IceDoorCFrame = CFrame.new(
    1288.73328, 35.8959961, -1361.06274,
    -0.70963943, 0, -0.704565167,
    0, 1, 0,
    0.704565167, 0, -0.70963943
)

function getIceDoor()
    local map = workspace:FindFirstChild("Map")
    local ice = map and map:FindFirstChild("Ice")
    if not ice then return nil end
    return ice:FindFirstChild("Door") or ice:FindFirstChildWhichIsA("BasePart", true)
end

function isDoorOpen(door)
    if not door or not door.Parent then return true end
    if door:IsA("BasePart") then
        return (not door.CanCollide) or door.Transparency >= 0.85
    end
    for _, d in ipairs(door:GetDescendants()) do
        if d:IsA("BasePart") and d.CanCollide and d.Transparency < 0.85 then
            return false
        end
    end
    return true
end

function findKeyTool()
    local char = LocalPlayer.Character
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    for _, container in ipairs({ char, backpack }) do
        if container then
            for _, item in ipairs(container:GetChildren()) do
                if item:IsA("Tool") and (item.Name == "Key" or string.find(string.lower(item.Name), "key", 1, true)) then
                    return item
                end
            end
        end
    end
    return nil
end

function equipKey()
    local hum = getHumanoid()
    local char = LocalPlayer.Character
    local keyTool = findKeyTool()
    if not hum or not char or not keyTool then return false end
    if keyTool.Parent ~= char then
        pcall(function() hum:EquipTool(keyTool) end)
    end
    return true
end

function isSecondSeaQuestCompleted(force)
    if Sea ~= 1 then
        SecondSeaDone = true
        return true
    end
    if SecondSeaDone and not force then
        return true
    end

    local now = os.clock()
    if not force and now - LastProgressCheck < 5 then
        return CachedProgress == 2 or CachedProgress == true
    end
    LastProgressCheck = now

    local ok, res = invoke(4, "DressrosaQuestProgress", "Detective")
    if ok then
        CachedProgress = res
        if res == 2 or res == true or (type(res) == "string" and (string.lower(res) == "done" or string.lower(res) == "completed")) then
            SecondSeaDone = true
            return true
        end
    end

    return false
end

function travelToDetective(runId)
    local detPos = DetectiveFallbackPos
    local root = getCharacterRoot()
    if root and (root.Position - detPos).Magnitude > 10 then
        travelTo(runId, CFrame.new(detPos + Vector3.new(0, 3, 0)), function()
            return not AutoSecondSeaEnabled or runId ~= AutoSecondSeaRun or isSecondSeaQuestCompleted(false)
        end)
    end
end

function unlockIceDoorWithKey(runId)
    local keyTool = findKeyTool()
    local door = getIceDoor()
    if not keyTool and isDoorOpen(door) then
        return true
    end

    SecondSeaBusyKey = true
    local tStart = os.clock()
    local lastReEquip = 0
    local unlocked = false

    while AutoSecondSeaEnabled and runId == AutoSecondSeaRun and os.clock() - tStart < 45 do
        if isSecondSeaQuestCompleted(false) then
            unlocked = true
            break
        end

        door = getIceDoor()
        keyTool = findKeyTool()

        if isDoorOpen(door) and not keyTool then
            unlocked = true
            break
        end

        local root = getCharacterRoot()
        if root then
            if (root.Position - IceDoorCFrame.Position).Magnitude > 5 then
                if keyTool then
                    equipKey()
                end
                travelTo(runId, IceDoorCFrame, function()
                    local d = getIceDoor()
                    return not AutoSecondSeaEnabled or runId ~= AutoSecondSeaRun or (isDoorOpen(d) and not findKeyTool())
                end)
            else
                ensureHoverVelocity(root)
                root.AssemblyLinearVelocity = Vector3.zero
                root.CFrame = IceDoorCFrame

                if keyTool and os.clock() - lastReEquip >= 3 then
                    lastReEquip = os.clock()
                    local hum = getHumanoid()
                    if hum then
                        pcall(function() hum:UnequipTools() end)
                        task.wait(0.25)
                        keyTool = findKeyTool()
                        if keyTool then
                            pcall(function() hum:EquipTool(keyTool) end)
                        end
                    end
                end
            end
        end

        if isDoorOpen(door) and os.clock() - tStart > 1.5 then
            unlocked = true
            break
        end

        task.wait(0.2)
    end

    SecondSeaBusyKey = false
    return unlocked or isDoorOpen(getIceDoor())
end

function doSecondSeaQuest(runId)
    if Sea ~= 1 or getPlayerLevel() < 700 then return end
    if isSecondSeaQuestCompleted(false) then return end

    SecondSeaBusyKey = false

    local progress = CachedProgress
    if progress == nil then
        local ok, res = invoke(4, "DressrosaQuestProgress", "Detective")
        if ok then
            progress = res
            CachedProgress = res
        end
    end

    if progress == 2 then
        SecondSeaDone = true
        return
    end

    if progress ~= 1 then
        travelToDetective(runId)
        if not AutoSecondSeaEnabled or runId ~= AutoSecondSeaRun then return end
        invoke(4, "DressrosaQuestProgress", "Detective")
        task.wait(0.6)
    end

    if isSecondSeaQuestCompleted(false) then return end

    if findKeyTool() or not isDoorOpen(getIceDoor()) then
        unlockIceDoorWithKey(runId)
        task.wait(0.4)
    end

    if not AutoSecondSeaEnabled or runId ~= AutoSecondSeaRun or isSecondSeaQuestCompleted(false) then return end

    local tStart = os.clock()
    local defeatedBoss = false

    while AutoSecondSeaEnabled and runId == AutoSecondSeaRun and os.clock() - tStart < 180 do
        local boss = findIceAdmiral()
        local root = getCharacterRoot()

        if not boss then
            AttackTarget = nil
            local waitCF = CFrame.new(IceAdmiralFallbackPos + Vector3.new(0, FarmHeightOffset, 0))
            if root and (root.Position - waitCF.Position).Magnitude > 16 then
                travelTo(runId, waitCF, function()
                    return not AutoSecondSeaEnabled or runId ~= AutoSecondSeaRun or findIceAdmiral() ~= nil
                end)
            else
                ensureHoverVelocity(root)
            end
            task.wait(1)
            if defeatedBoss or (os.clock() - tStart > 25 and not findIceAdmiral()) then
                break
            end
        else
            local part = getHitPart(boss)
            if part and root then
                local hoverCF = CFrame.new(part.Position + Vector3.new(FarmOffsetX, FarmHeightOffset, FarmOffsetZ))
                if (root.Position - hoverCF.Position).Magnitude > 6 then
                    travelTo(runId, hoverCF, function()
                        return not AutoSecondSeaEnabled or runId ~= AutoSecondSeaRun or not isAlive(boss)
                    end)
                else
                    ensureHoverVelocity(root)
                    root.CFrame = hoverCF
                end

                AttackTarget = boss
                equipWeapon(boss)
                local targets = collectTargets("Ice Admiral", true)
                if targets then
                    swing(targets)
                else
                    pcall(function()
                        RegisterAttack:FireServer(0.5, 1)
                        RegisterHit:FireServer(part, {}, nil, HitToken)
                    end)
                end

                local hum = boss:FindFirstChildOfClass("Humanoid")
                if not hum or hum.Health <= 0 then
                    defeatedBoss = true
                end
            end
            task.wait(AttackCfg.Fast and (AttackCfg.DelayMs / 1000) or 0.35)
        end
    end

    AttackTarget = nil
    if not AutoSecondSeaEnabled or runId ~= AutoSecondSeaRun then return end

    travelToDetective(runId)
    if not AutoSecondSeaEnabled or runId ~= AutoSecondSeaRun then return end

    invoke(4, "DressrosaQuestProgress", "Detective")
    SecondSeaDone = true
    task.wait(0.8)
    invoke(5, "TravelDressrosa")
end

-- =====================================================================
-- ตรรกะของ UI
-- =====================================================================
Logic.AutoHaki = function(v)
    AutoHakiEnabled = v
    AutoHakiRun += 1
    local myRun = AutoHakiRun
    if not v then return end

    task.spawn(function()
        while AutoHakiEnabled and myRun == AutoHakiRun do
            local char = LocalPlayer.Character
            if char and char:FindFirstChild("HumanoidRootPart") and not char:FindFirstChild("HasBuso") then
                invoke(3, "Buso")
            end
            task.wait(1)
        end
    end)
end

Logic.AutoDodge = function(v)
    Dodge.Enabled = v
    Dodge.Until = 0
    Dodge.Cooldown = 0
end

Logic.FarmToggle = function(v)
    FarmEnabled = v
    FarmRun += 1
    local myRun = FarmRun

    if not v then
        FarmMobName = nil
        AttackTarget = nil
        NameM = nil
        PosMon = nil
        clearPullState()
        if not AutoSecondSeaEnabled then
            setFlyHighlight(false)
            stopTween()
        end
        return
    end

    QuestNpcVisited = {}
    QuestIslandSince = {}
    QuestMismatchCount = {}
    setFlyHighlight(true)
    task.spawn(function()
        tryTravelToExpectedSea(myRun)
        if FarmEnabled and myRun == FarmRun then
            farmLoop(myRun)
        end
    end)
end

Logic.AutoSecondSea = function(v)
    AutoSecondSeaEnabled = v
    AutoSecondSeaRun += 1
    local myRun = AutoSecondSeaRun

    if not v then
        AttackTarget = nil
        SecondSeaBusyKey = false
        if not FarmEnabled then
            setFlyHighlight(false)
            stopTween()
        end
        return
    end

    if isSecondSeaQuestCompleted(true) then
        AutoSecondSeaEnabled = false
        pcall(function()
            CrystalUI:Notify({
                Title = "Auto Second Sea",
                Content = "ทำเควสไปโลก 2 เสร็จแล้ว ข้ามการทำงาน",
                Duration = 3,
                Type = "info",
            })
        end)
        return
    end

    setFlyHighlight(true)
    task.spawn(function()
        while AutoSecondSeaEnabled and myRun == AutoSecondSeaRun do
            if isSecondSeaQuestCompleted(false) then
                AutoSecondSeaEnabled = false
                break
            end
            if Sea == 1 and getPlayerLevel() >= 700 then
                pcall(doSecondSeaQuest, myRun)
            end
            task.wait(3)
        end
    end)
end

local StatBlock = {}

Logic.AutoStats = function(v)
    AutoStatsEnabled = v
    AutoStatsRun += 1
    local myRun = AutoStatsRun
    if not v then return end

    task.spawn(function()
        while AutoStatsEnabled and myRun == AutoStatsRun do
            local points = getStatPoints()
            if points > 0 then
                local list = {}
                for _, name in ipairs(SelectedStats) do
                    local arg = StatMap[name] or name
                    local blockedUntil = StatBlock[arg]
                    if not blockedUntil or os.clock() >= blockedUntil then
                        local lv = getStatLevel(arg)
                        if not lv or lv < MaxStat then
                            list[#list + 1] = {
                                arg = arg,
                                level = lv,
                                room = lv and (MaxStat - lv) or math.huge,
                            }
                        end
                    end
                end

                if #list > 0 then
                    local per = math.floor(points / #list)
                    local remainder = points % #list
                    for i, s in ipairs(list) do
                        if not AutoStatsEnabled or myRun ~= AutoStatsRun then break end
                        local amount = math.min(per + (i <= remainder and 1 or 0), s.room)
                        if amount > 0 then
                            invoke(3, "AddPoint", s.arg, amount)
                            task.wait(0.15)
                            local after = getStatLevel(s.arg)
                            if s.level and after and after <= s.level then
                                StatBlock[s.arg] = os.clock() + 30
                            end
                        end
                    end

                    if getStatPoints() >= points then
                        for _, s in ipairs(list) do
                            if not s.level then
                                StatBlock[s.arg] = os.clock() + 30
                            end
                        end
                    end
                end
            end
            task.wait(0.5)
        end
    end)
end

Logic.BuyHaki = function(title, arg)
    task.spawn(function()
        local replied = invoke(5, "BuyHaki", arg)
        CrystalUI:Notify({
            Title = "Shop",
            Content = replied and ("ส่งคำสั่งซื้อ " .. title .. " แล้ว") or "เซิร์ฟเวอร์ไม่ตอบกลับ",
            Duration = 3,
            Type = replied and "success" or "error",
        })
    end)
end

for name, a in pairs(Pending) do
    local fn = Logic[name]
    if fn then pcall(fn, table.unpack(a, 1, a.n)) end
end
table.clear(Pending)

local Stopped = false
function StopAll()
    if Stopped then return end
    Stopped = true

    FarmEnabled = false
    FarmRun += 1
    AutoSecondSeaEnabled = false
    AutoSecondSeaRun += 1
    AutoStatsEnabled = false
    AutoStatsRun += 1
    AutoHakiEnabled = false
    AutoHakiRun += 1
    BringMobEnabled = false
    SecondSeaBusyKey = false
    AttackTarget = nil
    NameM = nil
    PosMon = nil
    clearPullState()

    env.CrystalAttackLoop = (env.CrystalAttackLoop or 0) + 1
    env.CrystalBringLoop = (env.CrystalBringLoop or 0) + 1
    env.CrystalDodgeLoop = (env.CrystalDodgeLoop or 0) + 1
    Dodge.Enabled = false

    if AntiAfkConn then AntiAfkConn:Disconnect() AntiAfkConn = nil end

    pcall(setFlyHighlight, false)
    pcall(stopTween)
    pcall(setNoclip, false)
    if CharAddedConn then CharAddedConn:Disconnect() end
    if PartAddedConn then
        PartAddedConn:Disconnect()
        PartAddedConn = nil
    end
end

pcall(function()
    local origDestroy = Window.Destroy
    if type(origDestroy) == "function" then
        Window.Destroy = function(self, ...)
            StopAll()
            return origDestroy(self, ...)
        end
    end
end)

env.CrystalHubCleanup = function()
    StopAll()
    pcall(function() Window:Destroy() end)
end

function watchGui(g)
    g.Destroying:Connect(StopAll)
    g.AncestryChanged:Connect(function(_, newParent)
        if newParent == nil then StopAll() end
    end)
end

task.spawn(function()
    local best, bestCount, foundAt = nil, 0, nil
    for _ = 1, 24 do
        task.wait(0.5)
        if Stopped then return end
        for _, parent in ipairs(guiParents()) do
            local ok, kids = pcall(function() return parent:GetChildren() end)
            if ok then
                for _, g in ipairs(kids) do
                    if g:IsA("ScreenGui") and not GuiBefore[g] then
                        pcall(function()
                            local descendants = g:GetDescendants()
                            local ours = false
                            for _, d in ipairs(descendants) do
                                if d:IsA("TextLabel") and string.find(d.Text, "Crystal Hub", 1, true) then
                                    ours = true
                                    break
                                end
                            end
                            if ours and #descendants > bestCount then
                                best, bestCount = g, #descendants
                                foundAt = foundAt or os.clock()
                            end
                        end)
                    end
                end
            end
        end
        if foundAt and os.clock() - foundAt >= 2 then break end
    end

    if best then
        watchGui(best)
    else
        warn("[Crystal] ไม่พบ ScreenGui ของ UI ดักได้เฉพาะ Window:Destroy()")
    end
end)

Window:AddSettingsTab("Settings")

Window:SelectTab(1)
CrystalUI:Notify({
    Title = "Crystal Hub",
    Content = ("Loaded | Sea %d | %d quests"):format(Sea, #QuestList),
    Duration = 4,
    Type = "success",
})
