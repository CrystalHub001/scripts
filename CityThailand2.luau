--==================================================================
-- Crystal Hub v6 - ใช้ API จริงของ CrystalUI (Tab:Toggle / Tab:Keybind ...)
-- แท็บ: Status / Player / ESP / Teleport  (ทุกฟังก์ชันมีช่องตั้งคีย์ลัดในตัว UI)
--==================================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local IS_MOBILE = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

local okLib, CrystalUI = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/CrystalUI.luau"))()
end)
if not okLib or not CrystalUI then
    warn("[Crystal Hub] โหลด UI ไม่สำเร็จ: " .. tostring(CrystalUI))
    return
end

local Window = CrystalUI:CreateWindow({
    Title = "Crystal Hub",
    Author = "Premium",
    Icon = "129839496275500",
    Tag = "City Thailand 2",
    Folder = "CrystalHub",
    Size = IS_MOBILE and UDim2.fromOffset(470, 290) or UDim2.fromOffset(540, 320),
    Theme = "Purple",
    Columns = 2,
})

Window:Category("Main")

--==================================================================
-- Helpers
--==================================================================
local conns = {}
local function TrackConn(key, conn)
    if conns[key] then
        pcall(function() conns[key]:Disconnect() end)
    end
    conns[key] = conn
end

local function Notify(text)
    pcall(function()
        CrystalUI:Notify({ Title = "Crystal Hub", Content = text, Duration = 3, Type = "info" })
    end)
end

local function SetLabel(lbl, text)
    if lbl == nil then return end
    for _, m in ipairs({ "SetText", "Set", "SetTitle", "SetDesc" }) do
        if pcall(function() lbl[m](lbl, text) end) then return end
    end
end

local function GetHumanoid(char)
    char = char or (LocalPlayer and LocalPlayer.Character)
    return char and char:FindFirstChildOfClass("Humanoid")
end

local function GetRootPart(char)
    char = char or (LocalPlayer and LocalPlayer.Character)
    return char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso"))
end

-- Toggle + ช่องตั้งคีย์ลัด (Tab:Keybind ของ CrystalUI) ในตัว
local function AddToggle(tab, cfg)
    local state = cfg.Default and true or false
    local feature = {}

    feature.UI = tab:Toggle({
        Title = cfg.Title, Desc = cfg.Desc, Value = state, Default = state, Flag = cfg.Id,
        Callback = function(v)
            state = v and true or false
            cfg.Callback(state)
        end,
    })

    function feature:Get() return state end
    function feature:Set(nv)
        nv = nv and true or false
        if state == nv then return end
        state = nv
        if self.UI then pcall(function() self.UI:Set(nv) end) end
    end
    function feature:Flip()
        local nv = not state
        state = nv
        pcall(cfg.Callback, nv)
        if self.UI then pcall(function() self.UI:Set(nv) end) end
    end

    if cfg.Key then
        tab:Keybind({
            Title = cfg.Title .. " (Key)", Value = cfg.Key, Flag = cfg.Id .. "_Key",
            Callback = function() feature:Flip() end,
        })
    end
    return feature
end

-- ปุ่ม + ช่องตั้งคีย์ลัด
local function AddAction(tab, id, title, key, fn)
    local safe = function() pcall(fn) end
    tab:Button({ Title = title, Callback = safe })
    if key then
        tab:Keybind({ Title = title .. " (Key)", Value = key, Flag = id .. "_Key", Callback = safe })
    end
end

--==================================================================
-- แท็บ Status
--==================================================================
do
    local StatusTab = Window:Tab({ Title = "Status", Icon = "user" })

    local function FormatNumber(n)
        local num = tonumber(n)
        if not num then return tostring(n or 0) end
        local whole, frac = tostring(num):match("^(-?%d+)(%.?%d*)$")
        if not whole then return tostring(num) end
        local sign = ""
        if whole:sub(1, 1) == "-" then
            sign = "-"
            whole = whole:sub(2)
        end
        local formatted = whole:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
        return sign .. formatted .. (frac or "")
    end

    local function FormatPlayTime(raw)
        local sec = tonumber(raw)
        if not sec then return tostring(raw or "0") end
        sec = math.max(0, math.floor(sec))
        local days = math.floor(sec / 86400)
        local hours = math.floor((sec % 86400) / 3600)
        local mins = math.floor((sec % 3600) / 60)
        local remSec = sec % 60
        if days > 0 then
            return string.format("%dd %02dh %02dm %02ds", days, hours, mins, remSec)
        elseif hours > 0 then
            return string.format("%02dh %02dm %02ds", hours, mins, remSec)
        end
        return string.format("%02dm %02ds", mins, remSec)
    end

    local function ExtractLevelFromGui(lvlObj)
        if not lvlObj then return nil end
        local raw
        if lvlObj:IsA("ValueBase") then
            raw = tostring(lvlObj.Value)
        elseif lvlObj:IsA("TextLabel") or lvlObj:IsA("TextButton") or lvlObj:IsA("TextBox") then
            raw = tostring(lvlObj.Text or "")
        else
            for _, d in ipairs(lvlObj:GetDescendants()) do
                if d:IsA("ValueBase") then
                    raw = tostring(d.Value)
                    break
                elseif d:IsA("TextLabel") or d:IsA("TextButton") then
                    local t = tostring(d.Text or "")
                    if t:match("%d") then
                        raw = t
                        break
                    end
                end
            end
        end
        if not raw then return nil end
        local digits = raw:gsub(",", ""):match("(%d+)")
        return digits and tonumber(digits) or nil
    end

    StatusTab:Section({ Title = "Character & Level", Side = "Left" })
    local nameLbl = StatusTab:Label("Character: Loading...")
    local levelLbl = StatusTab:Label("Level: -")
    local timeLbl = StatusTab:Label("Time Played: -")
    local streakLbl = StatusTab:Label("Streak: -")

    StatusTab:Section({ Title = "Currencies", Side = "Right" })
    local moneyLbl = StatusTab:Label("Money: -")
    local coinLbl = StatusTab:Label("Coin: -")
    local gemLbl = StatusTab:Label("Gem: -")

    local statValues = { Level = nil, Baht = 0, Coin = 0, Gem = 0, TimePlayed = 0, Streak = 0 }

    local function RenderCharacter()
        if not LocalPlayer then return end
        SetLabel(nameLbl, string.format("Character: %s (@%s)", LocalPlayer.DisplayName, LocalPlayer.Name))
    end

    local renderPending = false
    local function RenderStats()
        if renderPending then return end
        renderPending = true
        task.defer(function()
            renderPending = false
            SetLabel(levelLbl, "Level: " .. (statValues.Level ~= nil and FormatNumber(statValues.Level) or "N/A"))
            SetLabel(moneyLbl, "Money: " .. FormatNumber(statValues.Baht))
            SetLabel(coinLbl, "Coin: " .. FormatNumber(statValues.Coin))
            SetLabel(gemLbl, "Gem: " .. FormatNumber(statValues.Gem))
            SetLabel(timeLbl, "Time Played: " .. FormatPlayTime(statValues.TimePlayed))
            SetLabel(streakLbl, "Streak: " .. FormatNumber(statValues.Streak))
        end)
    end

    local STAT_ALIASES = {
        Baht = { "Baht", "Money", "Cash" },
        Coin = { "Coin", "Coins" },
        Gem = { "Gem", "Gems" },
        TimePlayed = { "TimePlayed", "Playtime", "Time" },
        Streak = { "🔥Streak", "Streak" },
    }

    local function MatchStatKey(name)
        for key, aliases in pairs(STAT_ALIASES) do
            for _, alias in ipairs(aliases) do
                if name == alias then return key end
            end
        end
        return nil
    end

    local function BindLeaderstatsValue(obj)
        if not obj or not obj:IsA("ValueBase") then return end
        local key = MatchStatKey(obj.Name)
        if not key then return end
        statValues[key] = obj.Value
        RenderStats()
        TrackConn("stat_" .. key, obj:GetPropertyChangedSignal("Value"):Connect(function()
            statValues[key] = obj.Value
            RenderStats()
        end))
    end

    local function HookLeaderstats(ls)
        if not ls then return end
        for _, child in ipairs(ls:GetDescendants()) do
            BindLeaderstatsValue(child)
        end
        TrackConn("ls_added", ls.DescendantAdded:Connect(BindLeaderstatsValue))
    end

    local function BindLevelGui(lvlObj)
        if not lvlObj then return end

        local function RefreshLevelGui()
            statValues.Level = ExtractLevelFromGui(lvlObj)
            RenderStats()
        end
        RefreshLevelGui()

        local function HookTarget(inst, tag)
            if inst:IsA("ValueBase") then
                TrackConn("lvl_val_" .. tag, inst:GetPropertyChangedSignal("Value"):Connect(RefreshLevelGui))
            elseif inst:IsA("TextLabel") or inst:IsA("TextButton") or inst:IsA("TextBox") then
                TrackConn("lvl_txt_" .. tag, inst:GetPropertyChangedSignal("Text"):Connect(RefreshLevelGui))
            end
        end

        HookTarget(lvlObj, "root")
        for idx, d in ipairs(lvlObj:GetDescendants()) do
            HookTarget(d, "desc_" .. idx)
        end

        local counter = 0
        TrackConn("lvl_desc_added", lvlObj.DescendantAdded:Connect(function(d)
            counter += 1
            HookTarget(d, "new_" .. counter)
            RefreshLevelGui()
        end))
    end

    local function HookLevelPath(plr)
        if not plr then return end

        local function TryBindFromPlayerGui(pg)
            if not pg then return end
            local core = pg:FindFirstChild("Core")
            local lvlStat = core and core:FindFirstChild("LeveltStat")
            if lvlStat then BindLevelGui(lvlStat) end

            TrackConn("pg_desc_added", pg.DescendantAdded:Connect(function(d)
                if d.Name == "LeveltStat" and d.Parent and d.Parent.Name == "Core" then
                    BindLevelGui(d)
                elseif d.Name == "Core" and d.Parent == pg then
                    local lsObj = d:FindFirstChild("LeveltStat")
                    if lsObj then BindLevelGui(lsObj) end
                end
            end))
        end

        local pg = plr:FindFirstChild("PlayerGui")
        if pg then TryBindFromPlayerGui(pg) end

        TrackConn("plr_child_pg", plr.ChildAdded:Connect(function(child)
            if child.Name == "PlayerGui" then TryBindFromPlayerGui(child) end
        end))
    end

    RenderCharacter()
    RenderStats()
    TrackConn("plr_disp", LocalPlayer:GetPropertyChangedSignal("DisplayName"):Connect(RenderCharacter))
    TrackConn("plr_name", LocalPlayer:GetPropertyChangedSignal("Name"):Connect(RenderCharacter))

    local existingLs = LocalPlayer:FindFirstChild("leaderstats")
    if existingLs then HookLeaderstats(existingLs) end
    TrackConn("plr_child_ls", LocalPlayer.ChildAdded:Connect(function(child)
        if child.Name == "leaderstats" then HookLeaderstats(child) end
    end))
    HookLevelPath(LocalPlayer)
end

--==================================================================
-- แท็บ Player
--==================================================================
do
    local PlayerTab = Window:Tab({ Title = "Player", Icon = "zap" })

    local targetWalkSpeed, targetJumpPower = 16, 50
    local flyEnabled, flySpeed = false, 60
    local flyBodyVel, flyBodyGyro
    local isInvisible = false
    local visibleParts = {}
    local invFeature
    local noclip, infJump, spin, spinSpeed = false, false, false, 10
    local gravOn, gravValue, gravDefault = false, 196, workspace.Gravity
    local godOn = false

    local function RefreshVisibleParts(char)
        visibleParts = {}
        if not char then return end
        for _, d in ipairs(char:GetDescendants()) do
            if d:IsA("BasePart") and d.Transparency == 0 then
                table.insert(visibleParts, d)
            end
        end
    end

    local function ApplyInvisibleVisual(enabled)
        local transparency = enabled and 0.5 or 0
        for i = #visibleParts, 1, -1 do
            local part = visibleParts[i]
            if part and part.Parent then
                part.Transparency = transparency
            else
                table.remove(visibleParts, i)
            end
        end
    end

    local function SetInvisibleState(enabled)
        isInvisible = enabled and true or false
        local char = LocalPlayer and LocalPlayer.Character
        if char and #visibleParts == 0 then RefreshVisibleParts(char) end
        ApplyInvisibleVisual(isInvisible)
        if invFeature and invFeature:Get() ~= isInvisible then
            invFeature:Set(isInvisible)
        end
    end

    local function ApplyWalkSpeed(hum)
        hum = hum or GetHumanoid()
        if hum then hum.WalkSpeed = targetWalkSpeed end
    end

    local function ApplyJump(hum)
        hum = hum or GetHumanoid()
        if not hum then return end
        if hum.UseJumpPower then
            hum.JumpPower = targetJumpPower
        else
            hum.JumpHeight = math.max(1, targetJumpPower / 7)
        end
    end

    local function ClearFlyForces()
        if flyBodyVel then pcall(function() flyBodyVel:Destroy() end) flyBodyVel = nil end
        if flyBodyGyro then pcall(function() flyBodyGyro:Destroy() end) flyBodyGyro = nil end
    end

    local function SetFlyState(enabled)
        flyEnabled = enabled and true or false
        local hum = GetHumanoid()
        local root = GetRootPart()

        ClearFlyForces()
        if flyEnabled then
            if hum then hum.PlatformStand = true end
            if root then
                local bv = Instance.new("BodyVelocity")
                bv.Name = "CrystalFlyVelocity"
                bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
                bv.Velocity = Vector3.zero
                bv.Parent = root
                flyBodyVel = bv

                local bg = Instance.new("BodyGyro")
                bg.Name = "CrystalFlyGyro"
                bg.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
                bg.P = 1e4
                bg.D = 1e2
                bg.CFrame = root.CFrame
                bg.Parent = root
                flyBodyGyro = bg
            end
        else
            if hum then
                hum.PlatformStand = false
                pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
            end
        end
    end

    local function BindCharacterMovement(char)
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 10)
        char:WaitForChild("HumanoidRootPart", 10)
        if not hum then return end

        RefreshVisibleParts(char)
        if isInvisible then SetInvisibleState(false) end

        ApplyWalkSpeed(hum)
        ApplyJump(hum)

        TrackConn("hum_ws_lock", hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
            if hum.WalkSpeed ~= targetWalkSpeed then hum.WalkSpeed = targetWalkSpeed end
        end))
        TrackConn("hum_jp_lock", hum:GetPropertyChangedSignal("JumpPower"):Connect(function()
            if hum.UseJumpPower and hum.JumpPower ~= targetJumpPower then
                hum.JumpPower = targetJumpPower
            end
        end))
        TrackConn("hum_jh_lock", hum:GetPropertyChangedSignal("JumpHeight"):Connect(function()
            if not hum.UseJumpPower then
                local desiredH = math.max(1, targetJumpPower / 7)
                if math.abs(hum.JumpHeight - desiredH) > 0.05 then hum.JumpHeight = desiredH end
            end
        end))

        if godOn then pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false) end) end
        if flyEnabled then
            task.defer(function()
                if flyEnabled then SetFlyState(true) end
            end)
        end
    end

    if LocalPlayer.Character then
        task.spawn(BindCharacterMovement, LocalPlayer.Character)
    end
    TrackConn("plr_char_added", LocalPlayer.CharacterAdded:Connect(function(c)
        task.spawn(BindCharacterMovement, c)
    end))

    ----------------------------------------------------------------
    -- UI: Movement
    ----------------------------------------------------------------
    PlayerTab:Section({ Title = "Movement", Side = "Left" })

    PlayerTab:Slider({ Title = "Walk Speed", Value = { Min = 16, Max = 250, Default = 16 }, Step = 1, Increment = 1,
        Flag = "Player_WalkSpeed",
        Callback = function(v) targetWalkSpeed = v ApplyWalkSpeed() end })
    PlayerTab:Slider({ Title = "Jump Power", Value = { Min = 50, Max = 300, Default = 50 }, Step = 1, Increment = 1,
        Flag = "Player_JumpPower",
        Callback = function(v) targetJumpPower = v ApplyJump() end })

    AddToggle(PlayerTab, { Id = "U_Noclip", Title = "Noclip", Desc = "ทะลุกำแพง", Key = Enum.KeyCode.N,
        Callback = function(v) noclip = v end })
    AddToggle(PlayerTab, { Id = "U_InfJump", Title = "Infinite Jump", Desc = "กระโดดกลางอากาศได้ไม่จำกัด", Key = Enum.KeyCode.J,
        Callback = function(v) infJump = v end })
    AddToggle(PlayerTab, { Id = "U_Spin", Title = "Spin", Desc = "หมุนตัว", Key = Enum.KeyCode.K,
        Callback = function(v) spin = v end })
    PlayerTab:Slider({ Title = "Spin Speed", Value = { Min = 1, Max = 50, Default = 10 }, Step = 1, Increment = 1,
        Flag = "U_SpinSpeed",
        Callback = function(v) spinSpeed = v end })
    AddToggle(PlayerTab, { Id = "U_GravOn", Title = "Custom Gravity", Desc = "ปรับแรงโน้มถ่วง", Key = Enum.KeyCode.O,
        Callback = function(v)
            gravOn = v
            if not v then workspace.Gravity = gravDefault end
        end })
    PlayerTab:Slider({ Title = "Gravity", Value = { Min = 0, Max = 400, Default = 196 }, Step = 5, Increment = 5,
        Flag = "U_Grav",
        Callback = function(v) gravValue = v end })

    ----------------------------------------------------------------
    -- UI: Fly & Invisible
    ----------------------------------------------------------------
    PlayerTab:Section({ Title = "Fly & Invisible", Side = "Right" })

    AddToggle(PlayerTab, { Id = "Player_Fly", Title = "Fly", Desc = "โหมดบิน (มือถือ: ดันจอยไปข้างหน้าพร้อมเงยกล้องเพื่อขึ้น)",
        Key = Enum.KeyCode.F,
        Callback = function(v) SetFlyState(v) end })
    PlayerTab:Slider({ Title = "Fly Speed", Value = { Min = 10, Max = 300, Default = 60 }, Step = 1, Increment = 1,
        Flag = "Player_FlySpeed",
        Callback = function(v) flySpeed = v end })
    PlayerTab:Divider()
    invFeature = AddToggle(PlayerTab, { Id = "Player_Invisible", Title = "Invisible", Desc = "ล่องหน", Key = Enum.KeyCode.G,
        Callback = function(v) SetInvisibleState(v) end })

    ----------------------------------------------------------------
    -- UI: Character
    ----------------------------------------------------------------
    PlayerTab:Section({ Title = "Character", Side = "Right" })

    AddToggle(PlayerTab, { Id = "U_God", Title = "God Mode (Client)", Desc = "ล็อกเลือดเต็มฝั่งเรา (บางเกมไม่ได้ผล)",
        Key = Enum.KeyCode.H,
        Callback = function(v)
            godOn = v
            local h = GetHumanoid()
            if h then pcall(function() h:SetStateEnabled(Enum.HumanoidStateType.Dead, not v) end) end
        end })
    AddAction(PlayerTab, "Act_Sit", "Sit", Enum.KeyCode.End, function()
        local h = GetHumanoid()
        if h then h.Sit = true end
    end)
    AddAction(PlayerTab, "Act_Reset", "Reset Character", Enum.KeyCode.Delete, function()
        local h = GetHumanoid()
        if h then h.Health = 0 end
    end)

    ----------------------------------------------------------------
    -- Loops
    ----------------------------------------------------------------
    TrackConn("u_noclip", RunService.Stepped:Connect(function()
        if not noclip then return end
        local c = LocalPlayer.Character
        if not c then return end
        for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
        end
    end))

    TrackConn("u_infjump", UserInputService.JumpRequest:Connect(function()
        if not infJump then return end
        local h = GetHumanoid()
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end))

    TrackConn("u_spin", RunService.Heartbeat:Connect(function()
        if not spin then return end
        local r = GetRootPart()
        if r then r.CFrame = r.CFrame * CFrame.Angles(0, math.rad(spinSpeed), 0) end
    end))

    TrackConn("u_god", RunService.Heartbeat:Connect(function()
        if not godOn then return end
        local h = GetHumanoid()
        if h and h.Health > 0 and h.Health < h.MaxHealth then h.Health = h.MaxHealth end
    end))

    TrackConn("u_gravity", RunService.Heartbeat:Connect(function()
        if gravOn then workspace.Gravity = gravValue end
    end))

    TrackConn("inv_heartbeat", RunService.Heartbeat:Connect(function()
        if not isInvisible then return end
        local char = LocalPlayer.Character
        local hum = GetHumanoid(char)
        local root = GetRootPart(char)
        if not hum or not root then return end

        local originalCFrame = root.CFrame
        local originalCameraOffset = hum.CameraOffset

        local downCFrame = originalCFrame * CFrame.new(0, -200000, 0)
        root.CFrame = downCFrame
        hum.CameraOffset = downCFrame:ToObjectSpace(CFrame.new(originalCFrame.Position)).Position

        RunService.RenderStepped:Wait()

        if root and root.Parent then root.CFrame = originalCFrame end
        if hum and hum.Parent then hum.CameraOffset = originalCameraOffset end
    end))

    TrackConn("move_lock_step", RunService.Heartbeat:Connect(function()
        local hum = GetHumanoid()
        if not hum then return end
        if hum.WalkSpeed ~= targetWalkSpeed then hum.WalkSpeed = targetWalkSpeed end
        if hum.UseJumpPower then
            if hum.JumpPower ~= targetJumpPower then hum.JumpPower = targetJumpPower end
        else
            local desiredH = math.max(1, targetJumpPower / 7)
            if math.abs(hum.JumpHeight - desiredH) > 0.05 then hum.JumpHeight = desiredH end
        end
    end))

    TrackConn("fly_renderstep", RunService.RenderStepped:Connect(function()
        if not flyEnabled then return end
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = GetRootPart(char)
        local cam = workspace.CurrentCamera
        if not hum or not root or not cam then return end

        if not flyBodyVel or not flyBodyVel.Parent or not flyBodyGyro or not flyBodyGyro.Parent then
            SetFlyState(true)
            if not flyBodyVel or not flyBodyGyro then return end
        end

        hum.PlatformStand = true

        local moveDir = hum.MoveDirection
        local flyVec = Vector3.zero

        if moveDir.Magnitude > 0.05 then
            local look, right = cam.CFrame.LookVector, cam.CFrame.RightVector
            local lf = Vector3.new(look.X, 0, look.Z)
            local rf = Vector3.new(right.X, 0, right.Z)
            lf = lf.Magnitude > 0.001 and lf.Unit or Vector3.zero
            rf = rf.Magnitude > 0.001 and rf.Unit or Vector3.zero
            local rawDir = (look * moveDir:Dot(lf)) + (right * moveDir:Dot(rf))
            if rawDir.Magnitude > 0.001 then
                flyVec = rawDir.Unit * flySpeed
            end
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            flyVec += Vector3.new(0, flySpeed, 0)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.C) then
            flyVec -= Vector3.new(0, flySpeed, 0)
        end

        flyBodyVel.Velocity = flyVec
        flyBodyGyro.CFrame = CFrame.lookAt(root.Position, root.Position + cam.CFrame.LookVector)
    end))
end

--==================================================================
-- แท็บ ESP (ScreenGui เส้นบาง 1px - ไม่ต้องใช้ Drawing API)
--==================================================================
do
    local EspTab = Window:Tab({ Title = "ESP", Icon = "eye" })

    local espEnabled = false
    local espBox, espName, espDistance, espHealth = true, true, true, true
    local espTracer, espTeamCheck, espTeamColor = false, false, false
    local espColor = Color3.fromRGB(168, 85, 247)
    local espMaxDist = 2000

    local espGui = Instance.new("ScreenGui")
    espGui.Name = "CrystalESPGui"
    espGui.IgnoreGuiInset = true
    espGui.ResetOnSpawn = false
    espGui.DisplayOrder = 999
    espGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function()
        espGui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
    end)
    if not espGui.Parent then
        espGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end

    local espObjects = {}

    local function MakeLine()
        local f = Instance.new("Frame")
        f.BorderSizePixel = 0
        f.BackgroundColor3 = espColor
        f.Visible = false
        f.Parent = espGui
        return f
    end

    local function MakeText(size, anchorY)
        local t = Instance.new("TextLabel")
        t.BackgroundTransparency = 1
        t.AnchorPoint = Vector2.new(0.5, anchorY)
        t.Size = UDim2.fromOffset(260, size + 2)
        t.Font = Enum.Font.Code
        t.TextSize = size
        t.TextStrokeTransparency = 0
        t.TextStrokeColor3 = Color3.new(0, 0, 0)
        t.Visible = false
        t.Parent = espGui
        return t
    end

    local function CreateEsp(plr)
        local tracer = MakeLine()
        tracer.AnchorPoint = Vector2.new(0.5, 0.5)
        local hpBg = MakeLine()
        hpBg.BackgroundColor3 = Color3.new(0, 0, 0)
        local e = {
            Top = MakeLine(), Bottom = MakeLine(), Left = MakeLine(), Right = MakeLine(),
            Tracer = tracer, HpBg = hpBg, HpFill = MakeLine(),
            Name = MakeText(13, 1), Dist = MakeText(12, 0),
        }
        espObjects[plr] = e
        return e
    end

    local function HideEntry(e)
        if not e then return end
        for _, v in pairs(e) do v.Visible = false end
    end

    local function RemoveEsp(plr)
        local e = espObjects[plr]
        if not e then return end
        for _, v in pairs(e) do pcall(function() v:Destroy() end) end
        espObjects[plr] = nil
    end

    local function UpdatePlayer(plr, cam, myPos, origin)
        local e = espObjects[plr] or CreateEsp(plr)

        local char = plr.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso"))
        if not hum or not root or hum.Health <= 0 then return HideEntry(e) end

        if espTeamCheck and LocalPlayer.Team and plr.Team == LocalPlayer.Team then
            return HideEntry(e)
        end

        local dist = (root.Position - myPos).Magnitude
        if dist > espMaxDist then return HideEntry(e) end

        local rp, onScreen = cam:WorldToViewportPoint(root.Position)
        if not onScreen or rp.Z <= 0 then return HideEntry(e) end

        local head = char:FindFirstChild("Head")
        local topWorld = head and (head.Position + Vector3.new(0, head.Size.Y * 0.5 + 0.3, 0)) or (root.Position + Vector3.new(0, 2.6, 0))
        local top = cam:WorldToViewportPoint(topWorld)
        local bot = cam:WorldToViewportPoint(root.Position - Vector3.new(0, 3.1, 0))

        local height = math.floor(math.max(10, math.abs(bot.Y - top.Y)))
        local width = math.floor(math.clamp(height * 0.58, 12, 300))
        local cx = math.floor(rp.X)
        local topY = math.floor(math.min(top.Y, bot.Y))
        local left = cx - math.floor(width / 2)
        local color = espColor
        if espTeamColor and plr.TeamColor then color = plr.TeamColor.Color end

        local t = 1
        e.Top.Position = UDim2.fromOffset(left, topY)
        e.Top.Size = UDim2.fromOffset(width, t)
        e.Bottom.Position = UDim2.fromOffset(left, topY + height - t)
        e.Bottom.Size = UDim2.fromOffset(width, t)
        e.Left.Position = UDim2.fromOffset(left, topY)
        e.Left.Size = UDim2.fromOffset(t, height)
        e.Right.Position = UDim2.fromOffset(left + width - t, topY)
        e.Right.Size = UDim2.fromOffset(t, height)
        for _, k in ipairs({ "Top", "Bottom", "Left", "Right" }) do
            e[k].BackgroundColor3 = color
            e[k].Visible = espBox
        end

        e.Name.Text = plr.DisplayName .. " (@" .. plr.Name .. ")"
        e.Name.TextColor3 = color
        e.Name.Position = UDim2.fromOffset(cx, topY - 2)
        e.Name.Visible = espName

        e.Dist.Text = math.floor(dist + 0.5) .. "m"
        e.Dist.TextColor3 = Color3.fromRGB(235, 235, 245)
        e.Dist.Position = UDim2.fromOffset(cx, topY + height + 2)
        e.Dist.Visible = espDistance

        if espTracer then
            local to = Vector2.new(cx, topY + height)
            local d = to - origin
            e.Tracer.BackgroundColor3 = color
            e.Tracer.Size = UDim2.fromOffset(d.Magnitude, 1)
            e.Tracer.Position = UDim2.fromOffset((origin.X + to.X) / 2, (origin.Y + to.Y) / 2)
            e.Tracer.Rotation = math.deg(math.atan2(d.Y, d.X))
            e.Tracer.Visible = true
        else
            e.Tracer.Visible = false
        end

        if espHealth then
            local pct = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
            local x = left - 5
            e.HpBg.Position = UDim2.fromOffset(x - 1, topY - 1)
            e.HpBg.Size = UDim2.fromOffset(4, height + 2)
            e.HpBg.Visible = true
            local fh = math.floor(height * pct)
            e.HpFill.Position = UDim2.fromOffset(x, topY + height - fh)
            e.HpFill.Size = UDim2.fromOffset(2, fh)
            e.HpFill.BackgroundColor3 = Color3.fromRGB(255, 60, 60):Lerp(Color3.fromRGB(60, 255, 90), pct)
            e.HpFill.Visible = true
        else
            e.HpBg.Visible = false
            e.HpFill.Visible = false
        end
    end

    -- Visuals state
    local Lighting = game:GetService("Lighting")
    local fbOn, fogOn, fovOn, fovValue = false, false, false, 70
    local saved = {
        Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime,
        GlobalShadows = Lighting.GlobalShadows, Ambient = Lighting.Ambient,
        FogEnd = Lighting.FogEnd,
    }
    local function IsCharPart(p)
        local m = p:FindFirstAncestorOfClass("Model")
        return m ~= nil and Players:GetPlayerFromCharacter(m) ~= nil
    end

    ----------------------------------------------------------------
    -- UI: ESP Controls
    ----------------------------------------------------------------
    EspTab:Section({ Title = "ESP Controls", Side = "Left" })

    AddToggle(EspTab, { Id = "ESP_Enabled", Title = "Enable ESP", Desc = "เปิด/ปิด ESP", Key = Enum.KeyCode.Z,
        Callback = function(v)
            espEnabled = v
            if not v then
                for _, e in pairs(espObjects) do HideEntry(e) end
            end
        end })
    AddToggle(EspTab, { Id = "ESP_Box", Title = "Box ESP", Desc = "กรอบรอบตัวผู้เล่น", Default = true, Key = Enum.KeyCode.F1,
        Callback = function(v) espBox = v end })
    AddToggle(EspTab, { Id = "ESP_Name", Title = "Name ESP", Desc = "แสดงชื่อ", Default = true, Key = Enum.KeyCode.F2,
        Callback = function(v) espName = v end })
    AddToggle(EspTab, { Id = "ESP_Distance", Title = "Distance ESP", Desc = "แสดงระยะห่าง", Default = true, Key = Enum.KeyCode.F3,
        Callback = function(v) espDistance = v end })
    AddToggle(EspTab, { Id = "ESP_Health", Title = "Health Bar", Desc = "แถบเลือดข้างกรอบ", Default = true, Key = Enum.KeyCode.F4,
        Callback = function(v) espHealth = v end })
    AddToggle(EspTab, { Id = "ESP_Tracer", Title = "Tracer ESP", Desc = "เส้นจากล่างจอไปหาผู้เล่น", Key = Enum.KeyCode.F5,
        Callback = function(v) espTracer = v end })

    ----------------------------------------------------------------
    -- UI: ESP Settings
    ----------------------------------------------------------------
    EspTab:Section({ Title = "ESP Settings", Side = "Right" })

    AddToggle(EspTab, { Id = "ESP_TeamCheck", Title = "Team Check", Desc = "ซ่อนผู้เล่นทีมเดียวกัน", Key = Enum.KeyCode.F6,
        Callback = function(v) espTeamCheck = v end })
    AddToggle(EspTab, { Id = "ESP_TeamColor", Title = "Use Team Color", Desc = "ใช้สีตามทีม", Key = Enum.KeyCode.F7,
        Callback = function(v) espTeamColor = v end })
    EspTab:Colorpicker({ Title = "ESP Color", Default = espColor, Value = espColor, Flag = "ESP_Color",
        Callback = function(c) espColor = c end })
    EspTab:Slider({ Title = "Max Distance", Value = { Min = 100, Max = 5000, Default = 2000 }, Step = 50, Increment = 50,
        Flag = "ESP_MaxDistance",
        Callback = function(v) espMaxDist = v end })

    ----------------------------------------------------------------
    -- UI: Visuals
    ----------------------------------------------------------------
    EspTab:Section({ Title = "Visuals", Side = "Right" })

    AddToggle(EspTab, { Id = "U_Fullbright", Title = "Fullbright", Desc = "สว่างทั้งแมพ", Key = Enum.KeyCode.B,
        Callback = function(v)
            fbOn = v
            if not v then
                Lighting.Brightness = saved.Brightness
                Lighting.ClockTime = saved.ClockTime
                Lighting.GlobalShadows = saved.GlobalShadows
                Lighting.Ambient = saved.Ambient
            end
        end })
    AddToggle(EspTab, { Id = "U_NoFog", Title = "No Fog", Desc = "ลบหมอก", Key = Enum.KeyCode.Y,
        Callback = function(v)
            fogOn = v
            if not v then Lighting.FogEnd = saved.FogEnd end
        end })
    AddToggle(EspTab, { Id = "U_FovOn", Title = "Custom FOV", Desc = "ปรับมุมกล้อง", Key = Enum.KeyCode.U,
        Callback = function(v) fovOn = v end })
    EspTab:Slider({ Title = "FOV", Value = { Min = 30, Max = 120, Default = 70 }, Step = 1, Increment = 1,
        Flag = "U_Fov",
        Callback = function(v) fovValue = v end })
    AddToggle(EspTab, { Id = "U_Xray", Title = "X-Ray", Desc = "มองทะลุสิ่งก่อสร้าง (เฉพาะฝั่งเรา)", Key = Enum.KeyCode.P,
        Callback = function(v)
            task.spawn(function()
                local n = 0
                for _, p in ipairs(workspace:GetDescendants()) do
                    if p:IsA("BasePart") and not IsCharPart(p) then
                        p.LocalTransparencyModifier = v and 0.7 or 0
                    end
                    n += 1
                    if n % 400 == 0 then task.wait() end
                end
            end)
        end })

    ----------------------------------------------------------------
    -- Loops
    ----------------------------------------------------------------
    TrackConn("esp_plr_removing", Players.PlayerRemoving:Connect(RemoveEsp))

    TrackConn("esp_renderstep", RunService.RenderStepped:Connect(function()
        if fbOn then
            Lighting.Brightness = 2
            Lighting.ClockTime = 14
            Lighting.GlobalShadows = false
            Lighting.Ambient = Color3.fromRGB(178, 178, 178)
        end
        if fogOn then Lighting.FogEnd = 1e9 end

        local cam = workspace.CurrentCamera
        if fovOn and cam then cam.FieldOfView = fovValue end

        if not espEnabled then
            for _, e in pairs(espObjects) do HideEntry(e) end
            return
        end
        if not cam then return end

        local myRoot = GetRootPart(LocalPlayer.Character)
        local myPos = myRoot and myRoot.Position or cam.CFrame.Position
        local vp = cam.ViewportSize
        local origin = Vector2.new(vp.X * 0.5, vp.Y)

        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                local ok = pcall(UpdatePlayer, plr, cam, myPos, origin)
                if not ok then HideEntry(espObjects[plr]) end
            end
        end
    end))
end

--==================================================================
-- แท็บ Teleport
--==================================================================
do
    local TpTab = Window:Tab({ Title = "Teleport", Icon = "map-pin" })
    local TeleportService = game:GetService("TeleportService")
    local HttpService = game:GetService("HttpService")
    local VirtualUser = game:GetService("VirtualUser")

    local tpTarget = nil
    local tpEnabled = false
    local tpLoopId = 0
    local tpDropdown
    local clickTp, antiAfk, spectating = false, true, false
    local savedCFrame

    local function GetPlayerNames()
        local names = {}
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then table.insert(names, plr.Name) end
        end
        table.sort(names)
        return names
    end

    local function RefreshDropdown()
        if not tpDropdown then return end
        local names = GetPlayerNames()
        if #names == 0 then names = { "(ไม่มีผู้เล่นอื่น)" } end
        for _, method in ipairs({ "Refresh", "SetValues", "SetOptions", "SetList" }) do
            if pcall(function() tpDropdown[method](tpDropdown, names) end) then break end
        end
        if tpTarget and not Players:FindFirstChild(tpTarget) then tpTarget = nil end
    end

    ----------------------------------------------------------------
    -- UI: Teleport to Player
    ----------------------------------------------------------------
    TpTab:Section({ Title = "Teleport to Player", Side = "Left" })

    local initialNames = GetPlayerNames()
    tpTarget = initialNames[1]
    tpDropdown = TpTab:Dropdown({
        Title = "Select Player",
        Values = #initialNames > 0 and initialNames or { "(ไม่มีผู้เล่นอื่น)" },
        Value = initialNames[1],
        Flag = "TP_Target",
        Callback = function(v)
            if type(v) == "table" then v = v[1] end
            tpTarget = v
        end,
    })
    TpTab:Button({ Title = "Refresh Players", Callback = RefreshDropdown })

    AddToggle(TpTab, { Id = "TP_Loop", Title = "Loop Teleport", Desc = "วาปไปหาผู้เล่นที่เลือกวนซ้ำ (เร็วสุด)",
        Key = Enum.KeyCode.L,
        Callback = function(v)
            tpEnabled = v
            tpLoopId += 1
            if not v then return end

            local myId = tpLoopId
            task.spawn(function()
                while tpEnabled and tpLoopId == myId do
                    pcall(function()
                        local target = tpTarget and Players:FindFirstChild(tpTarget)
                        local tRoot = target and GetRootPart(target.Character)
                        local myRoot = GetRootPart(LocalPlayer.Character)
                        if tRoot and myRoot then myRoot.CFrame = tRoot.CFrame end
                    end)
                    task.wait()
                end
            end)
        end })

    ----------------------------------------------------------------
    -- UI: Position & Camera
    ----------------------------------------------------------------
    TpTab:Section({ Title = "Position & Camera", Side = "Right" })

    AddToggle(TpTab, { Id = "U_ClickTp", Title = "Click TP", Desc = "PC: Ctrl + คลิกซ้าย / มือถือ: แตะพื้นเพื่อวาป",
        Key = Enum.KeyCode.V,
        Callback = function(v) clickTp = v end })
    AddToggle(TpTab, { Id = "U_Spectate", Title = "Spectate Target", Desc = "ดูมุมมองผู้เล่นที่เลือก", Key = Enum.KeyCode.Comma,
        Callback = function(v)
            spectating = v
            if not v then
                local h = GetHumanoid()
                if h and workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject = h end
            end
        end })
    AddAction(TpTab, "Act_Goto", "Goto Target", Enum.KeyCode.Home, function()
        local target = tpTarget and Players:FindFirstChild(tpTarget)
        local tr = target and GetRootPart(target.Character)
        local r = GetRootPart()
        if tr and r then r.CFrame = tr.CFrame * CFrame.new(0, 0, 3) end
    end)
    AddAction(TpTab, "Act_SavePos", "Save Position", Enum.KeyCode.PageUp, function()
        local r = GetRootPart()
        if r then savedCFrame = r.CFrame Notify("บันทึกตำแหน่งแล้ว") end
    end)
    AddAction(TpTab, "Act_LoadPos", "Load Position", Enum.KeyCode.PageDown, function()
        local r = GetRootPart()
        if r and savedCFrame then r.CFrame = savedCFrame else Notify("ยังไม่ได้บันทึกตำแหน่ง") end
    end)

    ----------------------------------------------------------------
    -- UI: Server
    ----------------------------------------------------------------
    TpTab:Section({ Title = "Server", Side = "Left" })

    AddToggle(TpTab, { Id = "U_AntiAfk", Title = "Anti AFK", Desc = "กันโดนเตะตอนไม่ได้ขยับ", Default = true,
        Key = Enum.KeyCode.Period,
        Callback = function(v) antiAfk = v end })
    AddAction(TpTab, "Act_Rejoin", "Rejoin", nil, function()
        TeleportService:Teleport(game.PlaceId, LocalPlayer)
    end)
    AddAction(TpTab, "Act_ServerHop", "Server Hop", nil, function()
        local ok, res = pcall(function()
            return HttpService:JSONDecode(game:HttpGet(
                "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
        end)
        if ok and res and res.data then
            for _, s in ipairs(res.data) do
                if s.id ~= game.JobId and s.playing < s.maxPlayers then
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id, LocalPlayer)
                    return
                end
            end
        end
        Notify("หาเซิร์ฟเวอร์ไม่เจอ")
    end)

    ----------------------------------------------------------------
    -- Events
    ----------------------------------------------------------------
    TrackConn("tp_plr_added", Players.PlayerAdded:Connect(function()
        task.wait(0.5)
        RefreshDropdown()
    end))
    TrackConn("tp_plr_removing", Players.PlayerRemoving:Connect(function()
        task.wait(0.1)
        RefreshDropdown()
    end))

    local mouse = LocalPlayer:GetMouse()
    TrackConn("u_clicktp", UserInputService.InputBegan:Connect(function(input, gp)
        if gp or not clickTp then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1
            and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
            local r = GetRootPart()
            if r and mouse.Hit then
                r.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0))
            end
        end
    end))

    TrackConn("u_touchtp", UserInputService.TouchTapInWorld:Connect(function(pos, processed)
        if processed or not clickTp then return end
        local cam = workspace.CurrentCamera
        local r = GetRootPart()
        if not cam or not r then return end
        local ray = cam:ViewportPointToRay(pos.X, pos.Y)
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = { LocalPlayer.Character }
        local res = workspace:Raycast(ray.Origin, ray.Direction * 2000, params)
        if res then r.CFrame = CFrame.new(res.Position + Vector3.new(0, 3, 0)) end
    end))

    TrackConn("u_spectate", RunService.Heartbeat:Connect(function()
        if not spectating then return end
        local cam = workspace.CurrentCamera
        local target = tpTarget and Players:FindFirstChild(tpTarget)
        local th = target and target.Character and target.Character:FindFirstChildOfClass("Humanoid")
        if cam and th and cam.CameraSubject ~= th then cam.CameraSubject = th end
    end))

    TrackConn("u_afk", LocalPlayer.Idled:Connect(function()
        if not antiAfk then return end
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end))
end

--==================================================================
Window:Category("Misc")
Window:AddSettingsTab("Settings")
Window:SelectTab(1)

CrystalUI:Notify({ Title = "Hello", Content = "โหลดสำเร็จ", Duration = 4, Type = "success" })
