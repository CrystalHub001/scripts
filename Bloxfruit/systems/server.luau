return function(ctx)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer

local State = ctx.State
local Remote = ctx.Remote
local Movement = ctx.Movement

local ServerSys = {
    SelectedNpc = nil,
    SelectedIsland = nil,
    HopBusy = false,
    HopBlacklist = {},
    HopMaxPlayers = 12,
}

function ServerSys.getNpcPosByName(name)
    for _, root in ipairs({ workspace, ReplicatedStorage }) do
        local folder = root:FindFirstChild("NPCs")
        local npc = folder and folder:FindFirstChild(name)
        if npc and npc:IsA("Model") then return npc:GetPivot().Position end
        if npc and npc:IsA("BasePart") then return npc.Position end
    end
    return nil
end

function ServerSys.getIslandPosByName(name)
    local origin = workspace:FindFirstChild("_WorldOrigin")
    local locations = origin and origin:FindFirstChild("Locations")
    local loc = locations and locations:FindFirstChild(name)
    if loc and loc:IsA("BasePart") then return loc.Position + Vector3.new(0, 60, 0) end
    return nil
end

function ServerSys.teleportGoal()
    if State.TeleportMode == "npc" and ServerSys.SelectedNpc then
        local pos = ServerSys.getNpcPosByName(ServerSys.SelectedNpc)
        if pos then return pos + Vector3.new(0, 4, 0) end
    elseif State.TeleportMode == "island" and ServerSys.SelectedIsland then
        return ServerSys.getIslandPosByName(ServerSys.SelectedIsland)
    end
    return nil
end

function ServerSys.teleportLoop(myRun)
    while State.Flags.Teleport and myRun == State.Runs.Teleport do
        pcall(function()
            if State.Flags.Farm or State.Flags.Boss then task.wait(0.5) return end
            local goal, root = ServerSys.teleportGoal(), State.getCharacterRoot()
            if not goal or not root then task.wait(0.5) return end
            if (root.Position - goal).Magnitude > 6 then
                Movement.travelTo(myRun, CFrame.new(goal), function()
                    return not State.Flags.Teleport or myRun ~= State.Runs.Teleport or State.Flags.Farm or State.Flags.Boss
                end)
            else
                Movement.ensureHoverVelocity(root)
            end
        end)
        RunService.Heartbeat:Wait()
    end
    if myRun == State.Runs.Teleport and not (State.Flags.Farm or State.Flags.Boss or State.Flags.SecondSea) then
        Movement.stopTween()
    end
end

function ServerSys.setTeleport(mode, v)
    State.Runs.Teleport += 1
    local myRun = State.Runs.Teleport
    if not v then
        if State.TeleportMode == mode then
            State.Flags.Teleport = false
            if not (State.Flags.Farm or State.Flags.Boss or State.Flags.SecondSea) then Movement.stopTween() end
        end
        return
    end
    State.TeleportMode = mode
    State.Flags.Teleport = true
    task.spawn(ServerSys.teleportLoop, myRun)
end

function ServerSys.rejoin()
    local id = game.JobId
    if type(id) == "string" and id ~= "" then
        pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, id, LocalPlayer) end)
    end
end

function ServerSys.hopServer()
    if ServerSys.HopBusy then return false end
    ServerSys.HopBusy = true
    local okHop = false
    pcall(function()
        local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100"):format(game.PlaceId)
        local body = game:HttpGet(url)
        local data = HttpService:JSONDecode(body)
        if type(data) == "table" and type(data.data) == "table" then
            for _, s in ipairs(data.data) do
                if type(s.id) == "string" and s.id ~= game.JobId and tonumber(s.playing) and tonumber(s.maxPlayers) and s.playing < s.maxPlayers then
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id, LocalPlayer)
                    okHop = true
                    break
                end
            end
        end
    end)
    ServerSys.HopBusy = false
    return okHop
end

ctx.Server = ServerSys
return ServerSys
end
