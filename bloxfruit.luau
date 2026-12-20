if not game:IsLoaded() then game.Loaded:Wait() end

-- เช็กว่าเลือกทีมแล้วหรือยัง ถ้ายังไม่เลือกค่อยยิงเลือกทีม
do
    local plr = game:GetService("Players").LocalPlayer
    local function hasTeam()
        local t = plr.Team
        return t ~= nil and (t.Name == "Pirates" or t.Name == "Marines")
    end

    -- รอสักครู่ให้ค่าทีมโหลดก่อนตัดสินว่ายังไม่เลือก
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

local function guiParents()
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

local CrystalUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/CrystalUI.luau"))()
CrystalUI:SetFont("Fredoka")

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

local FarmSettings = Window:Tab({ Title = "Farm Settings", Icon = "settings" })
FarmSettings:Section({ Title = "Weapon" })

local Main = Window:Tab({ Title = "Main", Icon = "home" })
Main:Section({ Title = "Combat / Farm" })

local StatsTab = Window:Tab({ Title = "Stats", Icon = "bar-chart-2" })
StatsTab:Section({ Title = "Auto Stats" })

local ShopTab = Window:Tab({ Title = "Shop", Icon = "shopping-cart" })
ShopTab:Section({ Title = "Haki" })

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local Net = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Net")
local RegisterAttack = Net:WaitForChild("RE/RegisterAttack")
local RegisterHit = Net:WaitForChild("RE/RegisterHit")
local CommF = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")

local HitToken = "21193a3f"
local TweenSpeed = 200
local MinTweenSpeed = 60
local FarmHeightOffset = 18
local FarmOffsetX = 0
local FarmOffsetZ = 0
local MaxStat = 2800
local QuestGrace = 2
local QuestRetryDelay = 3

local FarmEnabled = false
local FarmRun = 0
local BringMobEnabled = true
local BringRange = 300
local GatherRange = 130
local GatherEnabled = false -- true = บินไปตีมอนทีละตัวก่อนดึง, false = ดึงมาเฉยๆ ไม่ต้องบินไป
local GatherNearDist = 500
local NearSpeedMax = 450
local GatherNearSpeed = NearSpeedMax
local GatherMax = 5
local GatherHitTime = 0.1
local GatherTimeout = 6
local AttackRange = 100
local SelectedToolTip = "Melee"
local SelectedStats = { "Melee" }
local AutoStatsEnabled = false
local AutoStatsRun = 0
local AutoHakiEnabled = false
local AutoHakiRun = 0
local CurrentSpeed = TweenSpeed
local AttackMobName = nil
local FarmMobName = nil
local AttackPlayersEnabled = false
local AttackTarget = nil
local ActiveTween = nil
local LastQuestAttempt = 0
local HoverBV = nil
local IsTweening = false
local ActiveQuestKey = nil
local QuestStartFails = 0
local QuestNpcVisited = {}
local QuestRemoteTry = {}
local QuestIslandSince = {}
local QuestMismatchCount = {}
local LastMismatchCheck = 0
local QuestRemoteDelay = 1
local QuestDetectBroken = false
local LastEquip = 0
local StuckTimeout = 3
local IgnoreDuration = 15
local IgnoredMobs = setmetatable({}, { __mode = "k" })
local Attacking = false

local MultiAttack = {
    Enabled = true,
    MaxTargets = 5,
    MaxBatches = 6,
    Interval = 0.03,
    Burst = 3,
}

local StatMap = {
    Melee = "Melee",
    Defense = "Defense",
    Sword = "Sword",
    Gun = "Gun",
    ["Blox Fruit"] = "Demon Fruit",
}

local function invoke(timeout, ...)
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

local function normalizeMultiSelection(v)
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

local function getPlayerLevel()
    local data = LocalPlayer:FindFirstChild("Data")
    local level = data and data:FindFirstChild("Level")
    return level and tonumber(level.Value) or 1
end

local function getStatPoints()
    local data = LocalPlayer:FindFirstChild("Data")
    local points = data and data:FindFirstChild("Points")
    return points and tonumber(points.Value) or 0
end

local function getStatLevel(statArg)
    local data = LocalPlayer:FindFirstChild("Data")
    local stats = data and data:FindFirstChild("Stats")
    local stat = stats and stats:FindFirstChild(statArg)
    local level = stat and stat:FindFirstChild("Level")
    return level and tonumber(level.Value) or nil
end

local function getCharacterRoot()
    local char = LocalPlayer.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function getHumanoid()
    local char = LocalPlayer.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end

local function isAlive(model)
    local hum = model and model:FindFirstChildOfClass("Humanoid")
    return hum ~= nil and hum.Health > 0
end

local function hasEscapeKey(mob)
    if not mob then return false end
    if mob:GetAttribute("EscapeKey") ~= nil or mob:FindFirstChild("EscapeKey") then
        return true
    end
    local hum = mob:FindFirstChildOfClass("Humanoid")
    if hum and (hum:GetAttribute("EscapeKey") ~= nil or hum:FindFirstChild("EscapeKey")) then
        return true
    end
    local hrp = mob:FindFirstChild("HumanoidRootPart")
    if hrp and (hrp:GetAttribute("EscapeKey") ~= nil or hrp:FindFirstChild("EscapeKey")) then
        return true
    end
    return false
end

local function getHitPart(model)
    return model:FindFirstChild("HumanoidRootPart")
        or model:FindFirstChild("LeftLowerLeg")
        or model:FindFirstChild("UpperTorso")
        or model:FindFirstChild("Head")
end

local function getNpcPosByName(npcName)
    if not npcName then return nil end
    local npcs = workspace:FindFirstChild("NPCs")
    local npc = npcs and npcs:FindFirstChild(npcName)
    if not npc then return nil end

    if npc:IsA("BasePart") then
        return npc.Position + Vector3.new(0, 4, 0)
    elseif npc:IsA("Model") then
        local root = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChildWhichIsA("BasePart")
        if root then
            return root.Position + Vector3.new(0, 4, 0)
        end
        return npc:GetPivot().Position + Vector3.new(0, 4, 0)
    end
    return nil
end

local SeaByPlace = { [2753915549] = 1, [4442272183] = 2, [7449423635] = 3 }
local Sea = SeaByPlace[game.PlaceId] or 1
local SeaLevelRange = { [1] = { 0, 699 }, [2] = { 700, 1499 }, [3] = { 1500, 9999 } }

local NpcFallback = {
    BanditQuest1   = { Npc = "Bandit Quest Giver",    Pos = Vector3.new(1059.37, 15.45, 1550.42) },
    JungleQuest    = { Npc = "Adventurer",            Pos = Vector3.new(-1598.08, 35.55, 153.37) },
    BuggyQuest1    = { Npc = "Pirate Adventurer",     Pos = Vector3.new(-1141.07, 4.75, 3827.62) },
    DesertQuest    = { Npc = "Desert Adventurer",     Pos = Vector3.new(894.48, 5.45, 4390.38) },
    SnowQuest      = { Npc = "Villager",              Pos = Vector3.new(1389.74, 88.15, -1298.90) },
    MarineQuest2   = { Npc = "Marine Quest Giver",    Pos = Vector3.new(-5039.58, 27.35, 4324.68) },
    SkyQuest       = { Npc = "Sky Adventurer",        Pos = Vector3.new(-5406.29, 410.11, -694.04) },
    ImpelQuest     = { Npc = "Head Jailer" },
    PrisonerQuest  = { Npc = "Jailor", Alt = { "Jail Keeper" }, Pos = Vector3.new(5308.93, 1.65, 474.99) },
    ColosseumQuest = { Npc = "Colosseum Quest Giver", Pos = Vector3.new(-1580.04, 6.35, -2986.47) },
    MagmaQuest     = { Npc = "The Mayor", Alt = { "Magma Quest Giver" }, Pos = Vector3.new(-5313.37, 10.95, 8515.29) },
    FishmanQuest   = { Npc = "King Neptune",          Pos = Vector3.new(61122.65, 18.49, 1569.39) },
    SkyExp1Quest   = { Npc = "Wysper",                Pos = Vector3.new(-4721.88, 843.87, -1949.96) },
    SkyExp2Quest   = { Npc = "Mole", Alt = { "Sky Quest Giver 2" }, Pos = Vector3.new(-7906.81, 5635.98, -1411.98) },
    FountainQuest  = { Npc = "Freezeburg", Alt = { "Freezeburg Quest Giver" }, Pos = Vector3.new(5258.27, 38.52, 4050.03) },
}

local function cleanMobName(n)
    return (tostring(n):gsub("%s*%[Lv%.?%s*%d+%]", ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function buildQuestList()
    local list = {}
    local ok, mod = pcall(function()
        return require(ReplicatedStorage:WaitForChild("Quests", 10))
    end)
    if not ok or type(mod) ~= "table" then
        warn("[Crystal] อ่าน module Quests ไม่ได้:", mod)
        return list
    end
    local lo, hi = SeaLevelRange[Sea][1], SeaLevelRange[Sea][2]
    for questName, tiers in pairs(mod) do
        if type(tiers) == "table" then
            for questId, q in pairs(tiers) do
                if type(q) == "table" and type(q.Task) == "table" and tonumber(q.LevelReq) then
                    local mob, count = next(q.Task)
                    local lv = tonumber(q.LevelReq)
                    if mob and (tonumber(count) or 0) > 1 and lv >= lo and lv <= hi then
                        table.insert(list, {
                            QuestName = questName,
                            QuestId = questId,
                            MinLevel = lv,
                            MobName = cleanMobName(mob),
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

local function getSpawnPos(mobName)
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

local NpcGuessCache = {}
local NpcGuessFail = {}

local function guessNpcFromSpawn(quest)
    if NpcGuessCache[quest.QuestName] then return NpcGuessCache[quest.QuestName] end
    if NpcGuessFail[quest.QuestName] and os.clock() < NpcGuessFail[quest.QuestName] then return nil end

    local spawnPos = getSpawnPos(quest.MobName)
    local npcs = workspace:FindFirstChild("NPCs")
    if not spawnPos or not npcs then
        NpcGuessFail[quest.QuestName] = os.clock() + 10
        return nil
    end

    local best, bestDist = nil, 600
    for _, npc in ipairs(npcs:GetChildren()) do
        if string.find(npc.Name:lower(), "quest") then
            local p = npc:IsA("Model") and npc:GetPivot().Position or (npc:IsA("BasePart") and npc.Position)
            if p then
                local d = (p - spawnPos).Magnitude
                if d < bestDist then best, bestDist = p, d end
            end
        end
    end

    if best then
        NpcGuessCache[quest.QuestName] = best
    else
        NpcGuessFail[quest.QuestName] = os.clock() + 10
    end
    return best
end

-- หา NPC เควสที่โหลดอยู่ในแมพตอนนี้ (ตามชื่อ แล้วค่อยหาตัวที่ชื่อมี quest ใกล้จุดเกิดมอน)
local function findQuestNpcLive(quest)
    local fb = NpcFallback[quest.QuestName]
    if fb then
        local live = getNpcPosByName(fb.Npc)
        if live then return live end
        if fb.Alt then
            for _, alt in ipairs(fb.Alt) do
                live = getNpcPosByName(alt)
                if live then return live end
            end
        end
    end
    local npcs = workspace:FindFirstChild("NPCs")
    local spawnPos = getSpawnPos(quest.MobName)
    if npcs and spawnPos then
        local best, bestDist = nil, 600
        for _, npc in ipairs(npcs:GetChildren()) do
            if string.find(npc.Name:lower(), "quest") then
                local p = npc:IsA("Model") and npc:GetPivot().Position or (npc:IsA("BasePart") and npc.Position)
                if p then
                    local d = (p - spawnPos).Magnitude
                    if d < bestDist then best, bestDist = p, d end
                end
            end
        end
        if best then return best + Vector3.new(0, 4, 0) end
    end
    return nil
end

local function getQuestNpcPos(quest)
    local fb = NpcFallback[quest.QuestName]
    local liveNpc = findQuestNpcLive(quest)
    if liveNpc then return liveNpc, true end
    -- หลัง Update 30 (Sea 1 Rework) เกาะถูกสร้างใหม่ พิกัดเก่าอาจผิด จึงเดาจากจุดเกิดมอนก่อน
    local guess = guessNpcFromSpawn(quest)
    if guess then return guess + Vector3.new(0, 4, 0), false end
    if fb and fb.Pos then return fb.Pos + Vector3.new(0, 4, 0), false end
    return nil, false
end

local QuestChoiceLevel, QuestChoice = nil, nil

local function getQuestForLevel()
    local lv = getPlayerLevel()
    if QuestChoice and QuestChoiceLevel == lv then return QuestChoice end

    local chosen = QuestList[1]
    for _, q in ipairs(QuestList) do
        if lv >= q.MinLevel then chosen = q else break end
    end
    if not chosen then return nil end

    local fb = NpcFallback[chosen.QuestName]
    chosen.NpcName = fb and fb.Npc or nil
    QuestChoiceLevel, QuestChoice = lv, chosen
    return chosen
end

local function DumpNpcs()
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

print(("[Crystal] Sea %d | โหลดเควส %d รายการ"):format(Sea, #QuestList))

local QuestWindowPaths = {
    { "HUDRoot", "Root", "HUD", "CoreSafeArea", "QuestWindow" },
    { "Main", "Quest" },
}

local function findPath(root, path)
    local cur = root
    for _, name in ipairs(path) do
        cur = cur and cur:FindFirstChild(name)
        if not cur then return nil end
    end
    return cur
end

local function isGuiChainVisible(obj)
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

local function readQuestWindow()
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

local function invalidateQuestCache()
    ActiveQuestCache.t = 0
end

-- อ่านข้อความทั้งหมดในหน้าต่างเควส (เช่น "Defeat 8 Prisoners (5/8)") คืน nil ถ้าอ่านไม่ได้
local function readQuestWindowText()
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

local function questTextMatches(quest)
    local text = readQuestWindowText()
    if not text then return true end
    return string.find(text, string.lower(quest.MobName), 1, true) ~= nil
end

local function hasActiveQuest(force)
    local now = os.clock()
    if not force and now - ActiveQuestCache.t < 0.25 then
        return ActiveQuestCache.value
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

local function rebuildCharParts(char)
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

local function setNoclip(state)
    state = state and true or false
    if state == NoclipOn then return end
    NoclipOn = state

    if state then
        NoclipConn = RunService.Stepped:Connect(function()
            for part in pairs(CharParts) do
                if part.Parent then
                    if OrigCollide[part] == nil then OrigCollide[part] = part.CanCollide end
                    part.CanCollide = false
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
local function setFlyHighlight(state)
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

local function clearHoverVelocity()
    if HoverBV then
        HoverBV:Destroy()
        HoverBV = nil
    end
    local root = getCharacterRoot()
    if root then
        local old = root:FindFirstChild("CrystalHoverBV")
        if old then old:Destroy() end
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
    end
    local hum = getHumanoid()
    if hum then
        hum.PlatformStand = false
        hum.AutoRotate = true
    end
end

local function ensureHoverVelocity(root)
    if not root then return end
    local hum = getHumanoid()
    if hum then
        hum.PlatformStand = false
        hum.Sit = false
        hum.AutoRotate = false
    end
    if HoverBV and HoverBV.Parent == root then
        HoverBV.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        HoverBV.Velocity = Vector3.zero
        return
    end
    clearHoverVelocity()
    local bv = Instance.new("BodyVelocity")
    bv.Name = "CrystalHoverBV"
    bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bv.P = 1e5
    bv.Velocity = Vector3.zero
    bv.Parent = root
    HoverBV = bv
end

local function stopTween()
    IsTweening = false
    if ActiveTween then
        ActiveTween:Cancel()
        ActiveTween = nil
    end
    clearHoverVelocity()
    setNoclip(false)
end

local function tweenTo(runId, targetCFrame, trackNpcName, abortFn)
    if runId ~= FarmRun or not FarmEnabled then return false end

    local root = getCharacterRoot()
    if not root then return false end

    if ActiveTween then
        ActiveTween:Cancel()
        ActiveTween = nil
    end

    IsTweening = true
    setNoclip(true)
    ensureHoverVelocity(root)

    local currentTarget = targetCFrame
    local startPos, t0, duration
    local done = false
    local conn, myTween

    local function launch()
        root = getCharacterRoot()
        if not root then return false end
        if conn then
            conn:Disconnect()
            conn = nil
        end
        if myTween then
            myTween:Cancel()
            myTween = nil
        end
        startPos = root.Position
        t0 = os.clock()
        local dist = (startPos - currentTarget.Position).Magnitude
        local speed = CurrentSpeed
        if dist <= GatherNearDist then
            speed = math.max(CurrentSpeed, GatherNearSpeed)
        end
        duration = math.max(dist / speed, 0.05)
        done = false

        local tw = TweenService:Create(root, TweenInfo.new(duration, Enum.EasingStyle.Linear), { CFrame = currentTarget })
        myTween = tw
        ActiveTween = tw
        conn = tw.Completed:Connect(function(state)
            if tw == myTween and state == Enum.PlaybackState.Completed then
                done = true
            end
        end)
        tw:Play()
        return true
    end

    if not launch() then
        IsTweening = false
        return false
    end

    local switchedToModel = false
    local pullbacks = 0
    local finished = false

    while FarmEnabled and runId == FarmRun do
        if done then
            finished = true
            break
        end
        root = getCharacterRoot()
        if not root then break end
        if abortFn and abortFn() then break end
        ensureHoverVelocity(root)

        if trackNpcName and not switchedToModel then
            local livePos
            if type(trackNpcName) == "function" then
                livePos = trackNpcName()
            else
                livePos = getNpcPosByName(trackNpcName)
            end
            if livePos then
                switchedToModel = true
                currentTarget = CFrame.new(livePos)
                launch()
            end
        end

        local alpha = math.clamp((os.clock() - t0) / duration, 0, 1)
        local expected = startPos:Lerp(currentTarget.Position, alpha)
        if (root.Position - expected).Magnitude > 45 then
            pullbacks += 1
            CurrentSpeed = math.max(MinTweenSpeed, CurrentSpeed * 0.7)
            GatherNearSpeed = math.max(MinTweenSpeed, GatherNearSpeed * 0.7)
            if pullbacks > 6 then break end
            launch()
        end

        RunService.Heartbeat:Wait()
    end

    if finished and pullbacks == 0 then
        CurrentSpeed = math.min(TweenSpeed, CurrentSpeed + 15)
        GatherNearSpeed = math.min(NearSpeedMax, GatherNearSpeed + 30)
    end

    if conn then conn:Disconnect() end
    if myTween then myTween:Cancel() end
    if ActiveTween == myTween then
        ActiveTween = nil
        IsTweening = false
    end
    return finished
end

local CharAddedConn = LocalPlayer.CharacterAdded:Connect(function(char)
    HoverBV = nil
    AttackMobName = nil
    AttackTarget = nil
    rebuildCharParts(char)
    char:WaitForChild("HumanoidRootPart", 10)
    task.wait(0.5)
    if FarmEnabled then
        setFlyHighlight(true)
    end
end)
rebuildCharParts(LocalPlayer.Character)

local function equipWeapon()
    local now = os.clock()
    if now - LastEquip < 0.5 then return end
    LastEquip = now

    local char = LocalPlayer.Character
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    if not char or not backpack then return end

    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    local wanted = string.lower(SelectedToolTip)

    for _, tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") and string.lower(tostring(tool.ToolTip)) == wanted then
            return
        end
    end

    for _, tool in ipairs(backpack:GetChildren()) do
        if tool:IsA("Tool") and string.lower(tostring(tool.ToolTip)) == wanted then
            hum:EquipTool(tool)
            return
        end
    end
end

local function findNearestMob(mobName)
    local root = getCharacterRoot()
    local enemies = workspace:FindFirstChild("Enemies")
    if not root or not enemies then return nil end

    local best, bestDist = nil, math.huge
    for _, mob in ipairs(enemies:GetChildren()) do
        local ignoredUntil = IgnoredMobs[mob]
        if mob:IsA("Model") and isAlive(mob) and (not mobName or mob.Name == mobName)
            and not (ignoredUntil and os.clock() < ignoredUntil) and not hasEscapeKey(mob) then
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

local BringPoint = nil
local Gathering = false
local HitMobs = setmetatable({}, { __mode = "k" })
local GatherTried = setmetatable({}, { __mode = "k" })
local GatherDone = false
local GatherQueue = {}
local GatherAnchor = nil
local GatherMobName = nil
local GatherStartT = 0
local GatherHitT = nil
local GatherHeadMob = nil
local GatherLastPos = nil
local GatherFixed = nil
local GatherFixedFor = nil
local GatherHeadHp = 0
local GatherCheckAt = 0
local LockMob = nil
local LockCF = nil
-- ระบบมอนตีไม่เข้า: วาปกลับที่เดิม -> บินไปตีเอง -> ค่อยดึงใหม่
local MobHome = setmetatable({}, { __mode = "k" })
local NoBring = setmetatable({}, { __mode = "k" })
local PullWatch = setmetatable({}, { __mode = "k" })
local RetryCount = setmetatable({}, { __mode = "k" })
local RetryQueue = {}
local RetryMob = nil
local RetryHp = 0
local RetryStart = 0
local PullFailTime = 1.5
local TargetFailTime = 2
local TargetWatch = { mob = nil, hp = 0, t = 0 }
local RetryTimeout = 6
local MaxRetry = 3
local AllowAttackEveryTime = false -- true = ดึงมอนมารวมก่อน แล้วค่อยตี
local PullTarget = nil
local PullSince = 0
local PullSettle = 0.2

local function claimNetworkOwnership()
    pcall(function() sethiddenproperty(LocalPlayer, "SimulationRadius", math.huge) end)
    pcall(function() LocalPlayer.MaximumSimulationRadius = math.huge end)
end

local function isIgnored(mob)
    if hasEscapeKey(mob) then return true end
    local untilTime = IgnoredMobs[mob]
    return untilTime ~= nil and os.clock() < untilTime
end

local function bringAll(mobName)
    local enemies = workspace:FindFirstChild("Enemies")
    if not enemies or not BringPoint then return end
    if RetryMob then return end -- กำลังบินไปตีมอนที่ตีไม่เข้า หยุดดึงชั่วคราว

    -- ล็อกมอนตัวแรก: จำตำแหน่งตัวที่เลือกเป็นเป้าไว้ครั้งเดียว แล้วตรึงมันไว้ที่จุดนั้นจนกว่าจะตาย
    local tHrp = AttackTarget and AttackTarget.Parent and AttackTarget:FindFirstChild("HumanoidRootPart")
    if tHrp and isAlive(AttackTarget) then
        if LockMob ~= AttackTarget or not LockCF then
            LockMob = AttackTarget
            LockCF = tHrp.CFrame
        end
        tHrp.AssemblyLinearVelocity = Vector3.zero
        tHrp.AssemblyAngularVelocity = Vector3.zero
        tHrp.CFrame = LockCF
    elseif LockMob and not (LockMob.Parent and isAlive(LockMob)) then
        LockMob = nil
        LockCF = nil
    end
    local PosMon = GatherFixed or LockCF or BringPoint
    local origin = GatherAnchor or PosMon.Position

    for _, v in ipairs(enemies:GetChildren()) do
        if v.Name == mobName and (v ~= AttackTarget or GatherFixed) and not isIgnored(v) and not NoBring[v] then
            local hum = v:FindFirstChildOfClass("Humanoid")
            local hrp = v:FindFirstChild("HumanoidRootPart")
            local wasHit = (not GatherEnabled) or HitMobs[v] or (hum and hum.Health < hum.MaxHealth)
            if hum and wasHit and hum.Health > 0 and hrp and (hrp.Position - origin).Magnitude <= BringRange then
                if not MobHome[v] then MobHome[v] = hrp.CFrame end

                -- ตรวจว่ามอนที่ดึงมาโดนตีจริงไหม ถ้าเลือดไม่ลดเกินเวลาที่กำหนด = ตีไม่เข้า
                local now = os.clock()
                local w = PullWatch[v]
                if not w then
                    PullWatch[v] = { hp = hum.Health, t = now }
                elseif hum.Health < w.hp or not Attacking then
                    w.hp = hum.Health
                    w.t = now
                elseif now - w.t > PullFailTime then
                    PullWatch[v] = nil
                    NoBring[v] = true
                    RetryCount[v] = (RetryCount[v] or 0) + 1
                    if MobHome[v] then
                        hrp.AssemblyLinearVelocity = Vector3.zero
                        hrp.CFrame = MobHome[v] -- วาปกลับตำแหน่งเดิม
                    end
                    if RetryCount[v] > MaxRetry then
                        IgnoredMobs[v] = os.clock() + IgnoreDuration -- ลองหลายรอบแล้วไม่ได้ ข้ามตัวนี้ไปก่อน
                    else
                        RetryQueue[#RetryQueue + 1] = v
                    end
                    continue
                end

                for _, part in ipairs(v:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
                -- ดึงมาซ้อนจุดเดียวกับมอนตัวแรก และตัดแรงเคลื่อนที่ ไม่ให้เดินหนี/ถูกฟิสิกส์ดีดออกนอกระยะตี
                hrp.AssemblyLinearVelocity = Vector3.zero
                hrp.AssemblyAngularVelocity = Vector3.zero
                hrp.CFrame = PosMon
            end
        end
    end

    if PullTarget ~= AttackTarget then
        PullTarget = AttackTarget
        PullSince = os.clock()
    end
end

-- ถ้าเปิด Allow Attack Every time: ต้องดึงมอนรอบแรกของเป้าหมายนี้เสร็จ + รอให้มอนเข้าที่ก่อนถึงจะตี
local function pullReady()
    if not AllowAttackEveryTime or not BringMobEnabled or RetryMob or not AttackTarget then
        return true
    end
    return PullTarget == AttackTarget and os.clock() - PullSince >= PullSettle
end

local function resetGather()
    GatherFixed = nil
    GatherFixedFor = nil
    GatherLastPos = nil
    LockMob = nil
    LockCF = nil
    table.clear(NoBring)
    table.clear(PullWatch)
    table.clear(RetryCount)
    RetryQueue = {}
    RetryMob = nil
    PullTarget = nil
    TargetWatch = { mob = nil, hp = 0, t = 0 }
    table.clear(HitMobs)
    table.clear(GatherTried)
    Gathering = false
    GatherDone = false
    GatherQueue = {}
    GatherAnchor = nil
    GatherMobName = nil
    GatherHitT = nil
end

local function countMobsNear(pos, mobName)
    local enemies = workspace:FindFirstChild("Enemies")
    if not enemies or not pos then return 0 end
    local n = 0
    for _, v in ipairs(enemies:GetChildren()) do
        if v.Name == mobName and isAlive(v) and not isIgnored(v) then
            local part = getHitPart(v)
            if part and (part.Position - pos).Magnitude <= GatherRange then
                n += 1
            end
        end
    end
    return n
end

local function countUntriedNear(pos, mobName, exclude)
    local enemies = workspace:FindFirstChild("Enemies")
    if not enemies or not pos then return 0 end
    local n = 0
    for _, v in ipairs(enemies:GetChildren()) do
        if v ~= exclude and v.Name == mobName and not GatherTried[v] and isAlive(v) and not isIgnored(v) then
            local part = getHitPart(v)
            if part and (part.Position - pos).Magnitude <= GatherRange then
                n += 1
            end
        end
    end
    return n
end

local function nearestMobTo(pos, mobName)
    local enemies = workspace:FindFirstChild("Enemies")
    if not enemies or not pos then return nil end
    local best, bestDist = nil, math.huge
    for _, v in ipairs(enemies:GetChildren()) do
        if v:IsA("Model") and v.Name == mobName and isAlive(v) and not isIgnored(v) then
            local part = getHitPart(v)
            if part then
                local d = (part.Position - pos).Magnitude
                if d < bestDist then
                    bestDist = d
                    best = v
                end
            end
        end
    end
    return best
end

-- เก็บมอนทุกตัวชื่อเดียวกันในระยะ GatherRange จากตัวแรก เรียงเส้นทางตัวใกล้สุดต่อกัน
local function startGather(first)
    local firstPart = getHitPart(first)
    if not firstPart then return end

    GatherFixed = nil
    GatherFixedFor = nil
    GatherAnchor = firstPart.Position
    GatherMobName = first.Name
    GatherHitT = nil
    GatherStartT = os.clock()
    GatherQueue = {}

    local enemies = workspace:FindFirstChild("Enemies")
    if not enemies then GatherDone = true return end

    local pool = {}
    for _, v in ipairs(enemies:GetChildren()) do
        if v ~= first and v.Name == first.Name and not GatherTried[v] and isAlive(v) and not isIgnored(v) then
            local part = getHitPart(v)
            if part and (part.Position - GatherAnchor).Magnitude <= GatherRange then
                pool[#pool + 1] = { mob = v, pos = part.Position }
            end
        end
    end

    if not GatherTried[first] then
        GatherQueue[1] = first
    end
    local cur = GatherAnchor
    while #pool > 0 and #GatherQueue < GatherMax do
        local bi, bd = 1, math.huge
        for i, e in ipairs(pool) do
            local d = (e.pos - cur).Magnitude
            if d < bd then bd = d bi = i end
        end
        cur = pool[bi].pos
        GatherQueue[#GatherQueue + 1] = pool[bi].mob
        table.remove(pool, bi)
    end

    if #GatherQueue == 0 or (#GatherQueue == 1 and GatherQueue[1] == first) then
        for _, m in ipairs(GatherQueue) do
            GatherTried[m] = true
        end
        GatherQueue = {}
        GatherDone = true
    else
        Gathering = true
    end
end

local function nextGatherTarget()
    while #GatherQueue > 0 do
        local m = GatherQueue[1]
        if m and m.Parent and isAlive(m) and not isIgnored(m) then
            local lp = getHitPart(m)
            if lp then
                GatherLastPos = lp.Position
                if #GatherQueue <= 1 and GatherFixedFor ~= m then
                    GatherFixedFor = m
                    GatherFixed = lp.CFrame
                end
            end
            if GatherHeadMob ~= m then
                local h = m:FindFirstChildOfClass("Humanoid")
                GatherHeadMob = m
                GatherHeadHp = h and h.Health or 0
            end
            return m
        end
        table.remove(GatherQueue, 1)
        GatherHitT = nil
        GatherStartT = os.clock()
    end
    return nil
end

local function gatherTick(attacking)
    local now = os.clock()
    local head = GatherQueue[1]
    local dropped = false
    if head then
        local hum = head:FindFirstChildOfClass("Humanoid")
        if hum then
            if GatherHeadMob ~= head then
                GatherHeadMob = head
                GatherHeadHp = hum.Health
            elseif hum.Health < GatherHeadHp then
                dropped = true
            end
        end
    end
    if attacking then
        GatherHitT = GatherHitT or now
    end
    if dropped then
        GatherHitT = GatherHitT or now
    end
    if dropped or (GatherHitT and now - GatherHitT >= GatherHitTime) or now - GatherStartT >= GatherTimeout then
        if GatherQueue[1] then
            GatherTried[GatherQueue[1]] = true
            if GatherHitT then
                HitMobs[GatherQueue[1]] = true
            end
        end
        table.remove(GatherQueue, 1)
        GatherHitT = nil
        GatherStartT = now
    end
end

local bringLoopId = (env.CrystalBringLoop or 0) + 1
env.CrystalBringLoop = bringLoopId
task.spawn(function()
    local lastClaim = 0
    while env.CrystalBringLoop == bringLoopId do
        if FarmEnabled and BringMobEnabled and (not Gathering or #GatherQueue <= 1) and AttackMobName and BringPoint then
            local now = os.clock()
            if now - lastClaim > 0.5 then
                lastClaim = now
                claimNetworkOwnership()
            end
            pcall(bringAll, AttackMobName)
        end
        task.wait()
    end
end)

local function hasToolEquipped()
    local char = LocalPlayer.Character
    return char ~= nil and char:FindFirstChildOfClass("Tool") ~= nil
end

local function collectTargets(mobName)
    local root = getCharacterRoot()
    local enemies = workspace:FindFirstChild("Enemies")
    if not root then return nil end

    local origin = root.Position
    local found = {}
    if enemies then
        for _, mob in ipairs(enemies:GetChildren()) do
            if mob:IsA("Model") and (not mobName or mob.Name == mobName) and isAlive(mob) and not isIgnored(mob) then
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
    if AttackPlayersEnabled then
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

local function swing(mobName)
    local targets = collectTargets(mobName)
    if not targets then return false end

    local size = MultiAttack.MaxTargets
    local ok = true
    local batches = 0
    for i = 1, #targets, size do
        batches += 1
        if batches > MultiAttack.MaxBatches then break end

        local last = math.min(i + size - 1, #targets)
        local primary = targets[i].part
        local extra = {}
        for j = i + 1, last do
            extra[#extra + 1] = { targets[j].mob, targets[j].part }
        end
        local count = last - i + 1

        local r = pcall(function()
            RegisterAttack:FireServer(0, count)
            RegisterHit:FireServer(primary, extra, nil, HitToken)
        end)
        ok = ok and r
    end
    return ok
end

local attackLoopId = (env.CrystalAttackLoop or 0) + 1
env.CrystalAttackLoop = attackLoopId
task.spawn(function()
    while env.CrystalAttackLoop == attackLoopId do
        if FarmEnabled and MultiAttack.Enabled then
            equipWeapon()
            if hasToolEquipped() and pullReady() then
                for _ = 1, MultiAttack.Burst do
                    swing(nil)
                end
            end
        end
        task.wait(MultiAttack.Interval)
    end
end)

local function farmLoop(myRun)
    local nextScan = 0

    while FarmEnabled and myRun == FarmRun do
        Attacking = false
        local quest = getQuestForLevel()
        FarmMobName = quest and quest.MobName or nil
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

            -- เควสที่ค้างอยู่ไม่ตรงกับเลเวลตอนนี้ (เช่นรับไว้เอง หรือรับค้างจากรอบก่อน): ยกเลิกแล้วรับใหม่
            if active and (QuestMismatchCount[questKey] or 0) < 2 and os.clock() - LastMismatchCheck > 2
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
                ActiveQuestKey = nil
                local npcPos, isModelLoaded = getQuestNpcPos(quest)
                local needFly = true -- บินไปหา NPC รับเควสทุกครั้ง
                -- ยังไม่เห็น NPC: บินไปที่เกาะ (จุดเกิดมอน) ก่อน พอ NPC โหลดขึ้นมาค่อยบินไปหา NPC
                local goal = npcPos
                if needFly and not isModelLoaded then
                    goal = getSpawnPos(quest.MobName) or npcPos
                end
                if goal or not needFly then
                    if needFly and (root.Position - goal).Magnitude > 12 then
                        local lastLook = 0
                        tweenTo(myRun, CFrame.new(goal), (not isModelLoaded) and function()
                            local t = os.clock()
                            if t - lastLook < 0.2 then return nil end
                            lastLook = t
                            return findQuestNpcLive(quest)
                        end or nil)
                    end
                    local delay = needFly and QuestRetryDelay or QuestRemoteDelay
                    local r2 = getCharacterRoot()
                    local liveNow = needFly and findQuestNpcLive(quest) or nil
                    local atNpc = liveNow and r2 and (r2.Position - liveNow).Magnitude <= 25
                    local atIsland = (not liveNow) and goal and r2 and (r2.Position - goal).Magnitude <= 30
                    if needFly and atIsland and not QuestIslandSince[questKey] then
                        QuestIslandSince[questKey] = os.clock()
                    end
                    local islandTimeout = QuestIslandSince[questKey] and os.clock() - QuestIslandSince[questKey] > 4
                    local readyToStart = (not needFly) or atNpc or islandTimeout
                    if FarmEnabled and myRun == FarmRun and readyToStart and (os.clock() - LastQuestAttempt) > delay then
                        LastQuestAttempt = os.clock()
                        if needFly then
                            QuestNpcVisited[questKey] = true
                        else
                            local t = QuestRemoteTry[questKey]
                            if not t or os.clock() - t.t > 10 then
                                t = { n = 0, t = os.clock() }
                                QuestRemoteTry[questKey] = t
                            end
                            t.n += 1
                            if t.n > 3 then
                                QuestNpcVisited[questKey] = nil
                                QuestRemoteTry[questKey] = nil
                            end
                        end
                        invoke(3, "StartQuest", quest.QuestName, quest.QuestId)
                        QuestIslandSince[questKey] = nil
                        ActiveQuestKey = questKey
                        invalidateQuestCache()

                        QuestStartFails += 1
                        if QuestStartFails >= 3 and not QuestDetectBroken then
                            QuestDetectBroken = true
                            warn("[Crystal] ตรวจสถานะเควสจาก UI ไม่ได้ ใช้สถานะภายในแทน")
                        end
                        task.wait(0.35)
                    end
                end
                active = hasActiveQuest(true)
            else
                ActiveQuestKey = ActiveQuestKey or questKey
            end

            if FarmEnabled and myRun == FarmRun then
                local now = os.clock()
                local mob = AttackTarget
                if not (mob and mob.Parent and isAlive(mob)) then
                    mob = nil
                end

                if not mob or (mob.Name ~= quest.MobName and now >= nextScan) then
                    nextScan = now + 0.5
                    local found = findNearestMob(quest.MobName)
                    if not found and not active then
                        found = findNearestMob(nil)
                    end
                    mob = found
                end

                if Gathering and not BringMobEnabled then
                    Gathering = false
                    GatherQueue = {}
                end
                if GatherDone and mob and now >= GatherCheckAt then
                    GatherCheckAt = now + 1
                    if mob.Name ~= GatherMobName then
                        table.clear(HitMobs)
                        table.clear(GatherTried)
                        GatherDone = false
                    else
                        local part = getHitPart(mob)
                        if part and countUntriedNear(part.Position, mob.Name, mob) > 0 then
                            GatherDone = false
                        end
                    end
                end
                if mob and GatherEnabled and BringMobEnabled and not Gathering and not GatherDone then
                    startGather(mob)
                end
                if Gathering then
                    mob = nextGatherTarget()
                    if not mob then
                        Gathering = false
                        GatherDone = true
                        mob = nearestMobTo(GatherLastPos or GatherAnchor, GatherMobName) or findNearestMob(quest.MobName)
                        if GatherFixed then
                            local r = getCharacterRoot()
                            if r then
                                r.AssemblyLinearVelocity = Vector3.zero
                                r.CFrame = GatherFixed + Vector3.new(FarmOffsetX, FarmHeightOffset, FarmOffsetZ)
                            end
                        end
                    end
                end

                -- มอนที่ตีไม่เข้า: บินไปหาแล้วตีเอง พอโดนตีหรือหมดเวลาค่อยปล่อยให้ดึงใหม่
                if not RetryMob then
                    while #RetryQueue > 0 do
                        local m = table.remove(RetryQueue, 1)
                        local mh = m and m.Parent and m:FindFirstChildOfClass("Humanoid")
                        if mh and mh.Health > 0 then
                            RetryMob = m
                            RetryHp = mh.Health
                            RetryStart = now
                            break
                        end
                    end
                end
                if RetryMob then
                    local rh = RetryMob.Parent and RetryMob:FindFirstChildOfClass("Humanoid")
                    if not rh or rh.Health <= 0 then
                        RetryMob = nil
                    elseif rh.Health < RetryHp then
                        -- ตีเข้าแล้ว ปล่อยให้กลับไปอยู่ในระบบดึงตามปกติ
                        NoBring[RetryMob] = nil
                        PullWatch[RetryMob] = nil
                        RetryMob = nil
                    elseif now - RetryStart > RetryTimeout then
                        -- บินไปหาแล้วยังตีไม่เข้า: วาปกลับทันที แล้วข้ามตัวนี้
                        local rr = RetryMob:FindFirstChild("HumanoidRootPart")
                        if rr and MobHome[RetryMob] then rr.CFrame = MobHome[RetryMob] end
                        IgnoredMobs[RetryMob] = now + IgnoreDuration
                        RetryMob = nil
                    else
                        mob = RetryMob
                    end
                end

                local mobRoot = mob and getHitPart(mob)
                if mob and mobRoot then
                    root = getCharacterRoot()
                    if root then
                        local hoverPos = mobRoot.Position + Vector3.new(FarmOffsetX, FarmHeightOffset, FarmOffsetZ)
                        local _, yaw, _ = root.CFrame:ToEulerAnglesYXZ()
                        local hoverCF = CFrame.new(hoverPos) * CFrame.Angles(0, yaw, 0)
                        local dist = (root.Position - hoverPos).Magnitude

                        AttackMobName = mob.Name
                        AttackTarget = mob
                        BringPoint = mobRoot.CFrame
                        equipWeapon()

                        if dist > 18 then
                            tweenTo(myRun, hoverCF, nil, function()
                                return not isAlive(mob)
                            end)
                            if Gathering then
                                GatherStartT = os.clock()
                            end
                        elseif not IsTweening then
                            ensureHoverVelocity(root)
                            root.AssemblyLinearVelocity = Vector3.zero
                            root.AssemblyAngularVelocity = Vector3.zero
                            root.CFrame = dist > 3 and root.CFrame:Lerp(hoverCF, 0.35) or hoverCF
                        end

                        Attacking = dist <= 25 and not IsTweening and hasToolEquipped()

                        -- มอนที่เราบินไปหาแล้วตีไม่เข้า: วาปกลับตำแหน่งเดิมทันที แล้วข้ามไปตัวอื่น
                        if not MobHome[mob] then MobHome[mob] = mobRoot.CFrame end
                        local th = mob:FindFirstChildOfClass("Humanoid")
                        if th then
                            if TargetWatch.mob ~= mob then
                                TargetWatch = { mob = mob, hp = th.Health, t = now }
                            elseif th.Health < TargetWatch.hp or not Attacking then
                                TargetWatch.hp = th.Health
                                TargetWatch.t = now
                            elseif now - TargetWatch.t > TargetFailTime then
                                mobRoot.AssemblyLinearVelocity = Vector3.zero
                                mobRoot.CFrame = MobHome[mob]
                                IgnoredMobs[mob] = now + IgnoreDuration
                                NoBring[mob] = true
                                if mob == RetryMob then RetryMob = nil end
                                AttackTarget = nil
                                LockMob = nil
                                LockCF = nil
                                TargetWatch = { mob = nil, hp = 0, t = 0 }
                            end
                        end
                        if Gathering then
                            gatherTick(Attacking)
                        end
                    end
                else
                    AttackMobName = nil
                    AttackTarget = nil
                    resetGather()
                    local waitPos = getSpawnPos(quest.MobName)
                    root = getCharacterRoot()
                    if waitPos and root then
                        if (root.Position - waitPos).Magnitude > 8 then
                            tweenTo(myRun, CFrame.new(waitPos))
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
        AttackMobName = nil
        FarmMobName = nil
        AttackTarget = nil
        resetGather()
        setFlyHighlight(false)
        stopTween()
    end
end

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

FarmSettings:Section({ Title = "Position Offset" })

FarmSettings:Slider({
    Title = "Offset X",
    Min = -100,
    Max = 100,
    Default = 0,
    Increment = 1,
    Flag = "FarmOffsetX",
    Callback = function(v)
        FarmOffsetX = v
    end,
})

FarmSettings:Slider({
    Title = "Offset Y (Height)",
    Min = -50,
    Max = 150,
    Default = FarmHeightOffset,
    Increment = 1,
    Flag = "FarmOffsetY",
    Callback = function(v)
        FarmHeightOffset = v
    end,
})

FarmSettings:Slider({
    Title = "Offset Z",
    Min = -100,
    Max = 100,
    Default = 0,
    Increment = 1,
    Flag = "FarmOffsetZ",
    Callback = function(v)
        FarmOffsetZ = v
    end,
})

FarmSettings:Section({ Title = "Bring Mob" })

FarmSettings:Toggle({
    Title = "Bring Mob",
    Default = true,
    Flag = "BringMob",
    Callback = function(v)
        BringMobEnabled = v
    end,
})

FarmSettings:Toggle({
    Title = "Allow Attack Every time",
    Desc = "ดึงมอนมารวมก่อน แล้วค่อยเริ่มตี",
    Default = false,
    Flag = "AllowAttackEveryTime",
    Callback = function(v)
        AllowAttackEveryTime = v
    end,
})

FarmSettings:Toggle({
    Title = "Allow Attack Players",
    Desc = "ตีผู้เล่นคนอื่นที่อยู่ใกล้ในระยะตี",
    Default = false,
    Flag = "AllowAttackPlayers",
    Callback = function(v)
        AttackPlayersEnabled = v
    end,
})

FarmSettings:Toggle({
    Title = "Auto Use Aura Haki",
    Default = false,
    Flag = "AutoAuraHaki",
    Callback = function(v)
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
    end,
})

Main:Toggle({
    Title = "auto farm",
    Desc = "เช็ก QuestWindow, รับเควส, Tween และตีเร็วสุด",
    Default = false,
    Flag = "AutoQuestTweenFarm",
    Callback = function(v)
        FarmEnabled = v
        FarmRun += 1
        local myRun = FarmRun

        if not v then
            AttackMobName = nil
            FarmMobName = nil
            AttackTarget = nil
            resetGather()
            setFlyHighlight(false)
            stopTween()
            return
        end

        QuestNpcVisited = {}
        QuestRemoteTry = {}
        QuestIslandSince = {}
        QuestMismatchCount = {}
        setFlyHighlight(true)
        claimNetworkOwnership()
        task.spawn(farmLoop, myRun)
    end,
})

StatsTab:Dropdown({
    Title = "Select Stat",
    Values = { "Melee", "Defense", "Sword", "Gun", "Blox Fruit" },
    Value = { "Melee" },
    Multi = true,
    Flag = "SelectStat",
    Callback = function(v)
        SelectedStats = normalizeMultiSelection(v)
    end,
})

local StatBlock = {}

StatsTab:Toggle({
    Title = "Auto Stats",
    Default = false,
    Flag = "AutoStats",
    Callback = function(v)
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
    end,
})

ShopTab:Button({
    Title = "Buy Aura Haki",
    Callback = function()
        task.spawn(function()
            local replied = invoke(5, "BuyHaki", "Buso")
            CrystalUI:Notify({
                Title = "Shop",
                Content = replied and "ส่งคำสั่งซื้อ Aura Haki แล้ว" or "เซิร์ฟเวอร์ไม่ตอบกลับ",
                Duration = 3,
                Type = replied and "success" or "error",
            })
        end)
    end,
})

local Stopped = false
local function StopAll()
    if Stopped then return end
    Stopped = true

    FarmEnabled = false
    FarmRun += 1
    AutoStatsEnabled = false
    AutoStatsRun += 1
    AutoHakiEnabled = false
    AutoHakiRun += 1
    BringMobEnabled = false
    MultiAttack.Enabled = false
    AttackMobName = nil
    AttackTarget = nil

    env.CrystalAttackLoop = (env.CrystalAttackLoop or 0) + 1
    env.CrystalBringLoop = (env.CrystalBringLoop or 0) + 1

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

local function watchGui(g)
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
