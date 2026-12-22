if not game:IsLoaded() then game.Loaded:Wait() end
do
    local plr = game:GetService("Players").LocalPlayer
    local function hasTeam()
        local t = plr.Team
        return t ~= nil and (t.Name == "Pirates" or t.Name == "Marines")
    end
    local waited = os.clock()
    while not hasTeam() and os.clock() - waited < 3 do task.wait(0.2) end
    if not hasTeam() then
        local Event = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_")
        pcall(function() Event:InvokeServer("SetTeam2", "Pirates") end)
    end
end

local env = getgenv()
if type(env.CrystalHubCleanup) == "function" then
    pcall(env.CrystalHubCleanup)
    env.CrystalHubCleanup = nil
    task.wait(0.3)
end

local BASE = "https://raw.githubusercontent.com/CrystalHub001/scripts/main/Bloxfruit/"
local function loadMod(path, ctx)
    local src = game:HttpGet(BASE .. path)
    local fn = assert(loadstring(src, "@" .. path))
    return fn(ctx)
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
    Title = "Bloxfruit", Author = "Premium", Icon = "129839496275500",
    Folder = "Bloxfruit", ConfigName = "bloxfruit", AutoSaveLoad = true,
    Theme = "Purple", Size = UDim2.fromOffset(560, 340), Columns = 1,
    ToggleKey = Enum.KeyCode.RightShift, InfoKey = Enum.KeyCode.RightControl,
    KeepPill = true, Loading = true, Sound = true, ConfirmClose = true,
})

local ctx = { env = env, CrystalUI = CrystalUI, Window = Window, Config = {} }
ctx.Config.Seas = loadMod("config/seas.luau", ctx)
ctx.Config.Quests = loadMod("config/quests.luau", ctx)
local State = loadMod("core/state.luau", ctx)
local Remote = loadMod("core/remote.luau", ctx)
local Visual = loadMod("core/visual.luau", ctx)
local Movement = loadMod("systems/movement.luau", ctx)
local Pull = loadMod("systems/pull.luau", ctx)
local Combat = loadMod("systems/combat.luau", ctx)
local QuestSys = loadMod("systems/quest.luau", ctx)
local BossSys = loadMod("systems/boss.luau", ctx)
local ShopSys = loadMod("systems/stats_shop.luau", ctx)
local ServerSys = loadMod("systems/server.luau", ctx)

BossSys.init(QuestSys.Sea)
loadMod("ui/tabs.luau", ctx)

State.Logic.AutoHaki = function(v)
    State.Flags.Haki = v
    State.Runs.Haki += 1
    local myRun = State.Runs.Haki
    if not v then return end
    task.spawn(function()
        while State.Flags.Haki and myRun == State.Runs.Haki do
            local char = game:GetService("Players").LocalPlayer.Character
            if char and char:FindFirstChild("HumanoidRootPart") and not char:FindFirstChild("HasBuso") then
                Remote.invoke(3, "Buso")
            end
            task.wait(1)
        end
    end)
end

State.Logic.FarmToggle = function(v)
    State.Flags.Farm = v
    State.Runs.Farm += 1
    local myRun = State.Runs.Farm
    if not v then
        State.Target.Mob, State.Target.Name, State.Target.Pos = nil, nil, nil
        Pull.clearPullState()
        if not State.Flags.SecondSea then Movement.stopTween() end
        return
    end
    Visual.setFlyHighlight(true)
    task.spawn(QuestSys.farmLoop, myRun)
end

State.Logic.BossFarm = function(v)
    State.Flags.Boss = v
    State.Runs.Boss += 1
    local myRun = State.Runs.Boss
    if not v then
        if not State.Flags.Farm then State.Target.Mob = nil end
        if not State.Flags.Farm and not State.Flags.SecondSea then Movement.stopTween() end
        return
    end
    Visual.setFlyHighlight(true)
    task.spawn(BossSys.loop, myRun)
end

State.Logic.AutoStats = ShopSys.setAutoStats
State.Logic.BuyHaki = ShopSys.buyHaki
State.Logic.TeleportGo = ServerSys.setTeleport

State.flushPending()

local function StopAll()
    if State.Stopped then return end
    State.Stopped = true
    for k in pairs(State.Flags) do State.Flags[k] = false end
    for k in pairs(State.Runs) do State.Runs[k] += 1 end
    Pull.cleanup()
    Combat.cleanup()
    Movement.cleanup()
    Visual.cleanup()
    Remote.cleanup()
end

env.CrystalHubCleanup = function()
    StopAll()
    pcall(function() Window:Destroy() end)
end

CrystalUI:Notify({
    Title = "Bloxfruit",
    Content = ("Loaded | Sea %d | %d quests"):format(QuestSys.Sea, #QuestSys.QuestList),
    Duration = 4, Type = "success",
})
