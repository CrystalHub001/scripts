return function(ctx)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local State = ctx.State

local Pull = {
    BringRange = math.huge,
    FirstMob = nil,
    FirstMobPos = nil,
    HoldCF = nil,
    Gathered = setmetatable({}, { __mode = "k" }),
    OrigCF = setmetatable({}, { __mode = "k" }),
    Blacklist = setmetatable({}, { __mode = "k" }),
    HitWatch = setmetatable({}, { __mode = "k" }),
    AnchoredRoot = nil,
    lastSimRadiusAt = 0,
    lastBringErr = 0,
    LastGatherAt = 0,
}

local function cleanMobName(n)
    return (tostring(n):gsub("%s*%[Lv%.?%s*%d+%]", ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function sameMobName(a, b)
    if a == b then return true end
    return cleanMobName(a):lower() == cleanMobName(b):lower()
end

function Pull.isEnemyMob(model)
    if not model or not model:IsA("Model") then return false end
    local enemies = workspace:FindFirstChild("Enemies")
    if not enemies or model.Parent ~= enemies then return false end
    if Players:GetPlayerFromCharacter(model) then return false end
    return State.isAlive(model)
end

function Pull.setAnchorRoot(hrp)
    if Pull.AnchoredRoot and Pull.AnchoredRoot ~= hrp then Pull.AnchoredRoot.Anchored = false end
    Pull.AnchoredRoot = hrp
    if hrp then hrp.Anchored = true end
end

function Pull.clearPullState()
    Pull.setAnchorRoot(nil)
    table.clear(Pull.Gathered)
    Pull.FirstMob = nil
    Pull.FirstMobPos = nil
    Pull.HoldCF = nil
end

function Pull.ownsMob(mob)
    if sethiddenproperty and os.clock() - Pull.lastSimRadiusAt >= 1 then
        Pull.lastSimRadiusAt = os.clock()
        pcall(sethiddenproperty, LocalPlayer, "SimulationRadius", math.huge)
    end
    local hrp = mob:FindFirstChild("HumanoidRootPart")
    if not hrp or not isnetworkowner then return nil end
    local ok, owned = pcall(isnetworkowner, hrp)
    if ok then return owned end
    return nil
end

function Pull.canPull(mob)
    return Pull.ownsMob(mob) ~= false
end

function Pull.getAliveMobs(mobName)
    local list = {}
    local enemies = workspace:FindFirstChild("Enemies")
    if not enemies then return list end
    for _, mob in ipairs(enemies:GetChildren()) do
        if Pull.isEnemyMob(mob) and sameMobName(mob.Name, mobName) and State.getHitPart(mob)
            and not (Pull.Blacklist[mob] and Pull.Blacklist[mob] > os.clock()) then
            list[#list + 1] = mob
        end
    end
    return list
end

function Pull.pickTarget(mobName)
    local root = State.getCharacterRoot()
    if not root then return nil, false end
    local mobs = Pull.getAliveMobs(mobName)
    local first = Pull.FirstMob
    if first and Pull.isEnemyMob(first) and State.getHitPart(first) then
        local firstDist = (State.getHitPart(first).Position - root.Position).Magnitude
        local limit = (firstDist <= 100) and (firstDist - 30) or -math.huge
        for _, mob in ipairs(mobs) do
            if mob ~= first and (State.getHitPart(mob).Position - root.Position).Magnitude < limit then
                Pull.clearPullState()
                first = nil
                break
            end
        end
    end
    if not (first and Pull.isEnemyMob(first) and sameMobName(first.Name, mobName) and State.getHitPart(first)) then
        Pull.setAnchorRoot(nil)
        first = nil
        local pool = {}
        for _, mob in ipairs(mobs) do
            if Pull.Gathered[mob] then pool[#pool + 1] = mob end
        end
        if #pool == 0 then
            Pull.clearPullState()
            pool = mobs
        end
        local nearestDist = math.huge
        for _, mob in ipairs(pool) do
            local d = (State.getHitPart(mob).Position - root.Position).Magnitude
            if d < nearestDist then first, nearestDist = mob, d end
        end
        if not first then return nil, false end
        Pull.FirstMob = first
        Pull.FirstMobPos = Pull.FirstMobPos or State.getHitPart(first).Position
        local hrp = first:FindFirstChild("HumanoidRootPart")
        if hrp then
            Pull.OrigCF[first] = Pull.OrigCF[first] or hrp.CFrame
            if Pull.HoldCF then hrp.CFrame = Pull.HoldCF else Pull.HoldCF = hrp.CFrame end
            Pull.setAnchorRoot(hrp)
        end
    end
    Pull.Gathered[first] = Pull.Gathered[first] or os.clock()
    for _, mob in ipairs(mobs) do
        if mob ~= first then
            if Pull.canPull(mob) then
                Pull.Gathered[mob] = Pull.Gathered[mob] or os.clock()
            else
                Pull.Gathered[mob] = nil
            end
        end
    end
    return first, false
end

function Pull.BringMob(Pos)
    local nameM = State.Target.Name
    if not Pos or not nameM then return end
    if Pull.FirstMob and Pull.Gathered[Pull.FirstMob] and Pull.isEnemyMob(Pull.FirstMob) then
        Pull.setAnchorRoot(Pull.FirstMob:FindFirstChild("HumanoidRootPart"))
    end
    for mob in pairs(Pull.Gathered) do
        if mob ~= Pull.FirstMob and Pull.isEnemyMob(mob) and sameMobName(mob.Name, nameM) then
            if not Pull.canPull(mob) then
                if os.clock() - Pull.Gathered[mob] > 5 then Pull.Gathered[mob] = nil end
                continue
            end
            local hrp = mob:FindFirstChild("HumanoidRootPart")
            if hrp and Pull.FirstMobPos and (hrp.Position - Pull.FirstMobPos).Magnitude <= Pull.BringRange then
                hrp.CanCollide = false
                Pull.OrigCF[mob] = Pull.OrigCF[mob] or hrp.CFrame
                hrp.CFrame = Pos
            end
        end
    end
end

function Pull.restoreMob(mob)
    local hrp = mob:FindFirstChild("HumanoidRootPart")
    if hrp then
        if hrp == Pull.AnchoredRoot then Pull.setAnchorRoot(nil) end
        hrp.Anchored = false
        local cf = Pull.OrigCF[mob]
        if cf then hrp.CFrame = cf end
    end
    Pull.OrigCF[mob] = nil
    Pull.HitWatch[mob] = nil
    Pull.Gathered[mob] = nil
    Pull.Blacklist[mob] = os.clock() + State.Cfg.BlacklistTime
    if mob == Pull.FirstMob then Pull.clearPullState() end
end

function Pull.checkNoHit()
    local root = State.getCharacterRoot()
    local char = LocalPlayer.Character
    if not root or not char or not char:FindFirstChildOfClass("Tool") then return end
    local now = os.clock()
    local watch = {}
    for mob in pairs(Pull.Gathered) do watch[mob] = true end
    if Pull.FirstMob then watch[Pull.FirstMob] = true end
    if State.Target.Mob then watch[State.Target.Mob] = true end
    for mob in pairs(watch) do
        local hum = Pull.isEnemyMob(mob) and mob:FindFirstChildOfClass("Humanoid")
        local part = hum and State.getHitPart(mob)
        if not part or (part.Position - root.Position).Magnitude > State.Cfg.AttackRange then
            Pull.HitWatch[mob] = nil
        else
            local w = Pull.HitWatch[mob]
            if not w or hum.Health < w.hp then
                Pull.HitWatch[mob] = { hp = hum.Health, since = now }
            elseif now - w.since > State.Cfg.NoHitTimeout then
                Pull.restoreMob(mob)
            end
        end
    end
end

local bringLoopId = (ctx.env.CrystalBringLoop or 0) + 1
ctx.env.CrystalBringLoop = bringLoopId
task.spawn(function()
    while ctx.env.CrystalBringLoop == bringLoopId do
        if State.Flags.Farm and State.Flags.BringMob and State.Target.Name then
            local now = os.clock()
            if now - Pull.LastGatherAt >= 0.05 then
                Pull.LastGatherAt = now
                pcall(function()
                    Pull.pickTarget(State.Target.Name)
                    local holder = Pull.FirstMob and Pull.Gathered[Pull.FirstMob] and Pull.isEnemyMob(Pull.FirstMob)
                        and Pull.FirstMob:FindFirstChild("HumanoidRootPart")
                    State.Target.Pos = holder and holder.CFrame or nil
                end)
            end
            pcall(Pull.checkNoHit)
            local okBring, errBring = pcall(Pull.BringMob, State.Target.Pos)
            if not okBring and os.clock() - Pull.lastBringErr > 8 then
                Pull.lastBringErr = os.clock()
                task.spawn(warn, "[Crystal] BringMob error: " .. tostring(errBring))
            end
            RunService.Heartbeat:Wait()
        else
            task.wait(0.1)
        end
    end
end)

function Pull.cleanup()
    ctx.env.CrystalBringLoop = (ctx.env.CrystalBringLoop or 0) + 1
    Pull.clearPullState()
end

ctx.Pull = Pull
return Pull
end
