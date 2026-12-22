return function(ctx)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local State = ctx.State
local Remote = ctx.Remote
local Movement = ctx.Movement
local Pull = ctx.Pull
local Combat = ctx.Combat
local SeasCfg = ctx.Config.Seas
local QuestsCfg = ctx.Config.Quests

local QuestSys = {
    Sea = 1,
    SeaIsFallback = false,
    QuestList = {},
    SpawnCache = {},
    LastNpcStream = {},
    ActiveQuestCache = { value = false, t = 0 },
    DetectiveFallbackPos = Vector3.new(4850.5, 7.2, 716.8),
    IceAdmiralFallbackPos = Vector3.new(1347.0, 38.0, -1325.0),
    IceDoorCFrame = CFrame.new(
        1288.73328, 35.8959961, -1361.06274,
        -0.70963943, 0, -0.704565167,
        0, 1, 0,
        0.704565167, 0, -0.70963943
    ),
}

local function cleanMobName(n)
    return (tostring(n):gsub("%s*%[Lv%.?%s*%d+%]", ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function sameMobName(a, b)
    if a == b then return true end
    return cleanMobName(a):lower() == cleanMobName(b):lower()
end

function QuestSys.resolveSeaFromPlaceId()
    local mapped = SeasCfg.SeaByPlace[game.PlaceId]
    if mapped then return mapped, false end
    local lv = State.getPlayerLevel()
    local guessed = lv >= 1500 and 3 or (lv >= 700 and 2 or 1)
    return guessed, true
end

QuestSys.Sea, QuestSys.SeaIsFallback = QuestSys.resolveSeaFromPlaceId()

function QuestSys.getQuestTableForSea(seaNum)
    local map = { [1] = QuestsCfg.Sea1Quests, [2] = QuestsCfg.Sea2Quests, [3] = QuestsCfg.Sea3Quests }
    return map[seaNum] or QuestsCfg.Sea1Quests
end

function QuestSys.getQuestEntry(questName)
    local tbl = QuestSys.getQuestTableForSea(QuestSys.Sea)
    return tbl and tbl[questName] or nil
end

function QuestSys.buildQuestList()
    local list = {}
    local ok, mod = pcall(function()
        return require(ReplicatedStorage:WaitForChild("Quests", 10))
    end)
    if not ok or type(mod) ~= "table" then return list end
    local seaQuests = QuestSys.getQuestTableForSea(QuestSys.Sea)
    local lo, hi = SeasCfg.SeaLevelRange[QuestSys.Sea][1], SeasCfg.SeaLevelRange[QuestSys.Sea][2]
    for questName, tiers in pairs(mod) do
        local known = seaQuests[questName] ~= nil
        local unlisted = not (QuestsCfg.Sea1Quests[questName] or QuestsCfg.Sea2Quests[questName] or QuestsCfg.Sea3Quests[questName])
        if (known or (unlisted and not QuestSys.SeaIsFallback)) and type(tiers) == "table" then
            for questId, q in pairs(tiers) do
                if type(q) == "table" and type(q.Task) == "table" and tonumber(q.LevelReq) then
                    local mob, count = next(q.Task)
                    local lv = tonumber(q.LevelReq)
                    local inRange = (known and QuestSys.SeaIsFallback) or (lv >= lo and lv <= hi)
                    if mob and (tonumber(count) or 0) >= 1 and inRange then
                        table.insert(list, {
                            QuestName = questName, QuestId = questId, MinLevel = lv,
                            MobName = cleanMobName(mob), Name = q.Name, Count = count,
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

QuestSys.QuestList = QuestSys.buildQuestList()

function QuestSys.hasActiveQuest(force)
    local now = os.clock()
    if not force and now - QuestSys.ActiveQuestCache.t < 0.25 then
        return QuestSys.ActiveQuestCache.value
    end
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    local seen = false
    if pg then
        local w = pg:FindFirstChild("Main") and pg.Main:FindFirstChild("Quest")
        seen = w ~= nil and w.Visible == true
    end
    local value = seen or (State.Quest.ActiveKey ~= nil and now - State.Quest.LastAttempt < State.Cfg.QuestGrace)
    QuestSys.ActiveQuestCache.value = value
    QuestSys.ActiveQuestCache.t = now
    return value
end

function QuestSys.findIceAdmiral()
    local enemies = workspace:FindFirstChild("Enemies")
    if enemies then
        for _, m in ipairs(enemies:GetChildren()) do
            if m:IsA("Model") and string.find(string.lower(m.Name), "ice admiral", 1, true) and State.isAlive(m) then
                return m
            end
        end
    end
    return nil
end

function QuestSys.farmLoopInner(myRun)
    local cfg = State.Cfg
    while State.Flags.Farm and myRun == State.Runs.Farm do
        local root = State.getCharacterRoot()
        local hum = State.getHumanoid()
        if root and hum and hum.Health > 0 then
            Movement.setNoclip(true)
            Movement.ensureHoverVelocity(root)
            local mob = Pull.pickTarget(State.Target.Name)
            local mobRoot = mob and State.getHitPart(mob)
            if mob and mobRoot then
                local hoverPos = mobRoot.Position + Vector3.new(cfg.FarmOffsetX, cfg.FarmHeightOffset, cfg.FarmOffsetZ)
                local _, yaw, _ = root.CFrame:ToEulerAnglesYXZ()
                local hoverCF = CFrame.new(hoverPos) * CFrame.Angles(0, yaw, 0)
                State.Target.Mob = mob
                local holder = Pull.FirstMob and Pull.Gathered[Pull.FirstMob] and Pull.isEnemyMob(Pull.FirstMob)
                    and Pull.FirstMob:FindFirstChild("HumanoidRootPart")
                State.Target.Pos = holder and holder.CFrame or nil
                Combat.equipWeapon(mob)
                if (root.Position - hoverPos).Magnitude > 4 then
                    Movement.travelTo(myRun, hoverCF, function()
                        return not State.isAlive(mob) or (Pull.FirstMob ~= nil and Pull.FirstMob ~= mob)
                    end)
                elseif not Movement.IsTweening then
                    Movement.ensureHoverVelocity(root)
                    root.CFrame = hoverCF
                    Movement.updateHoverPosition(root)
                end
            else
                State.Target.Mob = nil
                State.Target.Pos = nil
            end
        end
        RunService.Heartbeat:Wait()
    end
    if myRun == State.Runs.Farm then
        State.Target.Mob = nil
        State.Target.Name = nil
        State.Target.Pos = nil
        Pull.clearPullState()
        if not State.Flags.SecondSea then Movement.stopTween() end
    end
end

function QuestSys.farmLoop(myRun)
    while State.Flags.Farm and myRun == State.Runs.Farm do
        local ok, err = pcall(QuestSys.farmLoopInner, myRun)
        if ok then return end
        warn("[Crystal] farm error:", err)
        task.wait(0.5)
    end
end

ctx.Quest = QuestSys
return QuestSys
end
