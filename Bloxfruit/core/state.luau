return function(ctx)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local State = {
    Flags = {
        Farm = false,
        Boss = false,
        SecondSea = false,
        Teleport = false,
        Stats = false,
        Haki = false,
        BringMob = true,
    },
    Runs = {
        Farm = 0,
        Boss = 0,
        Teleport = 0,
        SecondSea = 0,
        Stats = 0,
        Haki = 0,
    },
    Cfg = {
        TweenSpeed = 200,
        NearSpeed = 300,
        NearDist = 300,
        FarmHeightOffset = 30,
        FarmOffsetX = 0,
        FarmOffsetZ = 0,
        SelectedToolTip = "Melee",
        FarmMode = "Level",
        FastAttack = true,
        DelayMs = 120,
        AttackPlayers = false,
        SelectedStats = { "Melee" },
        MaxStat = 3000,
        AttackRange = 100,
        NoHitTimeout = 4,
        BlacklistTime = 10,
        QuestGrace = 1,
        QuestRetryDelay = 1.5,
        MultiAttack = { Interval = 0.12, Burst = 1 },
    },
    Target = {
        Mob = nil,
        Name = nil,
        Pos = nil,
        FarmMobName = nil,
    },
    Quest = {
        ActiveKey = nil,
        LastAttempt = 0,
        StartFails = 0,
        NpcVisited = {},
        IslandSince = {},
        MismatchCount = {},
        LastMismatchCheck = 0,
        DetectBroken = false,
        SecondSeaBusyKey = false,
        SecondSeaDone = false,
        LastProgressCheck = 0,
        CachedProgress = nil,
    },
    Logic = {},
    Pending = {},
    Stopped = false,
}

function State.fire(name, ...)
    local fn = State.Logic[name]
    if fn then return fn(...) end
    State.Pending[name] = table.pack(...)
end

function State.flushPending()
    for name, args in pairs(State.Pending) do
        local fn = State.Logic[name]
        if fn then pcall(fn, table.unpack(args, 1, args.n)) end
    end
    table.clear(State.Pending)
end

function State.getPlayerLevel()
    local data = LocalPlayer:FindFirstChild("Data")
    local level = data and data:FindFirstChild("Level")
    return level and tonumber(level.Value) or 1
end

function State.getStatPoints()
    local data = LocalPlayer:FindFirstChild("Data")
    local points = data and data:FindFirstChild("Points")
    return points and tonumber(points.Value) or 0
end

function State.getStatLevel(statArg)
    local data = LocalPlayer:FindFirstChild("Data")
    local stats = data and data:FindFirstChild("Stats")
    local stat = stats and stats:FindFirstChild(statArg)
    local level = stat and stat:FindFirstChild("Level")
    return level and tonumber(level.Value) or nil
end

function State.getCharacterRoot()
    local char = LocalPlayer.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

function State.getHumanoid()
    local char = LocalPlayer.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end

function State.isAlive(model)
    local hum = model and model:FindFirstChildOfClass("Humanoid")
    return hum ~= nil and hum.Health > 0
end

function State.getHitPart(model)
    return model:FindFirstChild("HumanoidRootPart")
        or model:FindFirstChild("LeftLowerLeg")
        or model:FindFirstChild("UpperTorso")
        or model:FindFirstChild("Head")
end

function State.isAnyAutomationActive()
    return State.Flags.Farm or State.Flags.SecondSea or State.Flags.Boss or State.Flags.Teleport == true
end

ctx.State = State
return State
end
