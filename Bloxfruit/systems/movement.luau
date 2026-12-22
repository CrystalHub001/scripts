return function(ctx)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local State = ctx.State
local Remote = ctx.Remote
local Visual = ctx.Visual

local Movement = {
    ActiveTween = nil,
    HoverBV = nil,
    IsTweening = false,
    CharParts = setmetatable({}, { __mode = "k" }),
    OrigCollide = setmetatable({}, { __mode = "k" }),
    NoclipOn = false,
    NoclipConn = nil,
    PartAddedConn = nil,
    Zone = { cooldown = 0, lock = nil, lockChar = nil, last = nil, lastChar = nil },
}

Movement.Zone.portals = {
    underwater = {
        enter = { door = "Entrance" },
        leave = { door = "Exit" },
    },
    ship = {
        enter = { at = Vector3.new(-6508.56, 89.03, -132.84), dest = Vector3.new(923.21, 126.98, 32852.83) },
        leave = { at = Vector3.new(923.21, 126.98, 32852.83), dest = Vector3.new(-6508.56, 89.03, -132.84) },
    },
}

function Movement.rebuildCharParts(char)
    Movement.CharParts = setmetatable({}, { __mode = "k" })
    if Movement.PartAddedConn then
        Movement.PartAddedConn:Disconnect()
        Movement.PartAddedConn = nil
    end
    if not char then return end
    for _, d in ipairs(char:GetDescendants()) do
        if d:IsA("BasePart") then Movement.CharParts[d] = true end
    end
    Movement.PartAddedConn = char.DescendantAdded:Connect(function(d)
        if d:IsA("BasePart") then Movement.CharParts[d] = true end
    end)
end

function Movement.setNoclip(state)
    state = state and true or false
    if state == Movement.NoclipOn then return end
    Movement.NoclipOn = state
    if state then
        Movement.NoclipConn = RunService.Stepped:Connect(function()
            for part in pairs(Movement.CharParts) do
                if part.Parent then
                    if Movement.OrigCollide[part] == nil then Movement.OrigCollide[part] = part.CanCollide end
                    if part.CanCollide then part.CanCollide = false end
                end
            end
        end)
    else
        if Movement.NoclipConn then
            Movement.NoclipConn:Disconnect()
            Movement.NoclipConn = nil
        end
        for part, original in pairs(Movement.OrigCollide) do
            if part.Parent then part.CanCollide = original end
        end
        table.clear(Movement.OrigCollide)
    end
end

function Movement.lockAnim(state)
    if not state then return end
    local char = LocalPlayer.Character
    local hum = State.getHumanoid()
    local animator = hum and hum:FindFirstChildOfClass("Animator")
    if not animator then return end
    local blocked = {}
    local animate = char and char:FindFirstChild("Animate")
    if animate then
        for _, key in ipairs({ "run", "walk" }) do
            local folder = animate:FindFirstChild(key)
            if folder then
                for _, a in ipairs(folder:GetChildren()) do
                    if a:IsA("Animation") then blocked[a.AnimationId] = true end
                end
            end
        end
    end
    for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
        local anim = track.Animation
        local name = string.lower(track.Name .. " " .. (anim and anim.Name or ""))
        if (anim and blocked[anim.AnimationId]) or name:find("run") or name:find("walk") then
            track:Stop(0)
        end
    end
end

function Movement.clearHoverVelocity()
    if Movement.HoverBV then
        Movement.HoverBV:Destroy()
        Movement.HoverBV = nil
    end
    local root = State.getCharacterRoot()
    if root then
        for _, n in ipairs({ "CrystalHoverBV", "CrystalHoverBP", "CrystalHoverAtt" }) do
            local old = root:FindFirstChild(n)
            if old then old:Destroy() end
        end
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
    end
    local hum = State.getHumanoid()
    if hum then
        hum.PlatformStand = false
        hum.AutoRotate = true
    end
end

function Movement.updateHoverPosition(root)
    local bp = root:FindFirstChild("CrystalHoverBP")
    if not bp then
        bp = Instance.new("BodyPosition")
        bp.Name = "CrystalHoverBP"
        bp.MaxForce = Vector3.zero
        bp.P = 10000
        bp.D = 1000
        bp.Parent = root
    end
    if Movement.IsTweening then
        bp.MaxForce = Vector3.zero
    elseif bp.MaxForce == Vector3.zero or (bp.Position - root.Position).Magnitude > 5 then
        bp.Position = root.Position
        bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    end
end

function Movement.ensureHoverVelocity(root)
    if not root then return end
    if not Visual.FlyHighlight or Visual.FlyHighlight.Parent ~= LocalPlayer.Character then
        Visual.setFlyHighlight(true)
    end
    local hum = State.getHumanoid()
    if hum then
        hum.PlatformStand = false
        hum.Sit = false
        hum.AutoRotate = false
    end
    if Movement.HoverBV and Movement.HoverBV.Parent == root then
        Movement.HoverBV.Velocity = Vector3.zero
        Movement.updateHoverPosition(root)
        return
    end
    Movement.clearHoverVelocity()
    local bv = Instance.new("BodyVelocity")
    bv.Name = "CrystalHoverBV"
    bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bv.Velocity = Vector3.zero
    bv.Parent = root
    Movement.HoverBV = bv
    Movement.updateHoverPosition(root)
end

function Movement.stopTween()
    Movement.IsTweening = false
    if Movement.ActiveTween then
        pcall(function() Movement.ActiveTween:Cancel() end)
        Movement.ActiveTween = nil
    end
    Movement.clearHoverVelocity()
    Visual.setFlyHighlight(false)
    Movement.setNoclip(false)
end

function Movement.getMinFlyY(pos)
    if pos.X > 30000 or pos.Z > 30000 then return nil end
    local map = workspace:FindFirstChild("Map")
    local water = map and map:FindFirstChild("WaterBase-Plane")
    if not water or not water:IsA("BasePart") then return nil end
    return water.Position.Y + water.Size.Y / 2 + 20
end

function Movement.tweenTo(runId, targetCFrame, abortFn, speedOverride)
    if not State.isAnyAutomationActive() then return false end
    local root = State.getCharacterRoot()
    if not root then return false end
    if Movement.ActiveTween then
        pcall(function() Movement.ActiveTween:Cancel() end)
        Movement.ActiveTween = nil
    end
    Movement.IsTweening = true
    Movement.setNoclip(true)
    Movement.ensureHoverVelocity(root)
    local goal = targetCFrame.Position
    local finished = false
    local startT = os.clock()
    local cfg = State.Cfg
    local moveSpeed = speedOverride or cfg.TweenSpeed
    local timeout = (root.Position - goal).Magnitude / math.max(moveSpeed, 1) * 2 + 5
    local startChar = LocalPlayer.Character
    local lastPos = root.Position
    while State.isAnyAutomationActive() do
        if LocalPlayer.Character ~= startChar then break end
        root = State.getCharacterRoot()
        if not root then break end
        if (root.Position - lastPos).Magnitude > 1000 then break end
        lastPos = root.Position
        local tweenHum = State.getHumanoid()
        if not tweenHum or tweenHum.Health <= 0 then break end
        if abortFn and abortFn() then break end
        Movement.ensureHoverVelocity(root)
        Movement.lockAnim(true)
        local dist = (goal - root.Position).Magnitude
        local spd = speedOverride or (dist <= cfg.NearDist and cfg.NearSpeed or cfg.TweenSpeed)
        if dist <= math.max(3, spd / 30) then
            root.CFrame = root.CFrame + (goal - root.Position)
            if Movement.HoverBV then Movement.HoverBV.Velocity = Vector3.zero end
            root.AssemblyLinearVelocity = Vector3.zero
            finished = true
            break
        end
        if os.clock() - startT > timeout then break end
        if Movement.HoverBV then
            local aim = goal
            local minY = Movement.getMinFlyY(root.Position)
            local pos = root.Position
            local flat = Vector3.new(goal.X - pos.X, 0, goal.Z - pos.Z).Magnitude
            if minY and flat > math.max(5, spd / 30) then
                if pos.Y < minY - 1 then
                    aim = Vector3.new(pos.X, minY, pos.Z)
                else
                    aim = Vector3.new(goal.X, math.max(goal.Y, minY), goal.Z)
                end
            end
            Movement.HoverBV.Velocity = (aim - pos).Unit * spd
        end
        RunService.Heartbeat:Wait()
    end
    if Movement.HoverBV then Movement.HoverBV.Velocity = Vector3.zero end
    local r = State.getCharacterRoot()
    if r then
        r.AssemblyLinearVelocity = Vector3.zero
        r.AssemblyAngularVelocity = Vector3.zero
    end
    Movement.IsTweening = false
    if r and State.isAnyAutomationActive() then Movement.ensureHoverVelocity(r) end
    return finished
end

function Movement.Zone.of(pos)
    if pos.X > 30000 then return "underwater" end
    if pos.Z > 30000 and math.abs(pos.X) < 5000 then return "ship" end
    return "surface"
end

function Movement.Zone.hold()
    local r = State.getCharacterRoot()
    if not r then return end
    r.CFrame = CFrame.new(61163.85, 5.02, 1819.79)
    Movement.Zone.lock, Movement.Zone.lockChar = r.CFrame, LocalPlayer.Character
end

function Movement.Zone.reset()
    local old = LocalPlayer.Character
    local hum = State.getHumanoid()
    if not hum or hum.Health <= 0 then return false end
    warn("[Crystal] ออกจากใต้น้ำไม่ได้ -> รีเซ็ตตัวละคร")
    hum.Health = 0
    local t0 = os.clock()
    while State.isAnyAutomationActive() and os.clock() - t0 < 15 do
        local r = State.getCharacterRoot()
        if LocalPlayer.Character ~= old and r and Movement.Zone.of(r.Position) ~= "underwater" then return true end
        task.wait(0.3)
    end
    return false
end

function Movement.travelTo(runId, goalCF, abortFn, speedOverride)
    local root = State.getCharacterRoot()
    if not root then return false end
    local Z = Movement.Zone
    local from, to = Z.of(root.Position), Z.of(goalCF.Position)
    if Z.lock then
        if to == "underwater" then
            task.wait(0.2)
            return false
        end
        Z.lock = nil
    end
    if from ~= to then
        if os.clock() < Z.cooldown then
            task.wait(0.2)
            return false
        end
        if from ~= "surface" then
            local ok = false
            if from == "underwater" then
                task.spawn(Remote.invoke, 4, "requestEntrance", Vector3.new(3864.69, 6.74, -1926.21))
                local t0 = os.clock()
                while os.clock() - t0 < 1.5 do
                    local r = State.getCharacterRoot()
                    if r and Z.of(r.Position) == "surface" then ok = true break end
                    task.wait(0.15)
                end
                if not ok and State.isAnyAutomationActive() and not (abortFn and abortFn()) then
                    ok = Z.reset()
                end
            end
            if not ok then
                Z.cooldown = os.clock() + 2
                return false
            end
        end
        if to == "underwater" then
            local portal = Z.portals.underwater.enter
            local map = workspace:FindFirstChild("Map")
            local spawns = map and map:FindFirstChild("TeleportSpawn")
            local door = spawns and spawns:FindFirstChild(portal.door)
            if door then
                local pos = door:IsA("Model") and door:GetPivot().Position or (door:IsA("BasePart") and door.Position)
                if pos then Movement.tweenTo(runId, CFrame.new(pos + Vector3.new(0, 5, 0)), abortFn) end
            end
            task.spawn(Remote.invoke, 4, "requestEntrance", Vector3.new(61163.85, 5.02, 1819.79))
            Z.hold()
            if State.Flags.Teleport and State.TeleportMode == "island" and not (State.Flags.Farm or State.Flags.Boss or State.Flags.SecondSea) then
                State.Flags.Teleport = false
                Movement.stopTween()
                return true
            end
            return false
        end
    end
    if to == "underwater" and State.Flags.Teleport and State.TeleportMode == "island" and not (State.Flags.Farm or State.Flags.Boss or State.Flags.SecondSea) then
        State.Flags.Teleport = false
        Movement.stopTween()
        return true
    end
    return Movement.tweenTo(runId, goalCF, abortFn, speedOverride)
end

Movement.HeartbeatConn = RunService.Heartbeat:Connect(function()
    local r = State.getCharacterRoot()
    local char = LocalPlayer.Character
    local Z = Movement.Zone
    local now = r and Z.of(r.Position)
    if not Z.lock and now == "underwater" and Z.last == "surface" and Z.lastChar == char and State.isAnyAutomationActive() then
        Z.hold()
    end
    Z.last, Z.lastChar = now, char
    if not Z.lock then return end
    if not r or not State.isAnyAutomationActive() or LocalPlayer.Character ~= Z.lockChar or Z.of(r.Position) ~= "underwater" then
        Z.lock = nil
        return
    end
    r.CFrame = Z.lock
    r.AssemblyLinearVelocity = Vector3.zero
    if Movement.HoverBV then Movement.HoverBV.Velocity = Vector3.zero end
end)

Movement.rebuildCharParts(LocalPlayer.Character)

function Movement.cleanup()
    if Movement.HeartbeatConn then Movement.HeartbeatConn:Disconnect() Movement.HeartbeatConn = nil end
    if Movement.PartAddedConn then Movement.PartAddedConn:Disconnect() Movement.PartAddedConn = nil end
    Movement.stopTween()
    Movement.setNoclip(false)
end

ctx.Movement = Movement
return Movement
end
