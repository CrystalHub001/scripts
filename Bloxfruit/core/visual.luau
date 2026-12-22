return function(ctx)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local State = ctx.State

local Visual = {
    FxSaved = setmetatable({}, { __mode = "k" }),
    FxConn = nil,
    FxRun = 0,
    FxProps = {
        Trail = "Enabled", Beam = "Enabled", Fire = "Enabled", Smoke = "Enabled",
        Sparkles = "Enabled", Explosion = "Visible",
    },
    FlyHighlight = nil,
    StatusStart = os.time(),
    StatusCards = {},
    StatusRemote = { Elite = "N/A", Cake = "N/A", PullLever = false },
}

function Visual.fxOff(inst)
    if Visual.FxSaved[inst] then return end
    if inst:IsA("ParticleEmitter") then
        Visual.FxSaved[inst] = { Enabled = inst.Enabled, Lifetime = inst.Lifetime }
        inst.Enabled = false
        inst.Lifetime = NumberRange.new(0)
    else
        local prop = Visual.FxProps[inst.ClassName]
        if prop and inst[prop] then
            Visual.FxSaved[inst] = { [prop] = inst[prop] }
            inst[prop] = false
        end
    end
end

function Visual.setDisableFx(on)
    Visual.FxRun += 1
    local myRun = Visual.FxRun
    if Visual.FxConn then Visual.FxConn:Disconnect() Visual.FxConn = nil end
    if on then
        Visual.FxConn = workspace.DescendantAdded:Connect(function(d) pcall(Visual.fxOff, d) end)
        task.spawn(function()
            local n = 0
            for _, d in ipairs(workspace:GetDescendants()) do
                if Visual.FxRun ~= myRun then return end
                pcall(Visual.fxOff, d)
                n += 1
                if n % 500 == 0 then task.wait() end
            end
        end)
    else
        for inst, saved in pairs(Visual.FxSaved) do
            pcall(function()
                for prop, value in pairs(saved) do inst[prop] = value end
            end)
        end
        table.clear(Visual.FxSaved)
    end
end

function Visual.setFlyHighlight(state)
    if Visual.FlyHighlight then
        Visual.FlyHighlight:Destroy()
        Visual.FlyHighlight = nil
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
    Visual.FlyHighlight = h
end

function Visual.cleanup()
    pcall(Visual.setFlyHighlight, false)
    pcall(Visual.setDisableFx, false)
end

ctx.Visual = Visual
return Visual
end
