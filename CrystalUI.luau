local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TextService = game:GetService("TextService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local ContextActionService = game:GetService("ContextActionService")
local RunService = game:GetService("RunService")

local CrystalUI = {}
CrystalUI.__index = CrystalUI
CrystalUI.Version = "5.0"

local FontPresets = {
    Tech = {Bold = Enum.Font.Oswald, Medium = Enum.Font.TitilliumWeb, Regular = Enum.Font.TitilliumWeb, Mono = Enum.Font.RobotoMono},
    Fredoka = {Bold = Enum.Font.FredokaOne, Medium = Enum.Font.FredokaOne, Regular = Enum.Font.FredokaOne, Mono = Enum.Font.RobotoMono},
    Mix = {Bold = Enum.Font.FredokaOne, Medium = Enum.Font.Nunito, Regular = Enum.Font.Nunito, Mono = Enum.Font.RobotoMono},
    Gotham = {Bold = Enum.Font.GothamBold, Medium = Enum.Font.GothamMedium, Regular = Enum.Font.Gotham, Mono = Enum.Font.Code},
}
local Fonts = {}
for k, v in pairs(FontPresets.Tech) do Fonts[k] = v end
CrystalUI.FontNames = {"Tech", "Fredoka", "Mix", "Gotham"}
CrystalUI.CurrentFont = "Tech"
function CrystalUI:SetFont(name)
    local p = FontPresets[name]
    if not p then return false end
    for k, v in pairs(p) do Fonts[k] = v end
    CrystalUI.CurrentFont = name
    return true
end

local Presets = {
    Purple = {
        Bg = Color3.fromRGB(11, 10, 18), Sidebar = Color3.fromRGB(15, 13, 24), Card = Color3.fromRGB(20, 18, 31),
        CardHover = Color3.fromRGB(29, 26, 45), InputBg = Color3.fromRGB(13, 12, 21),
        Purple = Color3.fromRGB(152, 108, 226), Pink = Color3.fromRGB(206, 164, 248),
        Text = Color3.fromRGB(238, 234, 248), Muted = Color3.fromRGB(128, 122, 154), Stroke = Color3.fromRGB(38, 33, 58),
    },
    Dark = {
        Bg = Color3.fromRGB(15, 15, 17), Sidebar = Color3.fromRGB(21, 21, 24), Card = Color3.fromRGB(28, 28, 32),
        CardHover = Color3.fromRGB(40, 40, 46), InputBg = Color3.fromRGB(20, 20, 23),
        Purple = Color3.fromRGB(236, 236, 240), Pink = Color3.fromRGB(160, 160, 170),
        Text = Color3.fromRGB(240, 240, 244), Muted = Color3.fromRGB(140, 140, 150), Stroke = Color3.fromRGB(52, 52, 60),
    },
    ["Dark Blue"] = {
        Bg = Color3.fromRGB(9, 14, 32), Sidebar = Color3.fromRGB(13, 20, 43), Card = Color3.fromRGB(19, 29, 58),
        CardHover = Color3.fromRGB(28, 42, 80), InputBg = Color3.fromRGB(12, 19, 40),
        Purple = Color3.fromRGB(59, 130, 246), Pink = Color3.fromRGB(34, 211, 238),
        Text = Color3.fromRGB(232, 240, 255), Muted = Color3.fromRGB(125, 145, 185), Stroke = Color3.fromRGB(36, 54, 96),
    },
    Rainbow = {
        Bg = Color3.fromRGB(14, 14, 20), Sidebar = Color3.fromRGB(20, 20, 28), Card = Color3.fromRGB(27, 27, 38),
        CardHover = Color3.fromRGB(39, 39, 54), InputBg = Color3.fromRGB(19, 19, 27),
        Purple = Color3.fromHSV(0, 0.7, 1), Pink = Color3.fromHSV(0.12, 0.7, 1),
        Text = Color3.fromRGB(244, 244, 250), Muted = Color3.fromRGB(150, 150, 170), Stroke = Color3.fromRGB(52, 52, 72),
    },
}
local function Derive(bg, a1, a2)
    local W, K = Color3.new(1, 1, 1), Color3.new(0, 0, 0)
    return {
        Bg = bg, Sidebar = bg:Lerp(W, 0.035), Card = bg:Lerp(W, 0.075), CardHover = bg:Lerp(W, 0.14),
        InputBg = bg:Lerp(K, 0.18), Purple = a1, Pink = a2,
        Text = Color3.fromRGB(240, 240, 246):Lerp(a1, 0.06), Muted = bg:Lerp(W, 0.5):Lerp(a1, 0.08),
        Stroke = bg:Lerp(W, 0.15):Lerp(a1, 0.12),
    }
end
local RGB = Color3.fromRGB
Presets.Emerald   = Derive(RGB(8, 18, 15),  RGB(16, 185, 129), RGB(110, 231, 183))
Presets.Plant     = Derive(RGB(10, 17, 11), RGB(74, 222, 128), RGB(190, 242, 100))
Presets.Midnight  = Derive(RGB(8, 10, 24),  RGB(99, 102, 241), RGB(56, 189, 248))
Presets.Ocean     = Derive(RGB(6, 16, 24),  RGB(14, 165, 233), RGB(45, 212, 191))
Presets.Violet    = Derive(RGB(15, 9, 28),  RGB(139, 92, 246), RGB(217, 70, 239))
Presets.Rose      = Derive(RGB(22, 9, 14),  RGB(244, 63, 94),  RGB(251, 146, 180))
Presets.Crimson   = Derive(RGB(20, 8, 8),   RGB(239, 68, 68),  RGB(251, 146, 60))
Presets.Sunset    = Derive(RGB(21, 13, 8),  RGB(249, 115, 22), RGB(250, 204, 21))
Presets.Amber     = Derive(RGB(20, 16, 8),  RGB(234, 179, 8),  RGB(253, 224, 71))
Presets.Sakura    = Derive(RGB(22, 12, 18), RGB(244, 114, 182), RGB(253, 186, 216))
Presets.Monokai   = Derive(RGB(25, 24, 20), RGB(166, 226, 46), RGB(249, 38, 114))
Presets.Dracula   = Derive(RGB(21, 22, 30), RGB(189, 147, 249), RGB(255, 121, 198))
Presets.Nord      = Derive(RGB(20, 24, 32), RGB(136, 192, 208), RGB(129, 161, 193))
Presets.Cyberpunk = Derive(RGB(12, 8, 22),  RGB(0, 240, 255), RGB(255, 0, 170))
Presets.Mocha     = Derive(RGB(20, 15, 13), RGB(205, 150, 105), RGB(240, 200, 160))
CrystalUI.ThemeNames = {
    "Purple", "Dark", "Dark Blue", "Midnight", "Ocean", "Emerald", "Plant", "Violet", "Rose", "Crimson",
    "Sunset", "Amber", "Sakura", "Monokai", "Dracula", "Nord", "Cyberpunk", "Mocha", "Rainbow",
}
CrystalUI.CurrentTheme = "Purple"

local ToggleGreen = Color3.fromRGB(34, 197, 94)
local Theme = {Danger = Color3.fromRGB(239, 68, 68)}
for k, v in pairs(Presets.Purple) do Theme[k] = v end
CrystalUI.Theme = Theme

-- performance switches (Settings > Performance). true = effect enabled
CrystalUI.Perf = {
    Borders = true, Ticks = true, Particles = true, PillPulse = true,
    Rainbow = true, Animations = true, InfoLive = true,
}
local Perf = CrystalUI.Perf

local RootGui
local ThemeHooks = {}
local Connections = {}
local Listening = 0
local WindowCount = 0

local function Themed(inst, fn)
    fn()
    table.insert(ThemeHooks, {inst = inst, fn = fn})
end

local function Accent(inst, prop, key)
    Themed(inst, function() inst[prop] = Theme[key] end)
end

local function ApplyTheme()
    for i = #ThemeHooks, 1, -1 do
        local h = ThemeHooks[i]
        if RootGui and h.inst:IsDescendantOf(RootGui) then
            pcall(h.fn)
        else
            table.remove(ThemeHooks, i)
        end
    end
end

local THEME_KEYS = {"Bg", "Sidebar", "Card", "CardHover", "InputBg", "Text", "Muted", "Stroke", "Purple", "Pink"}
local function ColorKey(c)
    return math.floor(c.R * 255 + 0.5) * 65536 + math.floor(c.G * 255 + 0.5) * 256 + math.floor(c.B * 255 + 0.5)
end

local function Recolor(old)
    if not RootGui then return end
    local map = {}
    local function add(a, b) local k = ColorKey(a); if map[k] == nil then map[k] = b end end
    for _, k in ipairs(THEME_KEYS) do
        if old[k] ~= Theme[k] then add(old[k], Theme[k]) end
    end
    if old.Bg ~= Theme.Bg or old.Sidebar ~= Theme.Sidebar then
        add(old.Bg:Lerp(old.Sidebar, 0.8), Theme.Bg:Lerp(Theme.Sidebar, 0.8))
    end
    if next(map) == nil then return end
    local function fix(inst, prop)
        if inst:GetAttribute("NoRecolor") then return end
        local n = map[ColorKey(inst[prop])]
        if n then inst[prop] = n end
    end
    for _, d in ipairs(RootGui:GetDescendants()) do
        if d:IsA("GuiObject") then
            fix(d, "BackgroundColor3")
            if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then fix(d, "TextColor3") end
            if d:IsA("ImageLabel") or d:IsA("ImageButton") then fix(d, "ImageColor3") end
            if d:IsA("ScrollingFrame") then fix(d, "ScrollBarImageColor3") end
            if d:IsA("TextBox") then fix(d, "PlaceholderColor3") end
        elseif d:IsA("UIStroke") then
            fix(d, "Color")
        end
    end
end

function CrystalUI:SetTheme(t)
    local old = table.clone(Theme)
    for k, v in pairs(t or {}) do
        if Theme[k] ~= nil and typeof(v) == "Color3" then Theme[k] = v end
    end
    Recolor(old)
    ApplyTheme()
end

local rainbowConn
function CrystalUI:SetThemePreset(name)
    local p = Presets[name]
    if not p then return false end
    if rainbowConn then rainbowConn:Disconnect() rainbowConn = nil end
    CrystalUI.CurrentTheme = name
    CrystalUI:SetTheme(p)
    if name == "Rainbow" then
        local h, acc = 0, 0
        rainbowConn = game:GetService("RunService").Heartbeat:Connect(function(dt)
            if not Perf.Rainbow then acc = 0 return end
            acc += dt
            if acc < 0.3 then return end
            h = (h + acc * 0.12) % 1
            acc = 0
            CrystalUI:SetTheme({Purple = Color3.fromHSV(h, 0.7, 1), Pink = Color3.fromHSV((h + 0.12) % 1, 0.7, 1)})
        end)
        table.insert(Connections, rainbowConn)
    end
    return true
end

local function Connect(signal, fn)
    local c = signal:Connect(fn)
    table.insert(Connections, c)
    return c
end

local Click

local function New(class, props, parent)
    local inst = Instance.new(class)
    for k, v in pairs(props or {}) do inst[k] = v end
    if class == "TextButton" or class == "ImageButton" then
        inst.Activated:Connect(function() Click() end)
    end
    if parent then inst.Parent = parent end
    return inst
end

local function Tween(obj, props, t, style, dir)
    if not obj or not obj.Parent then return end
    local dur = Perf.Animations and (t or 0.2) or 0
    local anim = TweenService:Create(obj, TweenInfo.new(dur, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
    anim:Play()
    return anim
end

local function Corner(parent, r)
    return New("UICorner", {CornerRadius = UDim.new(0, r or 8)}, parent)
end

local function Stroke(parent, color, thickness, trans)
    return New("UIStroke", {
        Color = color or Theme.Stroke,
        Thickness = thickness or 1,
        Transparency = trans or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, parent)
end

local function AccentGradient(parent, rot)
    local g = New("UIGradient", {Rotation = rot or 0}, parent)
    Themed(g, function() g.Color = ColorSequence.new(Theme.Purple, Theme.Pink) end)
    return g
end

local function Txt(props, parent)
    local p = {
        BackgroundTransparency = 1,
        Font = Fonts.Medium,
        TextSize = 13,
        TextColor3 = Theme.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = "",
    }
    for k, v in pairs(props) do p[k] = v end
    return New("TextLabel", p, parent)
end

CrystalUI.Sounds = {
    Load = "rbxassetid://110041579614580",
    Done = "rbxasset://sounds/electronicpingshort.wav",
    Click = "rbxasset://sounds/button.wav",
}
local function PlaySfx(id, volume)
    if id == nil or id == false or id == "" then return end
    if type(id) == "number" or tostring(id):match("^%d+$") then id = "rbxassetid://" .. tostring(id) end
    task.spawn(function()
        pcall(function()
            local snd = Instance.new("Sound")
            snd.SoundId = tostring(id)
            snd.Volume = volume or 0.6
            snd.Parent = game:GetService("SoundService")
            snd:Play()
            task.delay(5, function() if snd then snd:Destroy() end end)
        end)
    end)
end

local ClickState = {Enabled = true, Id = nil, Volume = 0.5}

Click = function()
    if ClickState.Enabled then
        PlaySfx(ClickState.Id or CrystalUI.Sounds.Click, ClickState.Volume)
    end
end

local function Safe(cb, ...)
    if type(cb) ~= "function" then return end
    local ok, err = pcall(cb, ...)
    if not ok then warn("[CrystalUI] callback error: " .. tostring(err)) end
end

local function PointerPos(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        return Vector2.new(input.Position.X, input.Position.Y)
    end
    return UserInputService:GetMouseLocation()
end

local function IsPress(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local function IsMove(input)
    return input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch
end

local function AutoOrder(container)
    local n = 0
    container.ChildAdded:Connect(function(c)
        if c:IsA("GuiObject") then
            n += 1
            c.LayoutOrder = n
        end
    end)
end

local function GetGuiParent()
    local ok, res = pcall(function()
        if gethui then return gethui() end
        return CoreGui
    end)
    if ok and res then
        local valid = pcall(function() return res:GetChildren() end)
        if valid then return res end
    end
    return Players.LocalPlayer:WaitForChild("PlayerGui")
end

local IconLib
do
    local ok, lib = pcall(function()
        return loadstring(game:HttpGetAsync("https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"))()
    end)
    if ok and type(lib) == "table" then
        IconLib = lib
        pcall(function() lib.SetIconsType("lucide") end)
    end
end

local function ResolveIcon(name)
    if not IconLib or type(name) ~= "string" or name == "" then return nil end
    local ok, res = pcall(function() return IconLib.GetIcon(name) end)
    if ok and res then return res end
    return nil
end

local function IconProp(obj)
    return obj:IsA("ImageLabel") and "ImageColor3" or "TextColor3"
end

local function MakeIcon(parent, name, size, color, props, fallback)
    size = size or 18
    local nameStr = tostring(name or "")
    if nameStr:match("^%d+$") then nameStr = "rbxassetid://" .. nameStr end
    if nameStr:find("^rbxassetid://") then
        local img = New("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(size, size),
            Image = nameStr,
            ScaleType = Enum.ScaleType.Fit,
            ResampleMode = Enum.ResamplerMode.Pixelated,
        }, parent)
        img:SetAttribute("Custom", true)
        if props then for k, v in pairs(props) do img[k] = v end end
        return img
    end

    local res = ResolveIcon(name)
    local obj
    if res then
        obj = New("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(size, size),
            ImageColor3 = color or Theme.Text,
            ScaleType = Enum.ScaleType.Fit,
        }, parent)
        if type(res) == "table" then
            obj.Image = res.Image or res[1] or ""
            if res.ImageRectSize then obj.ImageRectSize = res.ImageRectSize end
            if res.ImageRectPosition then obj.ImageRectPosition = res.ImageRectPosition end
        else
            obj.Image = tostring(res)
        end
    else
        local glyph = fallback
        if not glyph and type(name) == "string" and name ~= "" and not name:match("^[%w%-:_]+$") then glyph = name end
        if glyph then
            obj = New("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(size, size),
                Text = glyph,
                TextSize = math.max(10, size - 3),
                Font = Fonts.Bold,
                TextColor3 = color or Theme.Text,
            }, parent)
        end
    end
    if obj and props then for k, v in pairs(props) do obj[k] = v end end
    return obj
end

local Env = (getgenv and getgenv()) or _G
if Env.__CrystalUI_Cleanup then pcall(Env.__CrystalUI_Cleanup) end

local GuiParent = GetGuiParent()
local oldGui = GuiParent:FindFirstChild("CrystalUI_WindSystem")
if oldGui then oldGui:Destroy() end

RootGui = New("ScreenGui", {
    Name = "CrystalUI_WindSystem",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 999,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, GuiParent)
pcall(function() RootGui.ScreenInsets = Enum.ScreenInsets.None end)

local SinkCount = 0
local SinkName = "CrystalUI_InputSink"

local function Cleanup()
    pcall(function() ContextActionService:UnbindAction(SinkName) end)
    SinkCount = 0
    for _, c in ipairs(Connections) do pcall(function() c:Disconnect() end) end
    table.clear(Connections)
    table.clear(ThemeHooks)
    if RootGui then RootGui:Destroy() end
end
Env.__CrystalUI_Cleanup = Cleanup
function CrystalUI:Destroy() Cleanup() end

local function Alive() return RootGui and RootGui.Parent ~= nil end

local function ScreenSize()
    local cam = workspace.CurrentCamera
    local v = cam and cam.ViewportSize
    if v and v.X > 100 and v.Y > 100 then return v end
    v = RootGui.AbsoluteSize
    if v.X > 100 and v.Y > 100 then return v end
    return Vector2.new(1280, 720)
end

local function SinkBegin()
    SinkCount += 1
    if SinkCount == 1 then
        pcall(function()
            ContextActionService:BindActionAtPriority(SinkName, function()
                return Enum.ContextActionResult.Sink
            end, false, Enum.ContextActionPriority.High.Value + 100,
                Enum.UserInputType.MouseButton1, Enum.UserInputType.MouseButton2,
                Enum.UserInputType.MouseMovement, Enum.UserInputType.MouseWheel,
                Enum.UserInputType.Touch)
        end)
    end
    local released = false
    return function()
        if released then return end
        released = true
        SinkCount = math.max(0, SinkCount - 1)
        if SinkCount == 0 then
            pcall(function() ContextActionService:UnbindAction(SinkName) end)
        end
    end
end

local function MakeDraggable(handle, target, canDrag)
    local dragging, moved = false, false
    local dragStart, startPos, startAbs
    local releaseSink

    handle.InputBegan:Connect(function(input)
        if IsPress(input) then
            if canDrag and not canDrag() then return end
            if releaseSink then releaseSink() end
            releaseSink = SinkBegin()
            dragging, moved = true, false
            dragStart = input.Position
            startPos = target.Position
            startAbs = target.AbsolutePosition
        end
    end)

    Connect(UserInputService.InputChanged, function(input)
        if dragging and IsMove(input) then
            local delta = input.Position - dragStart
            if delta.Magnitude > 4 then moved = true end
            target.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + math.round(delta.X),
                startPos.Y.Scale, startPos.Y.Offset + math.round(delta.Y)
            )
        end
    end)

    Connect(UserInputService.InputEnded, function(input)
        if IsPress(input) then
            dragging = false
            if releaseSink then releaseSink() releaseSink = nil end
        end
    end)

    return function() return moved end
end

local function EncodeValue(v)
    if typeof(v) == "Color3" then
        return {__color = {math.floor(v.R * 255 + 0.5), math.floor(v.G * 255 + 0.5), math.floor(v.B * 255 + 0.5)}}
    end
    return v
end

local function DecodeValue(v)
    if type(v) == "table" and v.__color then
        return Color3.fromRGB(v.__color[1], v.__color[2], v.__color[3])
    end
    return v
end

local function HasFS()
    return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
        and type(isfolder) == "function" and type(makefolder) == "function" and type(listfiles) == "function"
end

local NotifHolder = New("Frame", {
    Name = "Notifications",
    Size = UDim2.new(0, 300, 1, -24),
    Position = UDim2.new(1, -312, 0, 12),
    BackgroundTransparency = 1,
    ZIndex = 150,
}, RootGui)

New("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder,
    VerticalAlignment = Enum.VerticalAlignment.Bottom,
    HorizontalAlignment = Enum.HorizontalAlignment.Right,
}, NotifHolder)

local NotifSeq = 0
local NotifSlots = {}
local NotifColors = {
    warning = Color3.fromRGB(250, 204, 21),
    error = Color3.fromRGB(248, 113, 113),
}

function CrystalUI:Notify(opts)
    if not Alive() then return end
    opts = opts or {}
    local title = opts.Title or "Crystal UI"
    local content = opts.Content or ""
    local duration = opts.Duration or 3.5
    local kindColor = NotifColors[opts.Type]

    local textH = content == "" and 0 or TextService:GetTextSize(content, 12, Fonts.Regular, Vector2.new(262, 1000)).Y
    local h = math.max(52, 34 + textH + 12)

    while #NotifSlots >= 5 do
        local oldest = table.remove(NotifSlots, 1)
        if oldest then oldest:Destroy() end
    end

    NotifSeq += 1
    local Slot = New("Frame", {Size = UDim2.new(1, 0, 0, h), BackgroundTransparency = 1, LayoutOrder = NotifSeq}, NotifHolder)
    table.insert(NotifSlots, Slot)

    local Card = New("CanvasGroup", {
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(1, 330, 0, 0),
        BackgroundColor3 = Theme.Card,
    }, Slot)
    Corner(Card, 9)
    local st = Stroke(Card, kindColor or Theme.Stroke, 1.1)

    local Accent1 = New("Frame", {Size = UDim2.new(0, 3, 1, 0), BackgroundColor3 = kindColor or Color3.new(1, 1, 1), BorderSizePixel = 0}, Card)
    local LifeBar = New("Frame", {
        Size = UDim2.new(1, 0, 0, 2),
        Position = UDim2.new(0, 0, 1, -2),
        BackgroundColor3 = kindColor or Color3.new(1, 1, 1),
        BorderSizePixel = 0,
    }, Card)
    if not kindColor then
        AccentGradient(Accent1, 90)
        AccentGradient(LifeBar, 0)
    end

    Txt({Size = UDim2.new(1, -24, 0, 20), Position = UDim2.fromOffset(14, 8), Text = title, Font = Fonts.Bold, TextTruncate = Enum.TextTruncate.AtEnd}, Card)
    Txt({
        Size = UDim2.new(1, -28, 1, -34), Position = UDim2.fromOffset(14, 28), Text = content,
        Font = Fonts.Regular, TextSize = 12, TextColor3 = Theme.Muted, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top,
    }, Card)

    local dismissed = false
    local function Dismiss()
        if dismissed then return end
        dismissed = true
        Tween(Card, {Position = UDim2.new(1, 330, 0, 0)}, 0.24)
        task.delay(0.26, function()
            if Slot.Parent then
                Tween(Slot, {Size = UDim2.new(1, 0, 0, 0)}, 0.16)
                task.delay(0.18, function()
                    local i = table.find(NotifSlots, Slot)
                    if i then table.remove(NotifSlots, i) end
                    Slot:Destroy()
                end)
            end
        end)
    end

    local click = New("TextButton", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 5}, Card)
    click.MouseButton1Click:Connect(Dismiss)

    Tween(Card, {Position = UDim2.new(0, 0, 0, 0)}, 0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    Tween(LifeBar, {Size = UDim2.new(0, 0, 0, 2)}, duration, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
    task.delay(duration, Dismiss)
end

function CrystalUI:Dialog(opts)
    if not Alive() then return end
    opts = opts or {}
    local content = opts.Content or ""
    local textH = content == "" and 0 or TextService:GetTextSize(content, 12, Fonts.Regular, Vector2.new(300, 1000)).Y
    local boxW, boxH = 340, math.max(130, 104 + textH)

    local Overlay = New("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 1, Active = true, ZIndex = 200,
    }, RootGui)

    local Box = New("CanvasGroup", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(boxW - 30, boxH - 15),
        BackgroundColor3 = Theme.Bg,
        GroupTransparency = 1,
        ZIndex = 201,
    }, Overlay)
    Corner(Box, 10)
    Stroke(Box, Theme.Stroke, 1.2)

    Txt({Size = UDim2.new(1, -28, 0, 26), Position = UDim2.fromOffset(16, 14), Text = opts.Title or "Confirm", Font = Fonts.Bold, TextSize = 15}, Box)
    Txt({
        Size = UDim2.new(1, -32, 0, textH + 2), Position = UDim2.fromOffset(16, 44), Text = content,
        Font = Fonts.Regular, TextSize = 12, TextColor3 = Theme.Muted, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top,
    }, Box)

    local BtnRow = New("Frame", {Size = UDim2.new(1, -32, 0, 34), Position = UDim2.new(0, 16, 1, -50), BackgroundTransparency = 1}, Box)
    New("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, BtnRow)

    local closed = false
    local function Close(cb)
        if closed then return end
        closed = true
        Tween(Overlay, {BackgroundTransparency = 1}, 0.18)
        Tween(Box, {GroupTransparency = 1, Size = UDim2.fromOffset(boxW - 30, boxH - 15)}, 0.18)
        task.delay(0.2, function()
            if Overlay.Parent then Overlay:Destroy() end
            Safe(cb)
        end)
    end

    local hideCancel = opts.HideCancel == true
    local function MakeBtn(text, primary, cb)
        local white = primary and not opts.Danger
        local b = New("TextButton", {
            Size = hideCancel and UDim2.new(1, 0, 1, 0) or UDim2.new(0.5, -4, 1, 0),
            BackgroundColor3 = primary and (opts.Danger and Theme.Danger or Color3.fromRGB(240, 242, 247)) or Theme.Card,
            Text = text, Font = Fonts.Bold, TextSize = 12, TextColor3 = white and Theme.Bg or Theme.Text,
            AutoButtonColor = false, ZIndex = 202,
        }, BtnRow)
        Corner(b, 9)
        if not primary then Stroke(b, Theme.Stroke, 1) end
        b.MouseButton1Click:Connect(function() Close(cb) end)
    end

    if not hideCancel then MakeBtn(opts.CancelText or "Cancel", false, opts.OnCancel) end
    MakeBtn(opts.ConfirmText or "Confirm", true, opts.OnConfirm)

    Tween(Overlay, {BackgroundTransparency = 0.45}, 0.2)
    Tween(Box, {GroupTransparency = 0, Size = UDim2.fromOffset(boxW, boxH)}, 0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

local HEX_COLUMN, HEX_TIP, HEX_LINE = 0.27, 0.03, 2
local REACH_X = HEX_COLUMN + HEX_TIP

-- ===== Slanted edge for buttons / inputs / dropdowns =====
-- A UIGradient with a hard transparency step is rotated so its cut is parallel to the hex line.
local SlantOf = setmetatable({}, {__mode = "k"})
local function AddSlant(root, gui, stroke)
    if not root or not gui then return end
    local g = gui:FindFirstChildOfClass("UIGradient") or New("UIGradient", {}, gui)
    local sg = stroke and New("UIGradient", {}, stroke) or nil
    local list = SlantOf[root]
    if not list then list = {} SlantOf[root] = list end
    table.insert(list, {gui = gui, grad = g, sgrad = sg, stroke = stroke, lastRot = nil, lastP = nil, cut = true})
end

local function SlantSeq(p, eps, right)
    -- softer feather so the cut doesn't look like a hard knife edge
    eps = math.max(eps or 0.002, 0.0035)
    if right then
        if p <= eps then return NumberSequence.new(0) end
        p = math.min(p, 1 - eps * 2)
        local a = math.max(0, p - eps * 0.35)
        local b = math.min(1, p + eps)
        return NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(a, 1),
            NumberSequenceKeypoint.new(p, 0.45), NumberSequenceKeypoint.new(b, 0),
            NumberSequenceKeypoint.new(1, 0),
        })
    end
    if p >= 1 - eps then return NumberSequence.new(0) end
    p = math.max(p, eps)
    local a = math.max(0, p - eps * 0.15)
    local b = math.min(1, p + eps)
    return NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(a, 0),
        NumberSequenceKeypoint.new(p, 0.45), NumberSequenceKeypoint.new(b, 1),
        NumberSequenceKeypoint.new(1, 1),
    })
end

-- gradient rotation / cut position for a cut along the line (xa,ya)->(xb,yb) through rect ap/sz
local function CutOf(ap, sz, xa, ya, xb, yb)
    local H, dx = yb - ya, xb - xa
    local len = math.sqrt(dx * dx + H * H)
    local nx, ny = H / len, -dx / len
    local cx, cy = ap.X + sz.X / 2, ap.Y + sz.Y / 2
    local ext = sz.X * math.abs(nx) + sz.Y * math.abs(ny)
    local p = 0.5 + ((xa - cx) * nx + (ya - cy) * ny) / ext
    return math.deg(math.atan2(ny, nx)), p, ext
end

local function SlantLine(parent, gui)
    local line = New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, ZIndex = gui.ZIndex + 1, Name = "SlantEdge",
    }, parent)
    line:SetAttribute("NoRecolor", true)
    return line
end

local function DrawEdge(line, stroke, ox, oy, sc, xa, ya, xb, yb, visible)
    line.Visible = visible
    if not visible then return end
    local dx, H = xb - xa, yb - ya
    line.Position = UDim2.fromOffset(((xa + xb) / 2 - ox) / sc, ((ya + yb) / 2 - oy) / sc)
    line.Size = UDim2.fromOffset(math.max(1, stroke.Thickness), math.sqrt(dx * dx + H * H) / sc)
    line.Rotation = -math.deg(math.atan2(dx, H))
    line.BackgroundColor3 = stroke.Color
    line.BackgroundTransparency = stroke.Transparency
end

-- When an element sits across the corner of the hex, the original cuts the lower half and this
-- "patch" (a clipped copy of the fill + outline, drawn under it) cuts the upper half, so the edge
-- is bent like the hex corner instead of one straight chord.
-- A small vertical overlap at ymid softens the kink so the join doesn't look snapped.
local function SlantPatch(t, right, ap, sz, sc, xa, ya, xb, yb, overlap)
    local gui = t.gui
    local holder = gui.Parent
    if not holder then return end
    local P = t.patch
    if not P then
        local z = math.max(0, gui.ZIndex - 1)
        local clip = New("Frame", {Name = "SlantPatch", BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = z}, holder)
        clip:SetAttribute("NoRecolor", true)
        local copy = New("Frame", {BorderSizePixel = 0, ZIndex = z}, clip)
        copy:SetAttribute("NoRecolor", true)
        local cr = gui:FindFirstChildOfClass("UICorner")
        if cr then New("UICorner", {CornerRadius = cr.CornerRadius}, copy) end
        P = {clip = clip, copy = copy, grad = New("UIGradient", {}, copy)}
        if t.stroke then
            P.st = New("UIStroke", {ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = t.stroke.Thickness}, copy)
            P.sgrad = New("UIGradient", {}, P.st)
            P.line = SlantLine(clip, gui)
        end
        t.patch = P
    end
    local pap = holder.AbsolutePosition
    local oh = math.max(overlap or 0, 0)
    -- extend clip a few pixels past the mid so the two halves blend
    local clipH = math.max(1, (yb - ya) / sc + oh / sc)
    P.clip.Visible = true
    P.clip.Position = UDim2.fromOffset((ap.X - pap.X) / sc, (ap.Y - pap.Y) / sc)
    P.clip.Size = UDim2.fromOffset(sz.X / sc, clipH)
    P.copy.Position = UDim2.fromOffset(0, 0)
    P.copy.Size = UDim2.fromOffset(sz.X / sc, sz.Y / sc)
    P.copy.BackgroundColor3 = gui.BackgroundColor3
    P.copy.BackgroundTransparency = gui.BackgroundTransparency
    P.grad.Color = t.grad.Color
    if P.st then
        P.st.Color = t.stroke.Color
        P.st.Transparency = t.stroke.Transparency
        P.st.Thickness = t.stroke.Thickness
    end
    local rot, p, ext = CutOf(ap, sz, xa, ya, xb, yb)
    if not P.lastRot or math.abs(rot - P.lastRot) > 0.04 or math.abs(p - P.lastP) > 0.0006 then
        P.lastRot, P.lastP = rot, p
        local seq = SlantSeq(p, math.max(1.8 / math.max(ext, 1), 0.0035), right)
        P.grad.Rotation = rot
        P.grad.Transparency = seq
        if P.sgrad then P.sgrad.Rotation = rot P.sgrad.Transparency = seq end
    end
    if P.line then
        DrawEdge(P.line, t.stroke, ap.X, ap.Y, sc, xa, ya, xb, yb, p < 1 - 0.01 and p > 0.01)
    end
end

-- edgeX(y) -> screen X of the hex line (with gap) at screen Y. sc = UIScale factor.
-- ymid = screen Y of the hex corner (the point of the "<" / ">").
local function ApplySlant(t, right, edgeX, sc, ymid)
    local gui = t.gui
    if not gui.Parent then return end
    local ap, sz = gui.AbsolutePosition, gui.AbsoluteSize
    if sz.X < 8 or sz.Y < 4 then return end
    local y0, y1 = ap.Y, ap.Y + sz.Y
    -- require more room past the tip so tiny rows don't get a harsh split
    local split = ymid ~= nil and y0 + 8 < ymid and ymid < y1 - 8
    -- start the lower slope a few pixels above ymid so the join is rounded, not a sharp corner
    local blend = split and math.min(6, (y1 - y0) * 0.12) or 0
    local ya = split and (ymid - blend) or y0
    local x0, x1 = edgeX(ya), edgeX(y1)
    local rot, p, ext = CutOf(ap, sz, x0, ya, x1, y1)
    if not t.lastRot or math.abs(rot - t.lastRot) > 0.04 or math.abs(p - t.lastP) > 0.0006 then
        t.lastRot, t.lastP = rot, p
        local seq = SlantSeq(p, math.max(1.8 / math.max(ext, 1), 0.0035), right)
        t.grad.Rotation = rot
        t.grad.Transparency = seq
        if t.sgrad then t.sgrad.Rotation = rot t.sgrad.Transparency = seq end
    end
    -- the cut edge gets its own thin line so it still looks outlined
    if t.stroke then
        if not t.line then t.line = SlantLine(gui, gui) end
        DrawEdge(t.line, t.stroke, ap.X, ap.Y, sc, x0, ya, x1, y1, p < 1 - 0.01 and p > 0.01)
    end
    if split then
        -- upper half covers y0..ymid+blend so the two halves overlap and the kink softens
        SlantPatch(t, right, ap, sz, sc, edgeX(y0), y0, edgeX(ymid + blend), ymid + blend, blend)
    elseif t.patch then
        t.patch.clip.Visible = false
    end
end

local Deco = {ThaiFontId = "rbxassetid://12187373592"} -- Kanit

function Deco.Rainbow(phase)
    local k = {}
    for i = 0, 6 do
        k[#k + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV((phase + i / 12) % 1, 0.65, 1))
    end
    return ColorSequence.new(k)
end

-- Thai text switches to Kanit, everything else keeps the window font (Fredoka)
function Deco.ThaiFont(o)
    if not (o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox")) then return end
    local base, thai = nil, false
    local function update()
        local text = o.Text
        if o:IsA("TextBox") and text == "" then text = o.PlaceholderText end
        local has = string.find(text, "\224[\184-\187]") ~= nil
        if has == thai then return end
        if has then
            base = o.FontFace
            local heavy = base.Family:find("Fredoka") or base.Weight == Enum.FontWeight.Bold
            o.FontFace = Font.new(Deco.ThaiFontId, heavy and Enum.FontWeight.SemiBold or Enum.FontWeight.Medium)
        else
            o.FontFace = base
        end
        thai = has
    end
    o:GetPropertyChangedSignal("Text"):Connect(update)
    if o:IsA("TextBox") then o:GetPropertyChangedSignal("PlaceholderText"):Connect(update) end
    update()
end

-- game-space style intro: warp stars, orbit rings, rainbow beams
function Deco.Space(parent)
    local function Circle(d, trans, color)
        local c = New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(d, d),
            BackgroundColor3 = color, BackgroundTransparency = trans, BorderSizePixel = 0,
        }, parent)
        New("UICorner", {CornerRadius = UDim.new(1, 0)}, c)
        return c
    end
    for i = 1, 16 do -- many faint layers = smooth glow without banding
        Accent(Circle(120 + i * 36, 0.975, Theme.Purple), "BackgroundColor3", "Purple")
    end

    local beams = {}
    for _, rot in ipairs({34, -34}) do
        local f = New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(0, 0, 0, 3),
            Rotation = rot, BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
        }, parent)
        beams[#beams + 1] = New("UIGradient", {
            Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1)}),
        }, f)
        Tween(f, {Size = UDim2.new(1.9, 0, 0, 3)}, 0.9, Enum.EasingStyle.Quint)
    end

    local stars = {}
    for i = 1, 80 do
        local f = New("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, BackgroundColor3 = Theme.Text}, parent)
        New("UICorner", {CornerRadius = UDim.new(1, 0)}, f)
        if i % 3 == 0 then Accent(f, "BackgroundColor3", "Pink") end
        stars[i] = {f = f, a = math.random() * math.pi * 2, d = math.random(), v = 0.15 + math.random() * 0.45}
    end

    local rings = {}
    for i, d in ipairs({230, 330, 450}) do
        local c = Circle(d, 1, Theme.Bg)
        local st = New("UIStroke", {Color = Color3.new(1, 1, 1), Thickness = i == 1 and 2 or 1.5}, c)
        local g = New("UIGradient", {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0.85),
                NumberSequenceKeypoint.new(0.55, 1), NumberSequenceKeypoint.new(1, 0.2),
            }),
        }, st)
        local sat = Circle(10 - i * 2, 0, Theme.Pink)
        Accent(sat, "BackgroundColor3", "Pink")
        rings[i] = {g = g, sat = sat, r = d / 2, v = (i % 2 == 0 and -1 or 1) * (1.5 - i * 0.3)}
        local pop = New("UIScale", {Scale = 0}, c)
        Tween(pop, {Scale = 1}, 0.6 + i * 0.2, Enum.EasingStyle.Back)
    end

    local conn
    conn = RunService.Heartbeat:Connect(function(dt)
        if not parent.Parent then conn:Disconnect() return end
        if parent:GetAttribute("Leaving") then return end
        local t = os.clock()
        local sz = parent.AbsoluteSize
        local reach = math.sqrt(sz.X * sz.X + sz.Y * sz.Y) / 2
        for _, s in ipairs(stars) do
            s.d += dt * s.v * (0.3 + s.d * 1.6)
            if s.d > 1 then s.d, s.a = 0.04, math.random() * math.pi * 2 end
            local r = s.d * reach
            s.f.Position = UDim2.new(0.5, math.cos(s.a) * r, 0.5, math.sin(s.a) * r)
            s.f.Size = UDim2.fromOffset(2 + s.d * s.d * 34, 2)
            s.f.Rotation = math.deg(s.a)
            s.f.BackgroundTransparency = math.clamp(1 - s.d * 2.2, 0, 1)
        end
        for i, o in ipairs(rings) do
            o.g.Rotation = (t * o.v * 120) % 360
            o.g.Color = Deco.Rainbow(t * 0.15 + i * 0.2)
            local a = t * o.v + i * 2
            o.sat.Position = UDim2.new(0.5, math.cos(a) * o.r, 0.5, math.sin(a) * o.r)
        end
        for i, g in ipairs(beams) do g.Color = Deco.Rainbow(t * 0.25 + i * 0.5) end
    end)
    table.insert(Connections, conn)
end

function Deco.FadeOut(root, t)
    for _, d in ipairs(root:GetDescendants()) do
        if d:IsA("UIStroke") then
            Tween(d, {Transparency = 1}, t)
        elseif d:IsA("GuiObject") then
            Tween(d, {BackgroundTransparency = 1}, t)
            if d:IsA("TextLabel") then Tween(d, {TextTransparency = 1}, t) end
            if d:IsA("ImageLabel") then Tween(d, {ImageTransparency = 1}, t) end
        end
    end
end

for _, o in ipairs(RootGui:GetDescendants()) do Deco.ThaiFont(o) end
Connect(RootGui.DescendantAdded, Deco.ThaiFont)

local function BuildHex(parent, fs)
    local Hex = {}
    local root = New("Frame", {Name = "Hex", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1}, parent)
    Hex.Root = root

    local fills = {}
    if fs then
        for i = 1, 4 do
            local clip = New("Frame", {Name = "PanelFill", BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true}, root)
            local f = New("Frame", {
                BorderSizePixel = 0, BackgroundTransparency = fs.alpha, BackgroundColor3 = Theme.Sidebar,
                AnchorPoint = Vector2.new(0.5, 0.5),
            }, clip)
            f:SetAttribute("NoRecolor", true)
            Themed(f, function() f.BackgroundColor3 = Theme.Sidebar end)
            fills[i] = {clip = clip, f = f}
        end
    end

    local REACH = HEX_COLUMN + HEX_TIP
    -- dual-column side width; single-column uses a centered hex body spanning both edges
    local SIDE_SIZE = fs and UDim2.new(REACH, -14, 1, 0) or UDim2.new(HEX_COLUMN, -14, 1, -16)
    -- centered hex interior: almost full width, inset so it sits inside the rainbow edges
    local MID_SIZE = fs and UDim2.new(1 - 2 * HEX_TIP, -36, 1, 0) or UDim2.new(0.88, 0, 1, -16)
    local home = {
        Left = fs and UDim2.new(0, 14, 0, 0) or UDim2.new(0, 8, 0, 8),
        Right = fs and UDim2.new(1, -14, 0, 0) or UDim2.new(1, -8, 0, 8),
    }
    local away = {
        Left = fs and UDim2.new(-REACH, 14, 0, 0) or UDim2.new(-HEX_COLUMN, 14, 0, 8),
        Right = fs and UDim2.new(1 + REACH, -14, 0, 0) or UDim2.new(1 + HEX_COLUMN, -14, 0, 8),
    }

    local function Body(side)
        return New("Frame", {
            Name = side .. "Column",
            AnchorPoint = Vector2.new(side == "Left" and 0 or 1, 0),
            Position = home[side],
            Size = SIDE_SIZE,
            BackgroundTransparency = 1,
            ClipsDescendants = true,
        }, root)
    end
    Hex.LeftBody, Hex.RightBody = Body("Left"), Body("Right")
    -- centered body for Columns = 1 (full hex shape in the middle)
    Hex.MidBody = New("Frame", {
        Name = "MidColumn",
        AnchorPoint = Vector2.new(0.5, 0),
        Position = fs and UDim2.new(0.5, 0, 0, 0) or UDim2.new(0.5, 0, 0, 8),
        Size = MID_SIZE,
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Visible = false,
    }, root)
    Hex.SingleColumn = false

    Hex.Center = New("Frame", {
        Name = "Center",
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0),
        Size = UDim2.new(1 - 2 * (HEX_COLUMN + HEX_TIP), 0, 1, 0),
        BackgroundTransparency = 1,
    }, root)

    local lines = {}
    for i = 1, 4 do
        local line = New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BackgroundTransparency = 0.08,
            BorderSizePixel = 0,
            Size = UDim2.fromOffset(0, HEX_LINE),
            ZIndex = 3,
        }, root)
        line:SetAttribute("NoRecolor", true)
        lines[i] = line
    end

    -- soft radial falloff used by bloom layers (transparent at both edges, brighter in the middle)
    local function BloomFalloff(peak)
        peak = peak or 0.55
        return NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.22, peak * 0.55 + 0.45),
            NumberSequenceKeypoint.new(0.5, peak),
            NumberSequenceKeypoint.new(0.78, peak * 0.55 + 0.45),
            NumberSequenceKeypoint.new(1, 1),
        })
    end

    -- multi-layer bloom on each edge: outer haze → mid glow → tight halo
    local BLOOM = {
        {h = 28, peak = 0.88, z = 1}, -- wide soft haze
        {h = 16, peak = 0.72, z = 2}, -- mid bloom
        {h = 8,  peak = 0.55, z = 2}, -- tight halo
    }

    -- solid joints at the left/right apex so the rainbow edge never gaps at the corner
    local joints = {}
    for j = 1, 2 do
        local holder = New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(1, 1),
            BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2,
        }, root)
        local rings = {}
        -- outer soft bloom, mid bloom, bright core
        for _, spec in ipairs({{d = 22, t = 0.88}, {d = 12, t = 0.7}, {d = 5, t = 0.12}}) do
            local ring = New("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(spec.d, spec.d),
                BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = spec.t, BorderSizePixel = 0,
            }, holder)
            ring:SetAttribute("NoRecolor", true)
            New("UICorner", {CornerRadius = UDim.new(1, 0)}, ring)
            rings[#rings + 1] = {f = ring, grad = New("UIGradient", {}, ring), baseT = spec.t}
        end
        joints[j] = {holder = holder, rings = rings}
    end

    do -- flowing rainbow + realistic multi-layer glow on the slanted lines
        local parts = {}
        for i, line in ipairs(lines) do
            local layers = {}
            for _, spec in ipairs(BLOOM) do
                local g = New("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.new(1, 0, 0, spec.h),
                    BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0, BorderSizePixel = 0,
                    ZIndex = spec.z,
                }, line)
                g:SetAttribute("NoRecolor", true)
                -- perpendicular falloff so the glow looks like real light, not a flat bar
                local fall = New("UIGradient", {Rotation = 90, Transparency = BloomFalloff(spec.peak)}, g)
                local color = New("UIGradient", {}, g)
                layers[#layers + 1] = {f = g, fall = fall, color = color, peak = spec.peak}
            end
            parts[i] = {
                line = line,
                coreGrad = New("UIGradient", {}, line),
                layers = layers,
            }
        end
        local acc = 1
        local bordersOn = true
        Connect(RunService.Heartbeat, function(dt)
            if not root.Parent then return end
            if bordersOn ~= Perf.Borders then
                bordersOn = Perf.Borders
                for _, p in ipairs(parts) do
                    for _, ly in ipairs(p.layers) do ly.f.Visible = bordersOn end
                end
                for _, j in ipairs(joints) do j.holder.Visible = bordersOn end
            end
            if not bordersOn then return end
            acc += dt
            if acc < 1 / 30 then return end
            acc = 0
            local t = os.clock()
            local phase = t * 0.16
            -- gentle breathing so the bloom feels alive, not static
            local breath = 0.92 + 0.08 * math.sin(t * 1.4)
            for i, p in ipairs(parts) do
                local seq = Deco.Rainbow((i % 2 == 0 and 0.5 or 0) - phase)
                p.coreGrad.Color = seq
                for _, ly in ipairs(p.layers) do
                    ly.color.Color = seq
                    ly.fall.Transparency = BloomFalloff(math.clamp(ly.peak * breath, 0.4, 0.95))
                end
            end
            for j, jt in ipairs(joints) do
                local seq = Deco.Rainbow((j == 1 and 0 or 0.5) - phase)
                for _, r in ipairs(jt.rings) do
                    r.grad.Color = seq
                    r.f.BackgroundTransparency = math.clamp(r.baseT + (1 - breath) * 0.12, 0, 0.95)
                end
            end
        end)
    end

    if fs then -- floating particles behind the centre
        local dots = {}
        for i = 1, 26 do
            local sz = math.random(2, 5)
            local d = New("Frame", {Size = UDim2.fromOffset(sz, sz), BorderSizePixel = 0, BackgroundColor3 = Theme.Pink, ZIndex = 0}, root)
            Corner(d, 3)
            Accent(d, "BackgroundColor3", i % 2 == 0 and "Pink" or "Purple")
            dots[i] = {f = d, x = 0.3 + math.random() * 0.4, y = math.random(), v = 0.015 + math.random() * 0.035}
        end
        local dotsOn = true
        Connect(RunService.Heartbeat, function()
            if not root.Parent or root.Parent.Visible == false then return end
            if dotsOn ~= Perf.Particles then
                dotsOn = Perf.Particles
                for _, d in ipairs(dots) do d.f.Visible = dotsOn end
            end
            if not dotsOn then return end
            local t = os.clock()
            for _, d in ipairs(dots) do
                local y = (d.y - t * d.v) % 1
                d.f.Position = UDim2.fromScale(d.x + math.sin(t * 0.7 + d.y * 9) * 0.008, y)
                d.f.BackgroundTransparency = 1 - 0.6 * math.sin(math.pi * y)
            end
        end)
    end

    local TK = 22
    local tickVis, tickTarget = 1, 1
    local ticks = {}
    if fs then
        for s = 1, 2 do
            ticks[s] = {}
            for k = 1, TK do
                local f = New("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Theme.Purple, BorderSizePixel = 0,
                    Size = UDim2.fromOffset(0, 4), ZIndex = 3, BackgroundTransparency = 1,
                }, root)
                Accent(f, "BackgroundColor3", "Purple")
                ticks[s][k] = f
            end
        end
    end

    -- UIScale factor above the hex (the window is scaled to fit the screen). Offsets are in
    -- scaled space, so every pixel measure below has to be divided by it.
    local function Sc()
        local s = 1
        local p = root.Parent
        while p and not p:IsA("ScreenGui") do
            local u = p:FindFirstChildOfClass("UIScale")
            if u then s = s * u.Scale end
            p = p.Parent
        end
        return math.max(s, 0.001)
    end
    Hex.GetScale = Sc

    local segsCache = {}
    local function Layout()
        local s = Sc()
        local w, h = root.AbsoluteSize.X / s, root.AbsoluteSize.Y / s
        if w < 10 or h < 10 then return end
        local outer, apex = REACH * w, HEX_COLUMN * w
        local midY = h / 2
        -- raw geometry (apex is the chevron tip)
        local raw = {
            {outer, 0, apex, midY},
            {apex, midY, outer, h},
            {w - outer, 0, w - apex, midY},
            {w - apex, midY, w - outer, h},
        }
        -- extend each segment past the apex so the two halves overlap and never leave a gap
        local OVERLAP = 10
        local segments = {}
        for i, p in ipairs(raw) do
            local dx, dy = p[3] - p[1], p[4] - p[2]
            local len = math.sqrt(dx * dx + dy * dy)
            if len < 1 then len = 1 end
            local ux, uy = dx / len, dy / len
            -- segments 1,3 end at apex → push end past apex
            -- segments 2,4 start at apex → push start past apex (backward)
            local x1, y1, x2, y2 = p[1], p[2], p[3], p[4]
            if i == 1 or i == 3 then
                x2 = x2 + ux * OVERLAP
                y2 = y2 + uy * OVERLAP
            else
                x1 = x1 - ux * OVERLAP
                y1 = y1 - uy * OVERLAP
            end
            segments[i] = {x1, y1, x2, y2}
        end
        segsCache = raw -- ticks still follow the true geometry
        local hh = math.floor(h / 2)
        for i, p in ipairs(segments) do
            local dx, dy = p[3] - p[1], p[4] - p[2]
            local len = math.sqrt(dx * dx + dy * dy)
            lines[i].Size = UDim2.new(len / w, 0, 0, HEX_LINE + 0.5)
            lines[i].Position = UDim2.fromScale((p[1] + p[3]) / 2 / w, (p[2] + p[4]) / 2 / h)
            lines[i].Rotation = math.deg(math.atan2(dy, dx))
            local fl = fills[i]
            if fl then
                local left, top = i <= 2, (i == 1 or i == 3)
                local ox = left and 0 or math.floor(w - outer)
                local cw = left and math.ceil(outer) or (w - ox)
                local oy = top and 0 or hh
                local ch = top and hh or (h - hh)
                local nx, ny = dy / len, -dx / len
                if (left and nx > 0) or (not left and nx < 0) then nx, ny = -nx, -ny end
                local Wd, L = outer + 40, len + outer * 2
                local cx, cy = (p[1] + p[3]) / 2 + nx * Wd / 2, (p[2] + p[4]) / 2 + ny * Wd / 2
                fl.clip.Position = UDim2.fromOffset(ox, oy)
                fl.clip.Size = UDim2.fromOffset(cw, ch)
                fl.f.Position = UDim2.fromOffset(cx - ox, cy - oy)
                fl.f.Size = UDim2.fromOffset(L, Wd)
                fl.f.Rotation = math.deg(math.atan2(dy, dx))
            end
        end
        -- pin the joint caps exactly on the apex points
        if joints[1] then
            joints[1].holder.Position = UDim2.fromScale(apex / w, 0.5)
            joints[2].holder.Position = UDim2.fromScale((w - apex) / w, 0.5)
        end
    end
    root:GetPropertyChangedSignal("AbsoluteSize"):Connect(Layout)
    do
        local p = root.Parent
        while p and not p:IsA("ScreenGui") do
            local u = p:FindFirstChildOfClass("UIScale")
            if u then u:GetPropertyChangedSignal("Scale"):Connect(Layout) end
            p = p.Parent
        end
    end
    Layout()

    if fs then
        local OFF = 0.009
        local ticksOn = true
        Connect(RunService.Heartbeat, function(dt)
            if #segsCache < 4 or not root.Parent or root.Parent.Visible == false then return end
            if ticksOn ~= Perf.Ticks then
                ticksOn = Perf.Ticks
                for _, row in ipairs(ticks) do
                    for _, f in ipairs(row) do f.Visible = ticksOn end
                end
            end
            if not ticksOn then return end
            tickVis += (tickTarget - tickVis) * math.min(1, (dt or 0.016) * 7)
            local s = Sc()
            local w, h = root.AbsoluteSize.X / s, root.AbsoluteSize.Y / s
            if w < 10 then return end
            local now = os.clock() * 0.14
            for s = 1, 2 do
                local a, b = segsCache[s == 1 and 1 or 3], segsCache[s == 1 and 2 or 4]
                local la = math.sqrt((a[3] - a[1]) ^ 2 + (a[4] - a[2]) ^ 2)
                local lb = math.sqrt((b[3] - b[1]) ^ 2 + (b[4] - b[2]) ^ 2)
                local total = la + lb
                local dash = total / TK * 0.5
                for k, f in ipairs(ticks[s]) do
                    local u = ((k - 1) / TK + now) % 1
                    local d = u * total
                    local seg, len, d0 = a, la, d
                    if d > la then seg, len, d0 = b, lb, d - la end
                    local dx, dy = seg[3] - seg[1], seg[4] - seg[2]
                    local t = d0 / len
                    local nx, ny = dy / len, -dx / len
                    if (s == 1 and nx > 0) or (s == 2 and nx < 0) then nx, ny = -nx, -ny end
                    f.Position = UDim2.fromScale((seg[1] + dx * t + nx * OFF * w) / w, (seg[2] + dy * t + ny * OFF * w) / h)
                    f.Size = UDim2.fromOffset(dash, 4)
                    f.Rotation = math.deg(math.atan2(dy, dx))
                    f.BackgroundTransparency = 1 - 0.9 * math.sin(math.pi * u) ^ 0.6 * tickVis
                end
            end
        end)
    end

    local isOpen = {Left = true, Right = true}
    local glyphs = {}
    Hex.Fills, Hex.Lines, Hex.Home, Hex.Away, Hex.IsOpen = fills, lines, home, away, isOpen
    Hex.FillAlpha = fs and fs.alpha or 0
    function Hex.SetTickVis(v, snap)
        tickTarget = v
        if snap then tickVis = v end
    end

    function Hex.SetOpen(side, value)
        if isOpen[side] == value then return end
        isOpen[side] = value
        local body = side == "Left" and Hex.LeftBody or Hex.RightBody
        if value then
            body.Visible = true
            Tween(body, {Position = home[side]}, 0.28, Enum.EasingStyle.Quint)
        else
            Tween(body, {Position = away[side]}, 0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            task.delay(0.25, function()
                if not isOpen[side] then body.Visible = false end
            end)
        end
        if glyphs[side] then Tween(glyphs[side], {Rotation = value and 0 or 180}, 0.2) end
    end

    -- Columns = 1 → centered hex panel; Columns = 2 → left + right side panels
    function Hex.SetSingleColumn(single)
        single = single and true or false
        if Hex.SingleColumn == single then return end
        Hex.SingleColumn = single
        if single then
            -- park the side panels off-screen and reveal the centered hex body
            if isOpen.Left then
                isOpen.Left = false
                Tween(Hex.LeftBody, {Position = away.Left}, 0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
                task.delay(0.25, function() if not isOpen.Left then Hex.LeftBody.Visible = false end end)
            else
                Hex.LeftBody.Visible = false
            end
            if isOpen.Right then
                isOpen.Right = false
                Tween(Hex.RightBody, {Position = away.Right}, 0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
                task.delay(0.25, function() if not isOpen.Right then Hex.RightBody.Visible = false end end)
            else
                Hex.RightBody.Visible = false
            end
            Hex.MidBody.Visible = true
            Hex.MidBody.Size = UDim2.new(MID_SIZE.X.Scale * 0.72, MID_SIZE.X.Offset, MID_SIZE.Y.Scale, MID_SIZE.Y.Offset)
            Tween(Hex.MidBody, {Size = MID_SIZE}, 0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            -- hub sits in the same space — hide it while single-column content fills the hex
            if Hex.OnSingleColumn then Hex.OnSingleColumn(true) end
        else
            Hex.MidBody.Visible = false
            -- restore left (always open in dual mode); right is handled by SetOpen from the tab
            isOpen.Left = true
            Hex.LeftBody.Visible = true
            Hex.LeftBody.Size = SIDE_SIZE
            Tween(Hex.LeftBody, {Position = home.Left}, 0.28, Enum.EasingStyle.Quint)
            if Hex.OnSingleColumn then Hex.OnSingleColumn(false) end
        end
    end

    return Hex
end

local function MakeHub(parent, icon, title, props, big)
    local hero = New("Frame", {BackgroundTransparency = 1}, parent)
    for k, v in pairs(props or {}) do hero[k] = v end
    New("UIListLayout", {
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }, hero)

    local button = New("TextButton", {
        Size = big and UDim2.fromOffset(136, 136) or UDim2.fromOffset(72, 72), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = 1,
    }, hero)
    local scale = New("UIScale", {Scale = 1}, button)
    MakeIcon(button, icon or "gem", big and 124 or 64, Color3.new(1, 1, 1), {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
    }, "*")
    button.MouseButton1Down:Connect(function() Tween(scale, {Scale = 0.9}, 0.1) end)
    button.MouseButton1Up:Connect(function() Tween(scale, {Scale = 1}, 0.18, Enum.EasingStyle.Back) end)
    button.MouseLeave:Connect(function() Tween(scale, {Scale = 1}, 0.12) end)

    local name = Txt({
        Size = UDim2.new(1, 0, 0, big and 42 or 24), Text = title, Font = Fonts.Bold, TextSize = big and 36 or 20,
        TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 2,
    }, hero)
    if big then
        local bar = New("Frame", {Size = UDim2.fromOffset(64, 3), BackgroundColor3 = Theme.Purple, BorderSizePixel = 0, LayoutOrder = 2}, hero)
        Accent(bar, "BackgroundColor3", "Purple")
    end
    return hero, button, name
end

function CrystalUI:CreateWindow(opts)
    opts = table.clone(opts or {})
    opts.Title = opts.Title or opts.Name
    if opts.SubTitle == nil then opts.SubTitle = opts.Author end
    opts.ConfigFolder = opts.ConfigFolder or opts.Folder
    if type(opts.Theme) == "string" and Presets[opts.Theme] then
        CrystalUI:SetThemePreset(opts.Theme)
    end
    CrystalUI:SetFont(type(opts.Font) == "string" and opts.Font or "Fredoka")
    local Win = {Flags = {}}
    ClickState.Enabled = opts.Sound ~= false
    ClickState.Id = opts.ClickSound
    ClickState.Volume = tonumber(opts.ClickVolume) or 0.5
    local Setters, Tabs, MemoryConfigs = {}, {}, {}
    local destroyed = false
    WindowCount += 1

    local AutoSaveHook
    local Loading = 0
    local PendingCfg = {}
    local function SetFlag(flag, v) if flag then Win.Flags[flag] = v if AutoSaveHook then AutoSaveHook() end end end
    local function Register(flag, setter)
        if not flag then return end
        Setters[flag] = setter
        local pv = PendingCfg[flag]
        if pv ~= nil then
            task.defer(function()
                Loading += 1
                pcall(setter, DecodeValue(pv))
                PendingCfg[flag] = nil
                Loading = math.max(0, Loading - 1)
            end)
        end
    end

    local FS = opts.FullScreen ~= false
    local baseRes = opts.BaseResolution or Vector2.new(860, 420)
    local minScale, maxScale = opts.MinScale or 0.6, opts.MaxScale or 1.6
    local function FitScale()
        local v = ScreenSize()
        return math.clamp(math.min(v.X / baseRes.X, v.Y / baseRes.Y), minScale, maxScale)
    end

    local vp = ScreenSize()
    local req = opts.Size or UDim2.fromOffset(860, 400)
    local initW = math.min(req.X.Scale * vp.X + req.X.Offset, vp.X - 24)
    local initH = math.min(req.Y.Scale * vp.Y + req.Y.Offset, vp.Y - 64)
    local minW = math.min(opts.MinWidth or 560, initW)
    local minH = math.min(opts.MinHeight or 300, initH)
    local maxW, maxH = opts.MaxWidth or 1400, opts.MaxHeight or 900

    local function Limits()
        local v = ScreenSize()
        return math.max(minW, math.min(maxW, v.X - 16)), math.max(minH, math.min(maxH, v.Y - 16))
    end

    local function CenterPos(w, h)
        return UDim2.new(0.5, -math.floor(w / 2), 0.5, -math.floor(h / 2) + 18)
    end
    local StripSolid = Theme.Bg:Lerp(Theme.Sidebar, 0.8)

    local Main = New("Frame", {
        Name = "CrystalWindWindow",
        Size = FS and UDim2.fromScale(1, 1) or UDim2.fromOffset(initW - 40, initH - 40),
        Position = FS and UDim2.new() or CenterPos(initW - 40, initH - 40),
        BackgroundColor3 = Theme.Bg,
        BackgroundTransparency = FS and 1 or 0.04,
        BorderSizePixel = 0,
        Active = true,
    }, RootGui)
    if not FS then Corner(Main, 6) end
    local DimLayer, FitRef, TogglerRef
    local DimTarget = opts.DimTransparency or 0.45
    if FS then
        local fit = New("UIScale", {Scale = FitScale()}, Main)
        FitRef = fit
        local function Refit()
            local sc = FitScale()
            fit.Scale = sc
            Main.Size = UDim2.fromScale(1 / sc, 1 / sc)
        end
        Refit()
        Connect(RootGui:GetPropertyChangedSignal("AbsoluteSize"), Refit)
        local cam = workspace.CurrentCamera
        if cam then Connect(cam:GetPropertyChangedSignal("ViewportSize"), Refit) end
        DimLayer = New("Frame", {
            Name = "Dim", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = opts.DimTransparency or 0.45, BorderSizePixel = 0, ZIndex = 0,
        }, Main)
        DimLayer:SetAttribute("NoRecolor", true)
        for _, top in ipairs({true, false}) do
            local shade = New("Frame", {
                Name = "Shade", AnchorPoint = Vector2.new(0, top and 0 or 1), Position = UDim2.fromScale(0, top and 0 or 1),
                Size = UDim2.fromScale(1, top and 0.22 or 0.4), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ZIndex = 0,
            }, Main)
            shade:SetAttribute("NoRecolor", true)
            New("UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new(top and {NumberSequenceKeypoint.new(0, 0.45), NumberSequenceKeypoint.new(1, 1)}
                    or {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.35)}),
            }, shade)
        end
    end
    local BgFx = New("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.3, BorderSizePixel = 0}, Main)
    BgFx:SetAttribute("NoRecolor", true)
    if FS then BgFx.Visible = false end
    Corner(BgFx, 6)
    do
        local g = New("UIGradient", {Rotation = 90}, BgFx)
        Themed(g, function() g.Color = ColorSequence.new(Theme.Sidebar:Lerp(Theme.Purple, 0.06), Theme.Bg) end)
    end
    local mainStroke = Stroke(Main, Theme.Stroke, 1)
    if FS then mainStroke.Enabled = false end
    local FadeCover = New("Frame", {
        Name = "Fade", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Theme.Bg,
        BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex = 60,
    }, Main)
    Corner(FadeCover, 6)
    if FS then FadeCover.Visible = false end
    do
        local function Brackets(parent, len, th, off, z)
            for _, c in ipairs({{0, 0}, {1, 0}, {0, 1}, {1, 1}}) do
                local ax, ay = c[1], c[2]
                local sx, sy = (ax == 0) and 1 or -1, (ay == 0) and 1 or -1
                local pos = UDim2.new(ax, -sx * off, ay, -sy * off)
                for _, size in ipairs({UDim2.fromOffset(len, th), UDim2.fromOffset(th, len)}) do
                    local f = New("Frame", {Size = size, AnchorPoint = Vector2.new(ax, ay), Position = pos, BackgroundColor3 = Theme.Purple, BorderSizePixel = 0, ZIndex = z}, parent)
                    Accent(f, "BackgroundColor3", "Purple")
                end
            end
        end
        if not FS then Brackets(Main, 14, 2, 3, 70) end
    end
    local useLoading = opts.Loading ~= false
    local loadingActive = useLoading
    local LoadWrap, loadConn, loadFinishing = nil, nil, false
    local LoadDecor
    local loadTarget, loadShown, loadManual = 0, 0, false
    local pctLbl, statusLbl, loadFill, loadScale

    local Fx = {Opening = false}
    local lastSizeU, lastPosU, lastRect
    local function MainRect()
        local ap, sz = Main.AbsolutePosition, Main.AbsoluteSize
        return ap.X + sz.X / 2, ap.Y + sz.Y / 2, sz.X, sz.Y
    end

    local function TogglerFrac()
        local t, rs = TogglerRef, RootGui.AbsoluteSize
        if t and t.Parent and rs.X > 0 and rs.Y > 0 then
            local p, s = t.AbsolutePosition, t.AbsoluteSize
            return math.clamp((p.X + s.X / 2) / rs.X, 0, 1), math.clamp((p.Y + s.Y / 2) / rs.Y, 0, 1)
        end
        return 0.5, 0
    end

    local function PlayOpen(sizeU, posU, cx, cy, w, h)
        if destroyed then return end
        if FS then
            Fx.Opening = true
            Main.Visible = true
            if opts.Sound ~= false then PlaySfx(opts.DoneSound or CrystalUI.Sounds.Done, 0.4) end
            task.spawn(function()
                while not Fx.IntroFS and not destroyed do task.wait() end
                if not destroyed then Fx.IntroFS() end
            end)
            return
        end
        Fx.Opening = true
        local w0 = math.max(60, w * 0.12)
        Main.ClipsDescendants = true
        Main.Size = UDim2.fromOffset(w0, 2)
        Main.Position = UDim2.fromOffset(cx - w0 / 2, cy - 1)
        FadeCover.BackgroundTransparency = 0
        FadeCover.Visible = true
        Main.Visible = true
        mainStroke.Color = Theme.Purple
        mainStroke.Thickness = 2
        if opts.Sound ~= false then PlaySfx(opts.DoneSound or CrystalUI.Sounds.Done, 0.4) end
        Tween(Main, {Size = UDim2.fromOffset(w, 2), Position = UDim2.fromOffset(cx - w / 2, cy - 1)}, 0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        task.delay(0.26, function()
            if destroyed then return end
            Tween(Main, {Size = sizeU, Position = posU}, 0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            task.delay(0.12, function()
                if destroyed then return end
                Tween(FadeCover, {BackgroundTransparency = 1}, 0.45)
                Tween(mainStroke, {Thickness = 1, Color = Theme.Stroke}, 0.7)
            end)
        end)
        task.delay(1.1, function()
            if destroyed then return end
            FadeCover.Visible = false
            Main.ClipsDescendants = false
            Fx.Opening = false
        end)
    end

    local function PlayClose(done)
        if FS then
            Fx.Opening = true
            if Fx.OutroFS then Fx.OutroFS(done) else Main.Visible = false Fx.Opening = false Safe(done) end
            return
        end
        local cx, cy, w, h = MainRect()
        lastSizeU, lastPosU, lastRect = Main.Size, Main.Position, {cx, cy, w, h}
        Fx.Opening = true
        Main.ClipsDescendants = true
        FadeCover.BackgroundTransparency = 1
        FadeCover.Visible = true
        Tween(FadeCover, {BackgroundTransparency = 0}, 0.2)
        Tween(mainStroke, {Thickness = 2, Color = Theme.Purple}, 0.3)
        task.delay(0.14, function()
            if destroyed then return end
            Tween(Main, {Size = UDim2.fromOffset(w, 2), Position = UDim2.fromOffset(cx - w / 2, cy - 1)}, 0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            task.delay(0.3, function()
                if destroyed then return end
                local w0 = math.max(60, w * 0.12)
                Tween(Main, {Size = UDim2.fromOffset(w0, 2), Position = UDim2.fromOffset(cx - w0 / 2, cy - 1)}, 0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
                task.delay(0.19, function()
                    if destroyed then return end
                    Main.Visible = false
                    Fx.Opening = false
                    Safe(done)
                end)
            end)
        end)
    end

    local function RevealMain()
        if destroyed then return end
        local sc = ScreenSize()
        lastSizeU = UDim2.fromOffset(initW, initH)
        lastPosU = CenterPos(initW, initH)
        lastRect = {sc.X / 2, sc.Y / 2, initW, initH}
        PlayOpen(lastSizeU, lastPosU, sc.X / 2, sc.Y / 2, initW, initH)
        task.delay(0.15, function() if Fx.PillHide then Fx.PillHide() end end)
    end

    if not useLoading then
        Main.Visible = false
        task.defer(RevealMain)
    else
        Main.Visible = false
        local sc = ScreenSize()
        local LW = math.min(sc.X - 40, 340)
        LoadWrap = New("Frame", {
            Name = "CrystalLoading",
            AnchorPoint = FS and Vector2.new() or Vector2.new(0.5, 0.5),
            Position = FS and UDim2.new() or UDim2.fromScale(0.5, 0.5),
            Size = FS and UDim2.fromScale(1, 1) or UDim2.fromOffset(LW, 232),
            BackgroundColor3 = Theme.Bg, BorderSizePixel = 0, ZIndex = 200, Active = FS,
        }, RootGui)
        local LoadCard = LoadWrap
        if FS then
            local bg = New("UIGradient", {Rotation = 90}, LoadWrap)
            Themed(bg, function() bg.Color = ColorSequence.new(Theme.Bg:Lerp(Theme.Purple, 0.1), Theme.Bg) end)
            -- plain Frame: a CanvasGroup renders at low resolution and looks broken
            LoadDecor = New("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 200, ClipsDescendants = true}, LoadWrap)
            Deco.Space(LoadDecor)
            LoadCard = New("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(LW, 232), BackgroundTransparency = 1, ZIndex = 200,
            }, LoadWrap)
        else
            Corner(LoadWrap, 24)
        end
        loadScale = New("UIScale", {Scale = 0.7}, LoadCard)
        if not FS then Stroke(LoadWrap, Theme.Stroke, 1, 0) end
        Tween(loadScale, {Scale = FS and math.max(1, FitScale()) or 1}, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        if opts.Sound ~= false then PlaySfx(opts.LoadSound or CrystalUI.Sounds.Load, 0.5) end

        local spinGrad
        if not FS then
        for _, top in ipairs({true, false}) do
            local edge = New("Frame", {
                AnchorPoint = Vector2.new(0.5, top and 0 or 1), Position = UDim2.new(0.5, 0, top and 0 or 1, 0),
                Size = UDim2.new(0.55, 0, 0, 2), BackgroundColor3 = Theme.Purple, BorderSizePixel = 0, ZIndex = 202,
            }, LoadCard)
            local eg = New("UIGradient", {
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.1), NumberSequenceKeypoint.new(1, 1),
                }),
            }, edge)
            Accent(edge, "BackgroundColor3", "Purple")
        end

        local ringHolder = New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 22), Size = UDim2.fromOffset(78, 78),
            BackgroundTransparency = 1, ZIndex = 201,
        }, LoadCard)
        local ringBase = New("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 201}, ringHolder)
        Corner(ringBase, 39)
        Stroke(ringBase, Theme.Stroke, 2, 0)
        local ringSpin = New("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 202}, ringHolder)
        Corner(ringSpin, 39)
        local spinStroke = New("UIStroke", {Color = Color3.new(1, 1, 1), Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, ringSpin)
        spinGrad = New("UIGradient", {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.3, 0.15),
                NumberSequenceKeypoint.new(0.31, 1), NumberSequenceKeypoint.new(1, 1),
            }),
        }, spinStroke)
        Themed(spinGrad, function() spinGrad.Color = ColorSequence.new(Theme.Purple, Theme.Pink) end)
        MakeIcon(ringHolder, opts.Icon or "gem", 34, Color3.new(1, 1, 1), {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = 203}, "*")

        Txt({
            Size = UDim2.new(1, -32, 0, 30), Position = UDim2.fromOffset(16, 112),
            Text = string.upper(tostring(opts.LoadingTitle or opts.Title or "Crystal UI")),
            Font = Fonts.Bold, TextSize = 22, TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 201,
        }, LoadCard)

        statusLbl = Txt({
            Size = UDim2.new(1, -32, 0, 18), Position = UDim2.fromOffset(16, 146), Text = "Preparing...", Font = Fonts.Regular,
            TextSize = 12, TextColor3 = Theme.Muted, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 201,
        }, LoadCard)

        local track = New("Frame", {
            Size = UDim2.new(1, -56, 0, 4), Position = UDim2.fromOffset(28, 180), BackgroundColor3 = Theme.InputBg,
            BorderSizePixel = 0, ZIndex = 201,
        }, LoadCard)
        Corner(track, 2)
        loadFill = New("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 202}, track)
        Corner(loadFill, 2)
        AccentGradient(loadFill, 0)
        pctLbl = Txt({
            Size = UDim2.new(1, 0, 0, 14), Position = UDim2.fromOffset(0, 192), Text = "0%", Font = Fonts.Medium, TextSize = 10,
            TextColor3 = Theme.Muted, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 201,
        }, LoadCard)

        else
        local ring
        do
            local R = 132
            local ringHolder = New("Frame", {
                AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 6), Size = UDim2.fromOffset(R, R),
                BackgroundTransparency = 1, ZIndex = 201,
            }, LoadCard)
            local ringBase = New("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Theme.Bg, BackgroundTransparency = 0.25, ZIndex = 201}, ringHolder)
            ringBase.BorderSizePixel = 0
            Corner(ringBase, R / 2)
            Stroke(ringBase, Theme.Stroke, 2, 0)
            local ringSpin = New("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 202}, ringHolder)
            Corner(ringSpin, R / 2)
            local spinStroke = New("UIStroke", {Color = Color3.new(1, 1, 1), Thickness = 3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, ringSpin)
            spinGrad = New("UIGradient", {
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.3, 0.15),
                    NumberSequenceKeypoint.new(0.31, 1), NumberSequenceKeypoint.new(1, 1),
                }),
            }, spinStroke)
            Themed(spinGrad, function() spinGrad.Color = ColorSequence.new(Theme.Purple, Theme.Pink) end)
            MakeIcon(ringHolder, opts.Icon or "gem", 76, Color3.new(1, 1, 1), {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = 203}, "*")
        end
        Txt({
            Size = UDim2.new(1, 0, 0, 40), Position = UDim2.fromOffset(0, 150),
            Text = string.upper(tostring(opts.LoadingTitle or opts.Title or "Crystal UI")),
            Font = Fonts.Bold, TextSize = 32, TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 201,
        }, LoadCard)

        -- HUD in the corners (fixed to the screen, scaled to fit)
        local hud = New("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 201}, LoadDecor)
        local hudScale = New("UIScale", {Scale = FitScale()}, hud)
        local function HudFit()
            local f = FitScale()
            hudScale.Scale = f
            hud.Size = UDim2.fromScale(1 / f, 1 / f)
        end
        HudFit()
        Connect(RootGui:GetPropertyChangedSignal("AbsoluteSize"), HudFit)

        Txt({Size = UDim2.fromOffset(300, 26), Position = UDim2.fromOffset(28, 22), Text = string.upper(tostring(opts.Title or "Crystal UI")),
            Font = Fonts.Bold, TextSize = 20, ZIndex = 202}, hud)
        local ver = Txt({Size = UDim2.fromOffset(60, 26), Position = UDim2.fromOffset(28, 22), Text = "V" .. tostring(CrystalUI.Version),
            Font = Fonts.Bold, TextSize = 14, TextColor3 = Theme.Purple, ZIndex = 202}, hud)
        Accent(ver, "TextColor3", "Purple")
        ver.Position = UDim2.fromOffset(28 + TextService:GetTextSize(string.upper(tostring(opts.Title or "Crystal UI")), 20, Fonts.Bold, Vector2.new(400, 30)).X + 10, 22)
        Txt({Size = UDim2.fromOffset(120, 18), Position = UDim2.fromOffset(28, 52), Text = os.date("%H:%M"),
            Font = Fonts.Medium, TextSize = 13, TextColor3 = Theme.Muted, ZIndex = 202}, hud)
        local rule = New("Frame", {Size = UDim2.fromOffset(240, 2), Position = UDim2.fromOffset(28, 48), BackgroundColor3 = Theme.Purple, BorderSizePixel = 0, ZIndex = 202}, hud)
        Accent(rule, "BackgroundColor3", "Purple")
        New("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)})}, rule)

        -- bottom right: map name
        local tagText = tostring(opts.LoadingTag or opts.Tag or game.Name or "")
        Txt({Size = UDim2.fromOffset(420, 16), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -28, 1, -76),
            Text = string.upper(tostring(opts.SubTitle or "")), Font = Fonts.Bold, TextSize = 12, TextColor3 = Theme.Purple,
            TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 202}, hud):SetAttribute("NoRecolor", false)
        Txt({Size = UDim2.fromOffset(520, 44), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -28, 1, -32),
            Text = tagText, Font = Fonts.Bold, TextSize = 38, TextXAlignment = Enum.TextXAlignment.Right,
            TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 202}, hud)

        -- bottom left: segmented progress
        pctLbl = Txt({Size = UDim2.fromOffset(160, 34), AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 28, 1, -62),
            Text = "0%", Font = Fonts.Bold, TextSize = 30, ZIndex = 202}, hud)
        statusLbl = Txt({Size = UDim2.new(0.45, 0, 0, 16), AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 28, 1, -32),
            Text = "Preparing...", Font = Fonts.Medium, TextSize = 12, TextColor3 = Theme.Muted, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 202}, hud)
        local track = New("Frame", {
            AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 28, 1, -22), Size = UDim2.new(0.45, 0, 0, 6),
            BackgroundColor3 = Theme.InputBg, BackgroundTransparency = 0.2, BorderSizePixel = 0, ZIndex = 202,
        }, hud)
        loadFill = New("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 203}, track)
        AccentGradient(loadFill, 0)
        for i = 1, 19 do
            local cut = New("Frame", {
                AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(i / 20, 0), Size = UDim2.new(0, 3, 1, 0),
                BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ZIndex = 204,
            }, track)
            cut:SetAttribute("NoRecolor", true)
        end

        end

        loadConn = game:GetService("RunService").Heartbeat:Connect(function(dt)
            if loadShown < loadTarget then
                loadShown = math.min(loadTarget, loadShown + math.max((loadTarget - loadShown) * math.min(1, dt * 7), dt * 6))
            end
            loadFill.Size = UDim2.new(loadShown / 100, 0, 1, 0)
            pctLbl.Text = math.floor(loadShown + 0.5) .. "%"
            spinGrad.Rotation = (os.clock() * 280) % 360
        end)
        table.insert(Connections, loadConn)
    end

    function Win:SetLoading(pct, status)
        if not loadingActive or destroyed or loadFinishing then return end
        loadManual = true
        if type(pct) == "number" then loadTarget = math.clamp(pct, 0, 100) end
        if status ~= nil and statusLbl then statusLbl.Text = tostring(status) end
        if loadTarget >= 100 then Win:FinishLoading() end
    end

    function Win:FinishLoading()
        if not loadingActive or loadFinishing or destroyed then return end
        loadFinishing = true
        loadTarget = 100
        task.spawn(function()
            local t0 = os.clock()
            while not destroyed and loadShown < 99.5 and os.clock() - t0 < 1.5 do task.wait() end
            if destroyed then return end
            loadShown = 100
            if opts.Sound ~= false then PlaySfx(opts.DoneSound or CrystalUI.Sounds.Done, 0.7) end
            if statusLbl and statusLbl.Text == "" then statusLbl.Text = "Done" end
            task.wait(0.3)
            if destroyed then return end
            if LoadDecor then
                LoadDecor:SetAttribute("Leaving", true)
                Deco.FadeOut(LoadDecor, 0.38)
            end
            if FS and LoadWrap then Tween(LoadWrap, {BackgroundTransparency = 1}, 0.38) end
            Tween(loadScale, {Scale = 0}, 0.38, Enum.EasingStyle.Back, Enum.EasingDirection.In)
            task.wait(0.4)
            if loadConn then loadConn:Disconnect() loadConn = nil end
            if LoadWrap then LoadWrap:Destroy() LoadWrap = nil end
            loadingActive = false
            if destroyed then return end
            RevealMain()
            Win:Busy(false)
        end)
    end

    if useLoading then
        local steps = opts.LoadingSteps or {
            "Loading Crystal UI library...", "Creating window...", "Loading tabs and menus...", "Loading settings...", "Ready!",
        }
        local total = math.max(0.5, tonumber(opts.LoadingTime) or 2.5)
        task.spawn(function()
            for i, text in ipairs(steps) do
                if loadManual or destroyed then return end
                statusLbl.Text = text
                loadTarget = i / #steps * 100
                task.wait(total / #steps)
            end
            if not loadManual and not destroyed then Win:FinishLoading() end
        end)
    end

    local Hex = BuildHex(Main, FS and {alpha = opts.PanelTransparency or 0})

    -- screen X of the slanted line (with gap) for popups / pickers
    function Fx.EdgeAt(right, y)
        local rp, rs = Hex.Root.AbsolutePosition, Hex.Root.AbsoluteSize
        local yc = math.clamp((y - rp.Y) / math.max(rs.Y, 1), 0, 1)
        local xe = (REACH_X - HEX_TIP * (1 - math.abs(2 * yc - 1))) * rs.X
        local gap = 0.009 * rs.X + 14
        if right then return rp.X + rs.X - xe + gap end
        return rp.X + xe - gap
    end
    function Fx.IsRight(g)
        return g.AbsolutePosition.X + g.AbsoluteSize.X / 2 > Hex.Root.AbsolutePosition.X + Hex.Root.AbsoluteSize.X / 2
    end
    function Fx.MidY() return Hex.Root.AbsolutePosition.Y + Hex.Root.AbsoluteSize.Y / 2 end
    -- width of one row follows the line; cut = slant entry to bevel the end
    function Fx.FitRow(g, right, sc, cut)
        local par = g.Parent
        local pp, ps = par.AbsolutePosition, par.AbsoluteSize
        local px = ps.X
        if FS then
            local y0 = g.AbsolutePosition.Y
            local a, b = Fx.EdgeAt(right, y0), Fx.EdgeAt(right, y0 + g.AbsoluteSize.Y)
            if right then
                px = pp.X + ps.X - (cut and math.min(a, b) or math.max(a, b))
            else
                px = (cut and math.max(a, b) or math.min(a, b)) - pp.X
            end
            px = math.clamp(px, math.min(80 * sc, ps.X), ps.X)
        end
        g.AnchorPoint = Vector2.new(right and 1 or 0, 0)
        g.Position = UDim2.new(right and 1 or 0, 0, g.Position.Y.Scale, g.Position.Y.Offset)
        g.Size = UDim2.new(0, math.floor(px / sc), g.Size.Y.Scale, g.Size.Y.Offset)
        if cut and FS then
            ApplySlant(cut, right, function(y) return Fx.EdgeAt(right, y) end, sc, Fx.MidY())
        end
    end

    local HubHero, HubBtn, HubName = MakeHub(Hex.Center, opts.Icon, string.upper(opts.Title or "Crystal UI"), {
        Position = UDim2.fromOffset(0, 34),
        Size = UDim2.new(1, 0, 1, -160),
    }, FS)
    local HubScale = New("UIScale", {Scale = 1}, HubHero)
    if FS then
        HubHero.AnchorPoint = Vector2.new(0.5, 0.5)
        HubHero.Position = UDim2.new(0.5, 0, 0.5, -46)
    end
    -- hide the center hub while a single-column (full hex) tab is open
    Hex.OnSingleColumn = function(single)
        if not HubHero then return end
        if single then
            Tween(HubScale, {Scale = 0}, 0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            task.delay(0.2, function() if Hex.SingleColumn then HubHero.Visible = false end end)
        else
            HubHero.Visible = true
            HubScale.Scale = 0.85
            Tween(HubScale, {Scale = 1}, 0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        end
    end

    local DragZone = New("Frame", {Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, Active = true}, Hex.Center)
    MakeDraggable(DragZone, Main, function() return not FS end)

    local function Dot(icon, glyph, anchorX, offsetX)
        local d = New("TextButton", {
            Size = UDim2.fromOffset(22, 22), AnchorPoint = Vector2.new(anchorX, 0.5), Position = UDim2.new(anchorX, offsetX, 0.5, 0),
            BackgroundColor3 = Theme.CardHover, BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
        }, DragZone)
        Corner(d, 6)
        MakeIcon(d, icon, 14, Theme.Muted, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5)}, glyph)
        d.MouseEnter:Connect(function() Tween(d, {BackgroundTransparency = 0.3}, 0.12) end)
        d.MouseLeave:Connect(function() Tween(d, {BackgroundTransparency = 1}, 0.12) end)
        return d
    end
    local DestroyBtn = Dot("x", "×", 1, -4)
    local HideBtn = Dot("minus", "–", 1, -29)
    local SearchBtn = Dot("search", "⌕", 0, 4)

    local SearchPop
    local function CloseSearch() if SearchPop then SearchPop:Destroy() SearchPop = nil end end
    SearchBtn.MouseButton1Click:Connect(function()
        if SearchPop then CloseSearch() return end
        local sc = RootGui.AbsoluteSize
        local bp, bs = SearchBtn.AbsolutePosition, SearchBtn.AbsoluteSize
        local pw = math.min(250, sc.X - 16)
        local pop = New("Frame", {
            Size = UDim2.fromOffset(pw, 40), BackgroundColor3 = Theme.Card, BorderSizePixel = 0, Active = true, ZIndex = 200,
            Position = UDim2.fromOffset(math.clamp(bp.X + bs.X - pw, 8, math.max(8, sc.X - pw - 8)), bp.Y + bs.Y + 6),
        }, RootGui)
        SearchPop = pop
        Corner(pop, 9)
        Stroke(pop, Theme.Purple, 1)
        local box = New("TextBox", {
            Size = UDim2.new(1, -16, 0, 26), Position = UDim2.fromOffset(8, 7), BackgroundTransparency = 1, Font = Fonts.Regular,
            TextSize = 12, TextColor3 = Theme.Text, PlaceholderText = "Search UI...", PlaceholderColor3 = Theme.Muted,
            TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, Text = "",
        }, pop)
        local res = New("ScrollingFrame", {
            Size = UDim2.new(1, -12, 0, 0), Position = UDim2.fromOffset(6, 38), BackgroundTransparency = 1, BorderSizePixel = 0,
            ScrollBarThickness = 2, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(),
        }, pop)
        New("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}, res)
        local function Run()
            for _, c in ipairs(res:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
            local q = box.Text:lower():gsub("^%s+", ""):gsub("%s+$", "")
            local n, seen = 0, {}
            if q ~= "" then
                for _, t in ipairs(Tabs) do
                    for _, scroll in ipairs(t.Scrolls) do
                        for _, d in ipairs(scroll:GetDescendants()) do
                            if n >= 25 then break end
                            if (d:IsA("TextLabel") or d:IsA("TextButton")) and #d.Text > 1 then
                                local key = tostring(t.Name) .. "|" .. d.Text
                                if not seen[key] and d.Text:lower():find(q, 1, true) then
                                    seen[key] = true
                                    n += 1
                                    local r = New("TextButton", {
                                        Size = UDim2.new(1, 0, 0, 24), BackgroundColor3 = Theme.InputBg, Text = "  " .. tostring(t.Name) .. "  ›  " .. d.Text,
                                        Font = Fonts.Regular, TextSize = 11, TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left,
                                        TextTruncate = Enum.TextTruncate.AtEnd, AutoButtonColor = false,
                                    }, res)
                                    Corner(r, 6)
                                    r.MouseButton1Click:Connect(function() t.Select() CloseSearch() end)
                                end
                            end
                        end
                    end
                end
            end
            local shown = math.min(n, 6)
            res.Size = UDim2.new(1, -12, 0, shown * 27)
            pop.Size = UDim2.fromOffset(pw, 44 + shown * 27)
        end
        box:GetPropertyChangedSignal("Text"):Connect(Run)
        box:CaptureFocus()
    end)
    Connect(UserInputService.InputBegan, function(input)
        if not SearchPop or not IsPress(input) then return end
        local p = PointerPos(input)
        local function inside(g)
            local a, s = g.AbsolutePosition, g.AbsoluteSize
            return p.X >= a.X and p.X <= a.X + s.X and p.Y >= a.Y and p.Y <= a.Y + s.Y
        end
        if not inside(SearchPop) and not inside(SearchBtn) then CloseSearch() end
    end)

    function Win:SetTitle(t) HubName.Text = string.upper(tostring(t)) end

    local Toggler = New("TextButton", {
        Name = "CrystalToggle", AnchorPoint = Vector2.new(0.5, 0),
        Position = opts.TogglePosition or UDim2.new(0.5, 0, 0, 6),
        Size = UDim2.fromOffset(0, 34), AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 100,
    }, RootGui)
    Toggler:SetAttribute("NoRecolor", true)
    TogglerRef = Toggler
    Corner(Toggler, 17)
    Stroke(Toggler, Color3.new(1, 1, 1), 1, 0.88):SetAttribute("NoRecolor", true)
    New("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 14)}, Toggler)
    New("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8),
        VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder,
    }, Toggler)
    local pillScale = New("UIScale", {Scale = 1}, Toggler)
    local pillIcon = MakeIcon(Toggler, opts.ToggleIcon or opts.Icon or "gem", 20, Color3.new(1, 1, 1), {LayoutOrder = 1, ZIndex = 101}, "*")
    if pillIcon then pillIcon:SetAttribute("NoRecolor", true) end
    local pillName = Txt({
        Size = UDim2.fromOffset(0, 18), AutomaticSize = Enum.AutomaticSize.X, Text = opts.Title or "Crystal UI",
        Font = Fonts.Bold, TextSize = 13, TextColor3 = Color3.new(1, 1, 1), LayoutOrder = 2, ZIndex = 101,
    }, Toggler)
    pillName:SetAttribute("NoRecolor", true)

    local READY_C, WAIT_C = Color3.fromRGB(34, 197, 94), Color3.fromRGB(239, 68, 68)
    local dotWrap = New("Frame", {Size = UDim2.fromOffset(16, 16), BackgroundTransparency = 1, LayoutOrder = 3, ZIndex = 101}, Toggler)
    local glow = New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(12, 12),
        BackgroundColor3 = WAIT_C, BackgroundTransparency = 0.7, BorderSizePixel = 0, ZIndex = 101,
    }, dotWrap)
    Corner(glow, 9)
    local dot = New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(8, 8),
        BackgroundColor3 = WAIT_C, BorderSizePixel = 0, ZIndex = 102,
    }, dotWrap)
    Corner(dot, 4)
    glow:SetAttribute("NoRecolor", true)
    dot:SetAttribute("NoRecolor", true)

    local ready, readyHold = false, 0
    function Win:SetReady(v)
        ready = v and true or false
        local c = ready and READY_C or WAIT_C
        Tween(dot, {BackgroundColor3 = c}, 0.25)
        Tween(glow, {BackgroundColor3 = c}, 0.25)
    end
    function Win:IsReady() return ready end
    function Win:Busy(on)
        readyHold = math.max(0, readyHold + (on and 1 or -1))
        Win:SetReady(readyHold == 0)
    end
    if useLoading then Win:Busy(true) end
    task.delay(0.6, function()
        if not destroyed and readyHold == 0 then Win:SetReady(true) end
    end)
    task.spawn(function()
        while not destroyed and Toggler.Parent do
            if Perf.PillPulse then Tween(glow, {Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 0.92}, 0.9, Enum.EasingStyle.Sine) end
            task.wait(0.9)
            if Perf.PillPulse then Tween(glow, {Size = UDim2.fromOffset(11, 11), BackgroundTransparency = 0.65}, 0.9, Enum.EasingStyle.Sine) end
            task.wait(0.9)
        end
    end)

    local baseSetTitle = Win.SetTitle
    function Win:SetTitle(t)
        if baseSetTitle then baseSetTitle(Win, t) end
        pillName.Text = tostring(t)
    end

    local togglerMoved = MakeDraggable(Toggler, Toggler)
    Toggler.MouseButton1Down:Connect(function() Tween(pillScale, {Scale = 0.94}, 0.08) end)
    Toggler.MouseButton1Up:Connect(function() Tween(pillScale, {Scale = 1}, 0.16, Enum.EasingStyle.Back) end)
    Toggler.MouseLeave:Connect(function() Tween(pillScale, {Scale = 1}, 0.12) end)

    local pillToken = 0
    function Fx.PillHide()
        if opts.KeepPill ~= false or not Toggler.Parent then return end
        pillToken += 1
        local my = pillToken
        Tween(pillScale, {Scale = 0}, 0.22, Enum.EasingStyle.Back, Enum.EasingDirection.In)
        task.delay(0.24, function()
            if my == pillToken and Toggler.Parent then Toggler.Visible = false end
        end)
    end
    function Fx.PillShow()
        if opts.KeepPill ~= false or not Toggler.Parent then return end
        pillToken += 1
        Toggler.Visible = true
        pillScale.Scale = 0
        Tween(pillScale, {Scale = 1}, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    end

    local RunService = game:GetService("RunService")
    local StatsService = game:GetService("Stats")
    local MarketplaceService = game:GetService("MarketplaceService")
    local localPlayer = Players.LocalPlayer

    local suppressClick = false
    local islandConn, Island = nil, nil
    local togglerWas = false
    local InfoStats = {}
    local infoBuilt, infoOpen, infoBusy = false, false, false
    local PanelScale, InfoLayout, InfoRebuild, InfoUpdate
    local fps, ping = 60, 0

    function Win:AddInfoStat(name, fn)
        table.insert(InfoStats, {name = tostring(name), fn = fn})
    end
    Win.AddIslandStat = Win.AddInfoStat

    local function Num(v) return tostring(math.floor((tonumber(v) or 0) + 0.5)) end
    local function FmtTime(sec)
        sec = math.max(0, math.floor(sec))
        return string.format("%02d:%02d:%02d", sec // 3600, (sec % 3600) // 60, sec % 60)
    end

    local function FmtShort(sec)
        sec = math.max(0, math.floor(sec))
        if sec >= 3600 then return string.format("%dh%02d", sec // 3600, (sec % 3600) // 60) end
        return string.format("%d:%02d", sec // 60, sec % 60)
    end

    local function CopyText(text)
        local fn = setclipboard or toclipboard or (Clipboard and Clipboard.set)
        if fn then
            local ok = pcall(fn, tostring(text))
            if ok then
                CrystalUI:Notify({Title = "Copied", Content = tostring(text), Duration = 2, Type = "success"})
                return
            end
        end
        CrystalUI:Notify({Title = "Copy failed", Content = "Clipboard is not supported by this executor", Duration = 2})
    end

    local thumbCache = {}
    local function LoadThumb(userId, img)
        if thumbCache[userId] then img.Image = thumbCache[userId] return end
        task.spawn(function()
            local ok, res = pcall(function()
                return Players:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
            end)
            if ok and res then
                thumbCache[userId] = res
                img.Image = res
            end
        end)
    end

    local function HpColor(r)
        return r > 0.6 and Color3.fromRGB(74, 222, 128) or (r > 0.3 and Color3.fromRGB(250, 204, 21) or Color3.fromRGB(239, 68, 68))
    end

    local function StateText(h)
        if not h then return "No character" end
        if h.Health <= 0 then return "Dead" end
        local st = h:GetState()
        if st == Enum.HumanoidStateType.Freefall then return "Freefall"
        elseif st == Enum.HumanoidStateType.Jumping then return "Jumping"
        elseif st == Enum.HumanoidStateType.Climbing then return "Climbing"
        elseif st == Enum.HumanoidStateType.Swimming then return "Swimming"
        elseif st == Enum.HumanoidStateType.Seated then return "Seated" end
        return h.MoveDirection.Magnitude > 0.1 and "Running" or "Idle"
    end

    local InfoActions = {}
    function Win:AddInfoAction(name, icon, fn)
        table.insert(InfoActions, {name = tostring(name), icon = icon, fb = "•", fn = fn})
    end

    local TeleportService = game:GetService("TeleportService")

    local function Rejoin()
        local ok = pcall(function()
            if #Players:GetPlayers() <= 1 then
                TeleportService:Teleport(game.PlaceId, localPlayer)
            else
                TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer)
            end
        end)
        if not ok then CrystalUI:Notify({Title = "Rejoin failed", Content = "Teleport is not available here", Duration = 2.5}) end
    end

    local function ServerHop()
        CrystalUI:Notify({Title = "Server hop", Content = "Searching for another server...", Duration = 2})
        task.spawn(function()
            local ok, res = pcall(function()
                local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
                return HttpService:JSONDecode(game:HttpGet(url))
            end)
            local pick = {}
            if ok and type(res) == "table" and type(res.data) == "table" then
                for _, s in ipairs(res.data) do
                    if s.id ~= game.JobId and (s.playing or 0) < (s.maxPlayers or 0) then pick[#pick + 1] = s.id end
                end
            end
            if #pick == 0 then
                CrystalUI:Notify({Title = "Server hop", Content = "No other server found", Duration = 2.5})
                return
            end
            local ok2 = pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, pick[math.random(1, #pick)], localPlayer) end)
            if not ok2 then CrystalUI:Notify({Title = "Server hop failed", Content = "Teleport is not available here", Duration = 2.5}) end
        end)
    end

    local function BuildInfo()
        if infoBuilt then return end
        infoBuilt = true
        local Z = 120
        local WHITE = Color3.new(1, 1, 1)
        local function IconTint(ic, key)
            if not ic then return end
            Themed(ic, function()
                local c = Theme[key]
                if ic:IsA("ImageLabel") then ic.ImageColor3 = c else ic.TextColor3 = c end
            end)
        end
        local function BorderStroke(parent, trans)
            local st = Stroke(parent, Theme.Stroke, 1, trans or 0)
            Accent(st, "Color", "Stroke")
            return st
        end

        -- sit on top of the main window so colors / dim match the hub exactly
        Island = New("TextButton", {
            Name = "CrystalInfo", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Theme.Bg, BackgroundTransparency = 1,
            BorderSizePixel = 0, Text = "", AutoButtonColor = false, Visible = false, ZIndex = Z,
        }, Main)
        Island:SetAttribute("NoRecolor", true)
        Themed(Island, function() Island.BackgroundColor3 = Theme.Bg end)

        -- soft top/bottom shade like the main FS window
        if FS then
            for _, top in ipairs({true, false}) do
                local shade = New("Frame", {
                    Name = "InfoShade", AnchorPoint = Vector2.new(0, top and 0 or 1), Position = UDim2.fromScale(0, top and 0 or 1),
                    Size = UDim2.fromScale(1, top and 0.18 or 0.32), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ZIndex = Z,
                }, Island)
                shade:SetAttribute("NoRecolor", true)
                New("UIGradient", {
                    Rotation = 90,
                    Transparency = NumberSequence.new(top
                        and {NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(1, 1)}
                        or {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.3)}),
                }, shade)
            end
        end

        -- fixed design canvas (CW x CH): every card is placed in pixels so nothing overlaps on any screen
        local CW, CH = 960, 440
        local Content = New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = FS and UDim2.fromScale(1, 1) or UDim2.fromOffset(CW, CH),
            BackgroundTransparency = 1, Active = true, ZIndex = Z + 1,
        }, Island)
        local InfoFit = New("UIScale", {Scale = 1}, Content)
        local Inner = New("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(CW, CH), BackgroundTransparency = 1}, Content)
        PanelScale = New("UIScale", {Scale = FS and 1 or 0.92}, Inner)

        local function Card(x, y, w, h, title, icon)
            local c = New("Frame", {
                Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h),
                -- match main UI section cards: more transparent in FS, solid in windowed
                BackgroundColor3 = Theme.Card, BackgroundTransparency = FS and 0.35 or 0.08, BorderSizePixel = 0, ClipsDescendants = true,
            }, Inner)
            Corner(c, FS and 6 or 8)
            BorderStroke(c, FS and 0.25 or 0.1)
            if title then
                -- section-style marker used by main tabs
                local bar = New("Frame", {
                    Position = UDim2.fromOffset(0, FS and 10 or 11),
                    Size = FS and UDim2.fromOffset(4, 16) or UDim2.fromOffset(3, 14),
                    BackgroundColor3 = Theme.Purple, BorderSizePixel = 0, ZIndex = 3,
                }, c)
                bar:SetAttribute("NoRecolor", true)
                Accent(bar, "BackgroundColor3", "Purple")
                Txt({
                    Size = UDim2.new(1, -44, 0, 16), Position = UDim2.fromOffset(FS and 14 or 14, 10),
                    Text = string.upper(tostring(title)), Font = Fonts.Bold, TextSize = FS and 13 or 12,
                    TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3,
                }, c)
                if FS then
                    local ul = New("Frame", {
                        Size = UDim2.new(1, 0, 0, 2), Position = UDim2.new(0, 0, 0, 30),
                        BackgroundColor3 = Theme.Purple, BackgroundTransparency = 0.15, BorderSizePixel = 0, ZIndex = 3,
                    }, c)
                    Accent(ul, "BackgroundColor3", "Purple")
                    New("UIGradient", {
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.55, 0.75), NumberSequenceKeypoint.new(1, 1),
                        }),
                    }, ul)
                end
            end
            if icon then
                MakeIcon(c, icon, 14, Theme.Muted, {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 10), ZIndex = 3}, "•")
            end
            return c
        end

        local function Pill(props, parent, r, accent)
            local p = New("Frame", {BackgroundColor3 = Theme.Card, BackgroundTransparency = 0.08, BorderSizePixel = 0}, parent)
            for k, v in pairs(props) do p[k] = v end
            Corner(p, r or 10)
            if accent then
                local st = Stroke(p, WHITE, 1.5, 0.1)
                st:SetAttribute("NoRecolor", true)
                AccentGradient(st, 0)
            else
                BorderStroke(p, 0.1)
            end
            return p
        end

        local function AutoPill(parent, icon, text, order)
            local p = Pill({Size = UDim2.fromOffset(0, 34), AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = order}, parent)
            New("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 14)}, p)
            New("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 7), VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, p)
            if icon then MakeIcon(p, icon, 14, Theme.Muted, {LayoutOrder = 1}, "•") end
            local l = Txt({Size = UDim2.fromOffset(0, 34), AutomaticSize = Enum.AutomaticSize.X, Text = text, Font = Fonts.Bold, TextSize = 12, LayoutOrder = 2}, p)
            return p, l
        end

        local function Tint(parent, i, icon, fb, label, cb, tall)
            local b = New("TextButton", {BackgroundColor3 = Theme.InputBg, BorderSizePixel = 0, Text = "", AutoButtonColor = false, LayoutOrder = i}, parent)
            Corner(b, 6)
            local st = BorderStroke(b, 0.1)
            local ic = MakeIcon(b, icon or "zap", 16, Theme.Purple, tall and {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 14)} or {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0)}, fb or "•")
            IconTint(ic, "Purple")
            Txt({
                Size = tall and UDim2.new(1, -6, 0, 14) or UDim2.new(1, -36, 1, 0),
                AnchorPoint = tall and Vector2.new(0.5, 1) or Vector2.new(0, 0),
                Position = tall and UDim2.new(0.5, 0, 1, -10) or UDim2.fromOffset(32, 0),
                TextXAlignment = tall and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
                Text = label, Font = Fonts.Bold, TextSize = tall and 10 or 11, TextTruncate = Enum.TextTruncate.AtEnd,
            }, b)
            b.MouseEnter:Connect(function() Tween(b, {BackgroundColor3 = Theme.CardHover}, 0.12) Tween(st, {Color = Theme.Purple}, 0.12) end)
            b.MouseLeave:Connect(function() Tween(b, {BackgroundColor3 = Theme.InputBg}, 0.12) Tween(st, {Color = Theme.Stroke}, 0.15) end)
            b.MouseButton1Down:Connect(function() Tween(b, {BackgroundColor3 = Theme.Card}, 0.08) end)
            b.MouseButton1Up:Connect(function() Tween(b, {BackgroundColor3 = Theme.CardHover}, 0.1) end)
            b.MouseButton1Click:Connect(function() Safe(cb) end)
            return b
        end

        local function StatGrid(parent, labels, pos)
            local holder = New("Frame", {Position = pos, Size = UDim2.new(1, -28, 0, 36), BackgroundTransparency = 1}, parent)
            New("UIGridLayout", {CellSize = UDim2.new(1 / #labels, -4, 0, 36), CellPadding = UDim2.fromOffset(4, 0), SortOrder = Enum.SortOrder.LayoutOrder}, holder)
            local setters = {}
            for i, l in ipairs(labels) do
                local cell = New("Frame", {BackgroundTransparency = 1, LayoutOrder = i}, holder)
                local v = Txt({Size = UDim2.new(1, 0, 0, 20), Text = "-", Font = Fonts.Bold, TextSize = 15, TextTruncate = Enum.TextTruncate.AtEnd}, cell)
                Txt({Size = UDim2.new(1, 0, 0, 12), Position = UDim2.fromOffset(0, 22), Text = l, Font = Fonts.Regular, TextSize = 10, TextColor3 = Theme.Muted}, cell)
                setters[i] = function(t) v.Text = tostring(t) end
            end
            return setters
        end

        local function BtnRow(parent, items, stack)
            local holder = New("Frame", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 12, 1, -12), Size = UDim2.new(1, -24, 0, stack and (#items * 24 + (#items - 1) * 6) or 28), BackgroundTransparency = 1}, parent)
            New("UIGridLayout", {
                CellSize = stack and UDim2.new(1, 0, 0, 24) or UDim2.new(1 / #items, -4, 1, 0),
                CellPadding = stack and UDim2.fromOffset(0, 6) or UDim2.fromOffset(6, 0), SortOrder = Enum.SortOrder.LayoutOrder,
            }, holder)
            for i, it in ipairs(items) do
                local b = New("TextButton", {BackgroundColor3 = Theme.InputBg, BorderSizePixel = 0, Text = "", AutoButtonColor = false, LayoutOrder = i}, holder)
                Corner(b, 6)
                local bst = BorderStroke(b, 0.1)
                local lbl = Txt({Size = UDim2.new(1, -34, 1, 0), Position = UDim2.fromOffset(28, 0), Text = it[1], Font = Fonts.Bold, TextSize = 11, TextScaled = true}, b)
                New("UITextSizeConstraint", {MaxTextSize = 11, MinTextSize = 6}, lbl)
                local ic = MakeIcon(b, it[3], 13, Theme.Purple, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 9, 0.5, 0)}, it[4] or "•")
                IconTint(ic, "Purple")
                b.MouseEnter:Connect(function() Tween(b, {BackgroundColor3 = Theme.CardHover}, 0.12) Tween(bst, {Color = Theme.Purple}, 0.12) end)
                b.MouseLeave:Connect(function() Tween(b, {BackgroundColor3 = Theme.InputBg}, 0.12) Tween(bst, {Color = Theme.Stroke}, 0.15) end)
                b.MouseButton1Click:Connect(function() Safe(it[2]) end)
            end
        end

        local function Line(parent, label, pos, copy)
            local r = New("TextButton", {Position = pos, Size = UDim2.new(1, -28, 0, 18), BackgroundTransparency = 1, Text = "", AutoButtonColor = false}, parent)
            Txt({Size = UDim2.new(0.4, 0, 1, 0), Text = label, Font = Fonts.Regular, TextSize = 11, TextColor3 = Theme.Muted}, r)
            local val = Txt({Size = UDim2.new(0.6, 0, 1, 0), Position = UDim2.fromScale(0.4, 0), Text = "-", Font = Fonts.Bold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd}, r)
            local current = "-"
            if copy then r.MouseButton1Click:Connect(function() if current ~= "-" and current ~= "" then CopyText(current) end end) end
            return function(text) current = tostring(text) val.Text = current end
        end

        -- header + top pills
        local welcome = Txt({Position = UDim2.fromOffset(36, 12), Size = UDim2.fromOffset(340, 32), Text = "Welcome back", Font = Fonts.Bold, TextSize = 24, TextTruncate = Enum.TextTruncate.AtEnd}, Inner)
        local greet = Txt({Position = UDim2.fromOffset(38, 46), Size = UDim2.fromOffset(340, 16), Text = "", Font = Fonts.Regular, TextSize = 12, TextColor3 = Theme.Muted, TextTruncate = Enum.TextTruncate.AtEnd}, Inner)

        local headLine = New("Frame", {Position = UDim2.fromOffset(36, 70), Size = UDim2.fromOffset(CW - 72, 1), BackgroundColor3 = WHITE, BackgroundTransparency = 0.35, BorderSizePixel = 0}, Inner)
        headLine:SetAttribute("NoRecolor", true)
        AccentGradient(headLine, 0)

        local topHub = Pill({AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromOffset(CW / 2, 14), Size = UDim2.fromOffset(0, 40), AutomaticSize = Enum.AutomaticSize.X}, Inner, 10, true)
        New("UIPadding", {PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 20)}, topHub)
        New("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10), VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, topHub)
        local thIcon = MakeIcon(topHub, opts.Icon or "gem", 24, WHITE, {LayoutOrder = 1}, "*")
        if thIcon then thIcon:SetAttribute("NoRecolor", true) end
        Txt({Size = UDim2.fromOffset(0, 40), AutomaticSize = Enum.AutomaticSize.X, Text = tostring(opts.Title or "Crystal UI"), Font = Fonts.Bold, TextSize = 17, LayoutOrder = 2}, topHub)

        local topRight = New("Frame", {AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromOffset(CW - 36, 17), Size = UDim2.fromOffset(0, 34), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1}, Inner)
        New("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), HorizontalAlignment = Enum.HorizontalAlignment.Right, SortOrder = Enum.SortOrder.LayoutOrder}, topRight)
        local _, topMap = AutoPill(topRight, "map", tostring(opts.MapName or "Map"), 1)
        topMap.TextTruncate = Enum.TextTruncate.AtEnd
        local _, timeLbl = AutoPill(topRight, "clock", "--:--", 2)

        -- column 1: performance + profile
        local cPerf = Card(36, 82, 168, 72)
        local TileHolder = New("ScrollingFrame", {
            Size = UDim2.new(1, -12, 1, -8), Position = UDim2.fromOffset(6, 4), BackgroundTransparency = 1, BorderSizePixel = 0,
            ScrollBarThickness = 2, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y,
        }, cPerf)
        New("UIGridLayout", {CellSize = UDim2.new(1 / 3, -6, 0, 40), CellPadding = UDim2.fromOffset(6, 4), SortOrder = Enum.SortOrder.LayoutOrder}, TileHolder)

        local cProfile = Card(36, 162, 168, 246)
        local avatarImg = New("ImageLabel", {Size = UDim2.fromOffset(44, 44), Position = UDim2.fromOffset(14, 14), BackgroundColor3 = Theme.InputBg, BorderSizePixel = 0, Image = ""}, cProfile)
        Corner(avatarImg, 22)
        Accent(Stroke(avatarImg, Theme.Purple, 2, 0.3), "Color", "Purple")
        local meName = Txt({Size = UDim2.new(1, -76, 0, 20), Position = UDim2.fromOffset(66, 16), Text = "Player", Font = Fonts.Bold, TextSize = 15, TextTruncate = Enum.TextTruncate.AtEnd}, cProfile)
        local meUser = Txt({Size = UDim2.new(1, -76, 0, 14), Position = UDim2.fromOffset(66, 37), Text = "", Font = Fonts.Regular, TextSize = 11, TextColor3 = Theme.Muted, TextTruncate = Enum.TextTruncate.AtEnd}, cProfile)
        local pStats = StatGrid(cProfile, {"Account", "Member", "Team"}, UDim2.fromOffset(14, 72))
        New("Frame", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 14, 1, -58), Size = UDim2.new(1, -28, 0, 1), BackgroundColor3 = Theme.Stroke, BorderSizePixel = 0}, cProfile)
        local meJoined = Txt({AnchorPoint = Vector2.new(0, 1), Size = UDim2.new(1, -28, 0, 12), Position = UDim2.new(0, 14, 1, -30), Text = "", Font = Fonts.Regular, TextSize = 10, TextColor3 = Theme.Muted, TextTruncate = Enum.TextTruncate.AtEnd}, cProfile)
        local meUid = Txt({AnchorPoint = Vector2.new(0, 1), Size = UDim2.new(1, -28, 0, 12), Position = UDim2.new(0, 14, 1, -14), Text = "", Font = Fonts.Regular, TextSize = 10, TextColor3 = Theme.Muted, TextTruncate = Enum.TextTruncate.AtEnd}, cProfile)

        -- column 2: quick commands, status, quick actions
        local cCmd = Card(212, 82, 176, 72, "Quick Commands", "zap")
        local CmdHolder = New("ScrollingFrame", {
            Position = UDim2.fromOffset(10, 32), Size = UDim2.new(1, -20, 1, -40), BackgroundTransparency = 1, BorderSizePixel = 0,
            ScrollBarThickness = 2, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y,
        }, cCmd)
        New("UIGridLayout", {CellSize = UDim2.new(0.5, -4, 0, 28), CellPadding = UDim2.fromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder}, CmdHolder)
        local cmdEmpty = Txt({Position = UDim2.fromOffset(14, 34), Size = UDim2.new(1, -28, 0, 14), Text = "Add with Window:AddInfoAction", Font = Fonts.Regular, TextSize = 10, TextColor3 = Theme.Muted, Visible = false}, cCmd)

        local cStatus = Card(212, 162, 176, 108, "Status", "heart")
        local hpNum = Txt({Size = UDim2.new(0.5, -14, 0, 14), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -36, 0, 10), Text = "- / -", Font = Fonts.Mono, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 4}, cStatus)
        local hpBg = New("Frame", {Size = UDim2.new(1, -28, 0, 6), Position = UDim2.fromOffset(14, 36), BackgroundColor3 = Theme.InputBg, BorderSizePixel = 0}, cStatus)
        Corner(hpBg, 3)
        local hpFill = New("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(74, 222, 128), BorderSizePixel = 0}, hpBg)
        hpFill:SetAttribute("NoRecolor", true)
        Corner(hpFill, 3)
        local setState = Line(cStatus, "State", UDim2.fromOffset(14, 54), false)
        local setPos = Line(cStatus, "Position", UDim2.fromOffset(14, 76), true)

        local cAct = Card(212, 278, 176, 130, "Quick actions", "zap")
        local ActionHolder = New("Frame", {Position = UDim2.fromOffset(10, 32), Size = UDim2.new(1, -20, 1, -42), BackgroundTransparency = 1}, cAct)
        New("UIGridLayout", {CellSize = UDim2.new(1 / 3, -6, 1, 0), CellPadding = UDim2.fromOffset(8, 0), SortOrder = Enum.SortOrder.LayoutOrder}, ActionHolder)

        -- center nametag pill
        local heroBtn = New("TextButton", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(CW / 2, 144), Size = UDim2.fromOffset(168, 104),
            BackgroundColor3 = Theme.Card, BackgroundTransparency = 0.1, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 3,
        }, Inner)
        Corner(heroBtn, 10)
        do
            local hs = Stroke(heroBtn, WHITE, 1.5, 0.05)
            hs:SetAttribute("NoRecolor", true)
            AccentGradient(hs, 45)
        end
        local heroIcon = MakeIcon(heroBtn, opts.Icon or "gem", 34, WHITE, {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 12), ZIndex = 4}, "*")
        if heroIcon then heroIcon:SetAttribute("NoRecolor", true) end
        Txt({Size = UDim2.new(1, -16, 0, 20), Position = UDim2.fromOffset(8, 54), Text = string.upper(tostring(opts.Title or "Crystal UI")), Font = Fonts.Bold, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 4}, heroBtn)
        local heroUser = Txt({Size = UDim2.new(1, -16, 0, 16), Position = UDim2.fromOffset(8, 76), Text = "", Font = Fonts.Medium, TextSize = 12, TextColor3 = Theme.Muted, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 4}, heroBtn)
        heroBtn.MouseButton1Click:Connect(function() Win:CloseInfo() end)

        -- column 4: map
        local cMap = Card(572, 162, 164, 246)
        local mapCover = New("ImageLabel", {Size = UDim2.new(1, 0, 0, 56), BackgroundColor3 = Theme.InputBg, BorderSizePixel = 0, Image = "", ImageTransparency = 0.45, ScaleType = Enum.ScaleType.Crop}, cMap)
        New("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)})}, mapCover)
        local mapIcon = New("ImageLabel", {Position = UDim2.fromOffset(12, 34), Size = UDim2.fromOffset(44, 44), BackgroundColor3 = Theme.InputBg, BorderSizePixel = 0, Image = "", ZIndex = 3}, cMap)
        Corner(mapIcon, 8)
        BorderStroke(mapIcon, 0.1)
        local mapName = Txt({Size = UDim2.new(1, -24, 0, 18), Position = UDim2.fromOffset(12, 84), Text = "Loading...", Font = Fonts.Bold, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd}, cMap)
        local mapBy = Txt({Size = UDim2.new(1, -24, 0, 14), Position = UDim2.fromOffset(12, 103), Text = "", Font = Fonts.Regular, TextSize = 11, TextColor3 = Theme.Muted, TextTruncate = Enum.TextTruncate.AtEnd}, cMap)
        local setPlace = Line(cMap, "Place", UDim2.fromOffset(12, 124), true)
        local setType = Line(cMap, "Server", UDim2.fromOffset(12, 142), false)
        BtnRow(cMap, {
            {"Copy link", function() CopyText("https://www.roblox.com/games/" .. game.PlaceId) end, "link", "L"},
            {"Job ID", function() CopyText(game.JobId ~= "" and game.JobId or "Studio / Local") end, "copy", "C"},
        }, true)

        -- column 5: server + players
        local cServer = Card(744, 162, 180, 118, "This server", "server")
        local sStats = StatGrid(cServer, {"Players", "Ping", "Uptime"}, UDim2.fromOffset(14, 32))
        BtnRow(cServer, {{"Rejoin", Rejoin, "refresh-cw", "R"}, {"Server hop", ServerHop, "shuffle", "S"}})

        local cPlayers = Card(744, 288, 180, 120, "Players")
        local plCount = Txt({AnchorPoint = Vector2.new(1, 0), Size = UDim2.fromOffset(60, 16), Position = UDim2.new(1, -14, 0, 10), Text = "", Font = Fonts.Medium, TextSize = 11, TextColor3 = Theme.Muted, TextXAlignment = Enum.TextXAlignment.Right}, cPlayers)
        local PlayerList = New("Frame", {Position = UDim2.fromOffset(14, 36), Size = UDim2.new(1, -28, 0, 32), BackgroundTransparency = 1}, cPlayers)
        New("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center}, PlayerList)
        local plNames = Txt({AnchorPoint = Vector2.new(0, 1), Size = UDim2.new(1, -28, 0, 28), Position = UDim2.new(0, 14, 1, -12), Text = "", Font = Fonts.Regular, TextSize = 11, TextColor3 = Theme.Muted, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Bottom}, cPlayers)

        -- dock
        local dock = Pill({AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromOffset(CW / 2, CH - 6), Size = UDim2.fromOffset(0, 44), AutomaticSize = Enum.AutomaticSize.X}, Inner, 12)
        New("UIPadding", {PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6)}, dock)
        New("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, dock)
        local homeChip = Pill({Size = UDim2.fromOffset(0, 32), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Theme.CardHover, LayoutOrder = 1}, dock, 8)
        New("UIPadding", {PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 16)}, homeChip)
        New("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 7), VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, homeChip)
        MakeIcon(homeChip, "home", 15, Theme.Text, {LayoutOrder = 1}, "⌂")
        Txt({Size = UDim2.fromOffset(0, 32), AutomaticSize = Enum.AutomaticSize.X, Text = "Home", Font = Fonts.Bold, TextSize = 12, LayoutOrder = 2}, homeChip)
        local CloseBtn = New("TextButton", {Size = UDim2.fromOffset(32, 32), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = 2}, dock)
        local closeIcon = MakeIcon(CloseBtn, "x", 16, Theme.Danger, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5)}, "X")
        if closeIcon then closeIcon:SetAttribute("NoRecolor", true) end
        Corner(CloseBtn, 8)
        CloseBtn.MouseEnter:Connect(function() Tween(CloseBtn, {BackgroundTransparency = 0.85}, 0.12) end)
        CloseBtn.MouseLeave:Connect(function() Tween(CloseBtn, {BackgroundTransparency = 1}, 0.12) end)

        local actionBtns, cmdBtns = {}, {}
        local function BuildActions()
            for _, b in ipairs(actionBtns) do b:Destroy() end
            for _, b in ipairs(cmdBtns) do b:Destroy() end
            actionBtns, cmdBtns = {}, {}
            local list = {
                {name = "Reset", icon = "refresh-cw", fb = "R", fn = function()
                    local ch = localPlayer and localPlayer.Character
                    local h = ch and ch:FindFirstChildOfClass("Humanoid")
                    if h then h.Health = 0 end
                end},
                {name = "Job ID", icon = "copy", fb = "C", fn = function() CopyText(game.JobId ~= "" and game.JobId or "Studio / Local") end},
                {name = "Link", icon = "link", fb = "L", fn = function() CopyText("https://www.roblox.com/games/" .. game.PlaceId) end},
            }
            for i, a in ipairs(list) do actionBtns[#actionBtns + 1] = Tint(ActionHolder, i + 2, a.icon, a.fb, a.name, a.fn, true) end
            for i = 1, math.min(#InfoActions, 8) do
                local a = InfoActions[i]
                cmdBtns[#cmdBtns + 1] = Tint(CmdHolder, i, a.icon, a.fb, a.name, a.fn, false)
            end
            cmdEmpty.Visible = #InfoActions == 0
        end

        local tiles = {}
        local function Builtin()
            return {
                {name = "FPS", fn = function() return Num(fps) end},
                {name = "Ping", fn = function() return Num(ping) .. "ms" end},
                {name = "Speed", fn = function(h) return h and Num(h.WalkSpeed) or "-" end},
                {name = "Jump", fn = function(h)
                    if not h then return "-" end
                    return h.UseJumpPower and Num(h.JumpPower) or (math.floor(h.JumpHeight * 10 + 0.5) / 10)
                end},
            }
        end
        local function BuildTiles()
            for _, t in ipairs(tiles) do t.frame:Destroy() end
            tiles = {}
            local list = Builtin()
            for _, d in ipairs(InfoStats) do list[#list + 1] = d end
            for i = 1, math.min(#list, 12) do
                local f = New("Frame", {BackgroundTransparency = 1, LayoutOrder = i}, TileHolder)
                local v = Txt({Size = UDim2.new(1, 0, 0, 20), Position = UDim2.fromOffset(4, 3), Text = "-", Font = Fonts.Bold, TextSize = 16, TextTruncate = Enum.TextTruncate.AtEnd}, f)
                Txt({Size = UDim2.new(1, 0, 0, 12), Position = UDim2.fromOffset(4, 24), Text = list[i].name, Font = Fonts.Regular, TextSize = 10, TextColor3 = Theme.Muted, TextTruncate = Enum.TextTruncate.AtEnd}, f)
                tiles[i] = {frame = f, val = v, d = list[i]}
            end
        end

        local rows = {}
        local MAX_ROWS = 4
        local function MakePlayerRow(plr)
            local me = plr == localPlayer
            local img = New("ImageLabel", {Size = UDim2.fromOffset(30, 30), BackgroundColor3 = Theme.InputBg, BorderSizePixel = 0, Image = ""}, PlayerList)
            Corner(img, 15)
            Accent(Stroke(img, me and Theme.Purple or Theme.Stroke, 1.5, me and 0.1 or 0), "Color", me and "Purple" or "Stroke")
            LoadThumb(plr.UserId, img)
            rows[plr] = {frame = img}
        end

        local function RefreshPlayers()
            local list = Players:GetPlayers()
            table.sort(list, function(a, b)
                if a == b then return false end
                if a == localPlayer then return true end
                if b == localPlayer then return false end
                return a.DisplayName:lower() < b.DisplayName:lower()
            end)
            local shown, names = {}, {}
            for i = 1, math.min(#list, MAX_ROWS) do
                local plr = list[i]
                shown[plr] = true
                if not rows[plr] then MakePlayerRow(plr) end
                rows[plr].frame.LayoutOrder = i
                if plr ~= localPlayer and #names < 3 then names[#names + 1] = plr.DisplayName end
            end
            for plr, r in pairs(rows) do
                if not shown[plr] then r.frame:Destroy() rows[plr] = nil end
            end
            local users = Win.GetNametagUsers and Win:GetNametagUsers() or {}
            local extra = #list > MAX_ROWS and ("+" .. (#list - MAX_ROWS) .. " more  ") or ""
            plNames.Text = extra .. (#users > 0 and (#users .. " using " .. tostring(opts.Title or "this hub")) or (#names > 0 and table.concat(names, ", ") or "Only you here"))
            plCount.Text = #list .. " / " .. Players.MaxPlayers
        end

        InfoLayout = function()
            local sc = ScreenSize()
            if FS then
                -- phones: keep clear of Roblox's own top bar (menu / chat buttons)
                local top = sc.Y < 520 and 56 or 0
                local f = math.clamp(math.min(sc.X * 0.98 / CW, (sc.Y - top - 6) / CH), 0.4, 1.6)
                InfoFit.Scale = f
                Content.Size = UDim2.fromScale(1 / f, 1 / f)
                Inner.Position = UDim2.new(0.5, 0, 0.5, top / (2 * f))
            else
                InfoFit.Scale = math.min(1, (sc.X - 16) / CW, (sc.Y - 16) / CH)
            end
        end
        Connect(RootGui:GetPropertyChangedSignal("AbsoluteSize"), function()
            if infoOpen and InfoLayout then InfoLayout() end
        end)

        local mapFetched = false
        InfoRebuild = function()
            if localPlayer then
                welcome.Text = "Welcome back, " .. localPlayer.DisplayName
                local hr = tonumber(os.date("%H")) or 12
                greet.Text = (hr < 12 and "Good morning" or (hr < 18 and "Good afternoon" or "Good evening")) .. ", have a good one"
                meName.Text = localPlayer.DisplayName
                meUser.Text = "@" .. localPlayer.Name
                heroUser.Text = "@" .. localPlayer.Name
                LoadThumb(localPlayer.UserId, avatarImg)
                local days = localPlayer.AccountAge
                pStats[1](days >= 365 and (math.floor(days / 365) .. "y") or (days .. "d"))
                pStats[2](tostring(localPlayer.MembershipType):match("%.(%w+)$") or "None")
                pStats[3](localPlayer.Team and localPlayer.Team.Name or "-")
                local okj, joined = pcall(function() return os.date("%B %Y", os.time() - days * 86400) end)
                meJoined.Text = "Joined " .. (okj and joined or "-")
                meUid.Text = "ID " .. tostring(localPlayer.UserId)
            end
            setPlace(game.PlaceId)
            local pid = game.PrivateServerId
            if pid ~= nil and pid ~= "" then
                setType(game.PrivateServerOwnerId ~= 0 and "VIP" or "Reserved")
            else
                setType("Public")
            end
            pcall(function()
                local url = "rbxthumb://type=GameIcon&id=" .. game.GameId .. "&w=150&h=150"
                mapIcon.Image = url
                mapCover.Image = url
            end)
            if not mapFetched then
                mapFetched = true
                task.spawn(function()
                    local ok, inf = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end)
                    local nm = (ok and inf and inf.Name) or game.Name
                    mapName.Text = tostring(nm)
                    topMap.Text = tostring(nm)
                    local creator = ok and inf and inf.Creator and inf.Creator.Name
                    mapBy.Text = creator and ("By " .. tostring(creator)) or ""
                end)
            end
            BuildActions()
            BuildTiles()
            RefreshPlayers()
            InfoLayout()
        end

        local tickN = 0
        InfoUpdate = function()
            tickN += 1
            timeLbl.Text = os.date("%H:%M") .. "   " .. os.date("%a %d")
            local n = #Players:GetPlayers()
            local ch = localPlayer and localPlayer.Character
            local h = ch and ch:FindFirstChildOfClass("Humanoid")
            local root = ch and ch:FindFirstChild("HumanoidRootPart")
            local hp, mhp = 0, 0
            if h then hp, mhp = h.Health, h.MaxHealth end
            local ratio = mhp > 0 and math.clamp(hp / mhp, 0, 1) or 0
            Tween(hpFill, {Size = UDim2.new(ratio, 0, 1, 0)}, 0.15)
            hpFill.BackgroundColor3 = HpColor(ratio)
            hpNum.Text = Num(hp) .. " / " .. Num(mhp)
            for _, t in ipairs(tiles) do
                local ok, v = pcall(t.d.fn, h, root)
                t.val.Text = (ok and v ~= nil) and tostring(v) or "-"
            end
            setState(StateText(h))
            if root then
                local p = root.Position
                setPos(string.format("%d, %d, %d", math.floor(p.X + 0.5), math.floor(p.Y + 0.5), math.floor(p.Z + 0.5)))
            else
                setPos("-")
            end
            sStats[1](n .. "/" .. Players.MaxPlayers)
            sStats[2](Num(ping) .. "ms")
            sStats[3](FmtShort(workspace.DistributedGameTime))
            if tickN % 4 == 0 then RefreshPlayers() end
        end

        if not FS then Island.MouseButton1Click:Connect(function() Win:CloseInfo() end) end
        CloseBtn.MouseButton1Click:Connect(function() Win:CloseInfo() end)
        Connect(Players.PlayerAdded, function() if infoOpen then RefreshPlayers() end end)
        Connect(Players.PlayerRemoving, function() if infoOpen then task.defer(RefreshPlayers) end end)
        Connect(UserInputService.InputBegan, function(input)
            if infoOpen and input.KeyCode == Enum.KeyCode.Escape then Win:CloseInfo() end
        end)
    end

    local function StopTick()
        if islandConn then islandConn:Disconnect() islandConn = nil end
    end

    local function StartTick()
        StopTick()
        local acc, n, t = 0, 0, 1
        islandConn = RunService.Heartbeat:Connect(function(dt)
            acc += dt
            n += 1
            t += dt
            if t < (Perf.InfoLive and 0.25 or 1) then return end
            fps = n / math.max(acc, 0.001)
            acc, n, t = 0, 0, 0
            local okp, pv = pcall(function() return StatsService.Network.ServerStatsItem["Data Ping"]:GetValue() end)
            ping = okp and pv or 0
            if InfoUpdate then InfoUpdate() end
        end)
    end

    function Win:OpenInfo()
        if destroyed or infoOpen or infoBusy or loadingActive then return end
        BuildInfo()
        infoOpen, infoBusy = true, true
        if TogglerRef and TogglerRef.Parent then
            togglerWas = TogglerRef.Visible
            TogglerRef.Visible = false
        end
        InfoRebuild()
        Island.BackgroundTransparency = 1
        if FS then
            -- keep the main hex chrome under the info overlay so colors match
            if Hex.LeftBody then Hex.LeftBody.Visible = false end
            if Hex.RightBody then Hex.RightBody.Visible = false end
            if HubHero then HubHero.Visible = false end
            if DragZone then DragZone.Visible = false end
            for _, ch in ipairs(Hex.Center:GetChildren()) do
                if ch:IsA("GuiObject") and ch ~= HubHero and ch ~= DragZone then
                    ch:SetAttribute("InfoWasVisible", ch.Visible)
                    ch.Visible = false
                end
            end
            Island.Position = UDim2.fromScale(0, 0.03)
            Island.Visible = true
            Tween(Island, {Position = UDim2.new(), BackgroundTransparency = 0.08}, 0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        else
            Island.Visible = true
            PanelScale.Scale = 0.9
            Tween(Island, {BackgroundTransparency = 0.2}, 0.22)
            Tween(PanelScale, {Scale = 1}, 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        end
        StartTick()
        task.delay(0.3, function() infoBusy = false end)
    end

    function Win:CloseInfo()
        if not infoOpen or infoBusy then return end
        infoOpen, infoBusy = false, true
        if TogglerRef and TogglerRef.Parent and togglerWas then TogglerRef.Visible = true end
        StopTick()
        if FS then
            Tween(Island, {Position = UDim2.fromScale(0, 0.03), BackgroundTransparency = 1}, 0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            task.delay(0.2, function()
                if Island then Island.Visible = false end
                if Hex.LeftBody then Hex.LeftBody.Visible = Hex.IsOpen.Left ~= false end
                if Hex.RightBody then Hex.RightBody.Visible = Hex.IsOpen.Right ~= false end
                if HubHero then HubHero.Visible = true end
                if DragZone then DragZone.Visible = true end
                for _, ch in ipairs(Hex.Center:GetChildren()) do
                    if ch:IsA("GuiObject") then
                        local was = ch:GetAttribute("InfoWasVisible")
                        if was ~= nil then
                            ch.Visible = was
                            ch:SetAttribute("InfoWasVisible", nil)
                        end
                    end
                end
                infoBusy = false
            end)
            return
        end
        Tween(Island, {BackgroundTransparency = 1}, 0.18)
        Tween(PanelScale, {Scale = 0.92}, 0.18)
        task.delay(0.2, function()
            if Island then Island.Visible = false end
            infoBusy = false
        end)
    end

    function Win:ToggleInfo()
        if infoOpen then Win:CloseInfo() else Win:OpenInfo() end
    end

    if opts.InfoPanel ~= false then
        local holdT = tonumber(opts.HoldTime) or 0.5
        local pressing, pressId = false, 0
        -- Remember when each press really started, so a finger that was dragged in
        -- from somewhere else onto the hub is not mistaken for a press on the hub.
        local began = setmetatable({}, {__mode = "k"})
        Connect(UserInputService.InputBegan, function(input)
            if IsPress(input) then began[input] = os.clock() end
        end)
        local function AttachHold(button, moved)
            button.InputBegan:Connect(function(input)
                if not IsPress(input) then return end
                local enteredAt = os.clock()
                local startPos = PointerPos(input)
                pressing = true
                pressId += 1
                local my = pressId
                task.delay(holdT, function()
                    local t0 = began[input]
                    local startedHere = t0 ~= nil and math.abs(enteredAt - t0) < 0.1
                    local drifted = (PointerPos(input) - startPos).Magnitude > 12
                    if startedHere and not drifted and pressing and my == pressId and not (moved and moved()) and not destroyed and not infoOpen then
                        suppressClick = true
                        Win:OpenInfo()
                    end
                end)
            end)
        end
        AttachHold(Toggler, togglerMoved)
        AttachHold(HubBtn)
        Connect(UserInputService.InputEnded, function(input)
            if not IsPress(input) then return end
            pressing = false
            Tween(pillScale, {Scale = 1}, 0.16, Enum.EasingStyle.Back)
            task.delay(0.1, function() suppressClick = false end)
        end)
        if opts.InfoKey then
            Connect(UserInputService.InputBegan, function(input, gpe)
                if gpe or Listening > 0 or destroyed then return end
                if input.KeyCode == opts.InfoKey then Win:ToggleInfo() end
            end)
        end
    end

    local hidden, busy, hintShown = false, false, false

    function Win:Recenter()
        if FS then return end
        local sc = ScreenSize()
        local ap, sz = Main.AbsolutePosition, Main.AbsoluteSize
        if ap.X > sc.X - 40 or ap.X + sz.X < 40 or ap.Y > sc.Y - 30 or ap.Y + sz.Y < 40 then
            Main.Position = CenterPos(sz.X, sz.Y)
        end
    end

    function Win:Hide()
        if hidden or busy or destroyed or loadingActive or Fx.Opening then return end
        if infoOpen and not infoBusy then Win:CloseInfo() end
        hidden, busy = true, true
        CloseSearch()
        PlayClose(function()
            busy = false
            if Fx.PillShow then Fx.PillShow() end
        end)
        if not hintShown then
            hintShown = true
            local key = opts.ToggleKey ~= false and ((opts.ToggleKey or Enum.KeyCode.RightShift).Name .. " or ") or ""
            CrystalUI:Notify({Title = "UI hidden", Content = "Press " .. key .. "tap the Hub bar at the top to reopen", Duration = 3})
        end
    end

    function Win:Show()
        if not hidden or busy or destroyed or Fx.Opening then return end
        hidden, busy = false, true
        local sc = ScreenSize()
        local cx, cy, w, h = unpack(lastRect or {sc.X / 2, sc.Y / 2, initW, initH})
        if cx < 40 or cx > sc.X - 40 or cy < 30 or cy > sc.Y - 30 then
            cx, cy = sc.X / 2, sc.Y / 2
            lastPosU = CenterPos(w, h)
        end
        if Fx.PillHide then Fx.PillHide() end
        task.delay(0.2, function()
            if destroyed then return end
            PlayOpen(lastSizeU or UDim2.fromOffset(initW, initH), lastPosU or CenterPos(initW, initH), cx, cy, w, h)
            task.delay(1.15, function() busy = false end)
        end)
    end

    function Win:Toggle() if hidden then Win:Show() else Win:Hide() end end

    function Win:Destroy()
        if destroyed then return end
        destroyed = true
        CloseSearch()
        WindowCount -= 1
        Safe(opts.OnDestroy)
        if Main then Main:Destroy() end
        if islandConn then islandConn:Disconnect() islandConn = nil end
        if Island then Island:Destroy() end
        if loadConn then loadConn:Disconnect() loadConn = nil end
        if LoadWrap then LoadWrap:Destroy() LoadWrap = nil end
        if Toggler then Toggler:Destroy() end
        if WindowCount <= 0 then Cleanup() end
    end

    function Win:Notify(o) CrystalUI:Notify(o) end

    Toggler.MouseButton1Click:Connect(function()
        if togglerMoved() or suppressClick then return end
        Win:Toggle()
    end)
    HideBtn.MouseButton1Click:Connect(function() Win:Hide() end)
    DestroyBtn.MouseButton1Click:Connect(function()
        if opts.ConfirmClose == false then
            Win:Destroy()
        else
            CrystalUI:Dialog({
                Title = "Destroy UI?", Content = "The UI will be removed completely. Re-run the script to open it again.",
                ConfirmText = "Destroy", CancelText = "Cancel", Danger = true,
                OnConfirm = function() Win:Destroy() end,
            })
        end
    end)

    local toggleKey = opts.ToggleKey
    if toggleKey == nil then toggleKey = Enum.KeyCode.RightShift end
    if toggleKey then
        Connect(UserInputService.InputBegan, function(input, gpe)
            if gpe or Listening > 0 or destroyed then return end
            if input.KeyCode == toggleKey then Win:Toggle() end
        end)
    end

    local resizing, resizeStart, startSize = false, nil, nil
    local releaseResizeSink
    local CORNER_R, GAP, THICK = 9, 5, 2.5
    local ArcR = CORNER_R + GAP
    local ResizeGrip = New("TextButton", {
        Size = UDim2.fromOffset(ArcR + THICK + 8, ArcR + THICK + 8),
        Position = UDim2.new(1, -CORNER_R, 1, -CORNER_R), BackgroundTransparency = 1,
        Text = "", AutoButtonColor = false, ZIndex = 20,
    }, Main)
    if FS then ResizeGrip.Visible = false end
    function Win:SetDim(t) DimTarget = math.clamp(t, 0, 1) if DimLayer and Main.Visible then Tween(DimLayer, {BackgroundTransparency = DimTarget}, 0.2) end end
    local arcClip = New("Frame", {
        Size = UDim2.fromOffset(ArcR + THICK + 2, ArcR + THICK + 2), BackgroundTransparency = 1,
        ClipsDescendants = true, ZIndex = 21,
    }, ResizeGrip)
    local arcCircle = New("Frame", {
        Size = UDim2.fromOffset(ArcR * 2, ArcR * 2), Position = UDim2.fromOffset(-ArcR, -ArcR),
        BackgroundTransparency = 1, ZIndex = 21,
    }, arcClip)
    Corner(arcCircle, ArcR)
    local arcStroke = Stroke(arcCircle, Theme.Muted, THICK, 0.15)
    ResizeGrip.MouseEnter:Connect(function() Tween(arcStroke, {Color = Theme.Purple, Transparency = 0}, 0.15) end)
    ResizeGrip.MouseLeave:Connect(function() if not resizing then Tween(arcStroke, {Color = Theme.Muted, Transparency = 0.15}, 0.15) end end)
    ResizeGrip.InputBegan:Connect(function(input)
        if IsPress(input) then
            resizing, resizeStart, startSize = true, input.Position, Main.AbsoluteSize
            if releaseResizeSink then releaseResizeSink() end
            releaseResizeSink = SinkBegin()
            Tween(arcStroke, {Color = Theme.Pink, Transparency = 0}, 0.12)
        end
    end)
    Connect(UserInputService.InputChanged, function(input)
        if resizing and IsMove(input) then
            local delta = input.Position - resizeStart
            local mw, mh = Limits()
            Main.Size = UDim2.fromOffset(math.clamp(startSize.X + delta.X, minW, mw), math.clamp(startSize.Y + delta.Y, minH, mh))
        end
    end)
    Connect(UserInputService.InputEnded, function(input)
        if IsPress(input) and resizing then
            resizing = false
            if releaseResizeSink then releaseResizeSink() releaseResizeSink = nil end
            Tween(arcStroke, {Color = Theme.Muted, Transparency = 0.15}, 0.2)
        end
    end)

    function Win:SetSize(w, h)
        if FS then return end
        local mw, mh = Limits()
        local nw, nh = math.clamp(w, minW, mw), math.clamp(h, minH, mh)
        Tween(Main, {Size = UDim2.fromOffset(nw, nh), Position = CenterPos(nw, nh)}, 0.26)
    end

    local BottomHome = UDim2.new(0, 0, 1, -6)
    local Bottom = New("Frame", {
        AnchorPoint = Vector2.new(0, 1), Position = BottomHome, Size = UDim2.new(1, 0, 0, 108), BackgroundTransparency = 1,
    }, Hex.Center)
    New("UIListLayout", {
        Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Bottom,
    }, Bottom)

    local function lumOf(c) return 0.299 * c.R + 0.587 * c.G + 0.114 * c.B end
    local function Chip(parent, text, order)
        local f = New("Frame", {
            Size = UDim2.fromOffset(0, 18), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0, LayoutOrder = order,
        }, parent)
        f:SetAttribute("NoRecolor", true)
        Corner(f, 999)
        local g = New("UIGradient", {Rotation = 0}, f)
        Themed(g, function() g.Color = ColorSequence.new(Theme.Purple, Theme.Pink) end)
        New("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)}, f)
        local t = Txt({
            Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = string.upper(tostring(text)),
            Font = Fonts.Bold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Center,
        }, f)
        Themed(t, function() t.TextColor3 = lumOf(Theme.Purple:Lerp(Theme.Pink, 0.5)) > 0.55 and Theme.Bg or Color3.new(1, 1, 1) end)
        return f, t
    end

    local InfoRow = New("Frame", {Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, LayoutOrder = 1}, Bottom)
    local InfoLeft = New("Frame", {Size = UDim2.new(0.58, 0, 1, 0), BackgroundTransparency = 1, ClipsDescendants = true}, InfoRow)
    New("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }, InfoLeft)
    local AuthorLbl = Txt({
        Size = UDim2.fromOffset(0, 22), AutomaticSize = Enum.AutomaticSize.X, Text = tostring(opts.SubTitle or ""),
        Font = Fonts.Medium, TextSize = 12, TextColor3 = Theme.Muted, LayoutOrder = 1, TextTruncate = Enum.TextTruncate.None,
    }, InfoLeft)
    function Win:SetSubTitle(t) AuthorLbl.Text = tostring(t) end
    local TagChip, TagLbl
    if opts.Tag and tostring(opts.Tag) ~= "" then
        TagChip, TagLbl = Chip(InfoLeft, opts.Tag, 2)
    end
    function Win:SetTag(t)
        if TagLbl then TagLbl.Text = string.upper(tostring(t)) end
    end

    -- map name pill (auto-filled from the place name, separate from Tag)
    local MapPill = New("Frame", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(0, 28),
        AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Theme.InputBg, BorderSizePixel = 0, ClipsDescendants = true,
    }, InfoRow)
    Corner(MapPill, 999)
    Accent(Stroke(MapPill, Theme.Purple, 1, 0.55), "Color", "Purple")
    New("UIPadding", {PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 12)}, MapPill)
    New("UISizeConstraint", {MaxSize = Vector2.new(230, 28)}, MapPill)
    New("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }, MapPill)
    MakeIcon(MapPill, "map", 13, Theme.Purple, {LayoutOrder = 1}, "◈")
    local MapLbl = Txt({
        Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X, Text = tostring(opts.MapName or game.Name or "Map"),
        Font = Fonts.Bold, TextSize = 11, LayoutOrder = 2, TextTruncate = Enum.TextTruncate.None,
        TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, LineHeight = 1.2,
    }, MapPill)
    function Win:SetMapName(t) MapLbl.Text = tostring(t) end
    if opts.MapName == nil then
        task.spawn(function()
            local okM, inf = pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId) end)
            if okM and inf and inf.Name and MapLbl.Parent then MapLbl.Text = tostring(inf.Name) end
        end)
    end

    local Dock = New("Frame", {
        Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = StripSolid, BackgroundTransparency = 0.05, BorderSizePixel = 0, LayoutOrder = 2,
    }, Bottom)
    Corner(Dock, FS and 10 or 8)
    Accent(Stroke(Dock, Theme.Purple, 1.2, 0.3), "Color", "Purple")
    local TabList = New("ScrollingFrame", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
        ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.X,
        AutomaticCanvasSize = Enum.AutomaticSize.X, CanvasSize = UDim2.new(),
    }, Dock)
    local TabLayout = New("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center,
    }, TabList)
    New("UIPadding", {PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6)}, TabList)
    local function FixTabAlign()
        -- centred content that is wider than the bar spills out on the left and can never be scrolled to
        local over = TabLayout.AbsoluteContentSize.X + 14 > TabList.AbsoluteSize.X
        local want = over and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Center
        if TabLayout.HorizontalAlignment ~= want then TabLayout.HorizontalAlignment = want end
    end
    TabLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(FixTabAlign)
    TabList:GetPropertyChangedSignal("AbsoluteSize"):Connect(FixTabAlign)
    FixTabAlign()

    local FootRow = New("Frame", {Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, LayoutOrder = 3}, Bottom)
    local lp = Players.LocalPlayer
    local avatar = New("ImageLabel", {
        Size = UDim2.fromOffset(30, 30), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5),
        BackgroundColor3 = Theme.Card, Image = "", BorderSizePixel = 0,
    }, FootRow)
    Corner(avatar, 15)
    Accent(Stroke(avatar, Theme.Purple, 2, 0.1), "Color", "Purple")
    local ProfBox = New("Frame", {
        Size = UDim2.new(0.42, 0, 1, 0), Position = UDim2.fromOffset(38, 0), BackgroundTransparency = 1, ClipsDescendants = true,
    }, FootRow)
    Txt({
        Size = UDim2.new(1, 0, 0, 14), Position = UDim2.fromOffset(0, 2), Text = lp and lp.DisplayName or "Player",
        Font = Fonts.Bold, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd,
    }, ProfBox)
    Txt({
        Size = UDim2.new(1, 0, 0, 12), Position = UDim2.fromOffset(0, 16), Text = lp and ("@" .. lp.Name) or "",
        Font = Fonts.Regular, TextSize = 10, TextColor3 = Theme.Muted, TextTruncate = Enum.TextTruncate.AtEnd,
    }, ProfBox)
    if opts.UserTag and tostring(opts.UserTag) ~= "" then
        local holder = New("Frame", {
            AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(0, 18),
            AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1,
        }, FootRow)
        New("UIListLayout", {HorizontalAlignment = Enum.HorizontalAlignment.Right}, holder)
        Chip(holder, opts.UserTag, 1)
    end
    if toggleKey then
        local function KeyText() return (toggleKey.Name:gsub("(%l)(%u)", "%1 %2")) end
        local function KW(t) return TextService:GetTextSize(t, 11, Fonts.Medium, Vector2.new(300, 30)).X + 18 end
        local Badge = New("TextButton", {
            Size = UDim2.fromOffset(KW(KeyText()), 20), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Theme.InputBg, Text = KeyText(), Font = Fonts.Medium, TextSize = 11,
            TextColor3 = Theme.Muted, AutoButtonColor = false,
        }, FootRow)
        Corner(Badge, 5)
        Stroke(Badge, Theme.Stroke, 1)
        local picking = false
        local function Stop()
            if picking then picking = false Listening = math.max(0, Listening - 1) end
            Badge.Text = KeyText()
            Badge.Size = UDim2.fromOffset(KW(Badge.Text), 20)
            Tween(Badge, {BackgroundColor3 = Theme.InputBg, TextColor3 = Theme.Muted}, 0.16)
        end
        Badge.MouseButton1Click:Connect(function()
            if picking then return end
            picking = true
            Listening += 1
            Badge.Text = "Press key..."
            Badge.Size = UDim2.fromOffset(KW("Press key..."), 20)
            Tween(Badge, {BackgroundColor3 = Theme.Purple, TextColor3 = Theme.Bg}, 0.15)
        end)
        Connect(UserInputService.InputBegan, function(input)
            if not picking then return end
            if input.UserInputType == Enum.UserInputType.Keyboard then
                if input.KeyCode ~= Enum.KeyCode.Escape and input.KeyCode ~= Enum.KeyCode.Unknown then
                    toggleKey = input.KeyCode
                    SetFlag("ToggleKey", toggleKey.Name)
                end
                task.defer(Stop)
            elseif IsPress(input) then
                local p, a, s = PointerPos(input), Badge.AbsolutePosition, Badge.AbsoluteSize
                if not (p.X >= a.X and p.X <= a.X + s.X and p.Y >= a.Y and p.Y <= a.Y + s.Y) then Stop() end
            end
        end)
        SetFlag("ToggleKey", toggleKey.Name)
        Register("ToggleKey", function(v)
            local k = Enum.KeyCode[tostring(v)]
            if k then toggleKey = k Stop() end
        end)
    end
    if lp then
        task.spawn(function()
            local ok, img = pcall(function()
                return Players:GetUserThumbnailAsync(lp.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
            end)
            if ok and avatar.Parent then avatar.Image = img end
        end)
    end

    do -- piece-by-piece open / close: every part flies out of (and back into) the toggle pill
        local EO, EI = Enum.EasingDirection.Out, Enum.EasingDirection.In
        local Q, BK = Enum.EasingStyle.Quint, Enum.EasingStyle.Back
        local MIN = 0.001
        local function after(t, fn) task.delay(t, function() if not destroyed then fn() end end) end

        local LeftScale = New("UIScale", {Scale = 1}, Hex.LeftBody)
        local RightScale = New("UIScale", {Scale = 1}, Hex.RightBody)
        local DragScale = New("UIScale", {Scale = 1}, DragZone)
        local BottomScale = New("UIScale", {Scale = 1}, Bottom)
        Hex.BodyScale = {Left = LeftScale, Right = RightScale}

        local Pieces = {
            Left = {obj = Hex.LeftBody, us = LeftScale, parent = Hex.Root, home = function() return Hex.Home.Left end},
            Right = {obj = Hex.RightBody, us = RightScale, parent = Hex.Root, home = function() return Hex.Home.Right end,
                skip = function() return not Hex.IsOpen.Right end},
            Drag = {obj = DragZone, us = DragScale, parent = Hex.Center, home = function() return UDim2.new() end},
            Bottom = {obj = Bottom, us = BottomScale, parent = Hex.Center, home = function() return BottomHome end},
            Hub = {obj = HubHero, us = HubScale, parent = Hex.Center, home = function() return UDim2.new(0.5, 0, 0.5, -46) end},
        }

        -- centre of the toggle pill in screen pixels
        local function ToggleCenter()
            local t = TogglerRef
            if t and t.Parent then
                local p, s = t.AbsolutePosition, t.AbsoluteSize
                return Vector2.new(p.X + s.X / 2, p.Y + 17)
            end
            return Vector2.new(RootGui.AbsoluteSize.X / 2, 23)
        end
        -- where that point is inside a piece's parent (unscaled pixels from its top-left)
        local function Spots()
            local tc, sc = ToggleCenter(), Hex.GetScale()
            local out = {}
            for k, p in pairs(Pieces) do
                local ap = p.parent.AbsolutePosition
                out[k] = UDim2.fromOffset((tc.X - ap.X) / sc, (tc.Y - ap.Y) / sc)
            end
            return out
        end

        local function Reset()
            for _, fl in ipairs(Hex.Fills) do fl.f.BackgroundTransparency = Hex.FillAlpha end
            for _, ln in ipairs(Hex.Lines) do ln.BackgroundTransparency = 0.1 end
            Hex.SetTickVis(1, true)
            for _, p in pairs(Pieces) do
                p.us.Scale = 1
                p.obj.Position = p.home()
            end
            Hex.RightBody.Position = Hex.IsOpen.Right and Hex.Home.Right or Hex.Away.Right
        end

        local function FlyOut(p, spot, delay, dur, style)
            if p.skip and p.skip() then return end
            p.obj.Position = spot
            p.us.Scale = MIN
            after(delay, function()
                Tween(p.obj, {Position = p.home()}, dur, Q, EO)
                Tween(p.us, {Scale = 1}, dur, style or Q, EO)
            end)
        end
        local function FlyIn(p, spot, delay, dur)
            if p.skip and p.skip() then return end
            after(delay, function()
                Tween(p.obj, {Position = spot}, dur, Q, EI)
                Tween(p.us, {Scale = MIN}, dur, Q, EI)
            end)
        end

        function Fx.IntroFS()
            Fx.Opening = true
            DimLayer.BackgroundTransparency = 1
            for _, fl in ipairs(Hex.Fills) do fl.f.BackgroundTransparency = 1 end
            for _, ln in ipairs(Hex.Lines) do ln.BackgroundTransparency = 1 end
            Hex.SetTickVis(0, true)
            for _, p in pairs(Pieces) do p.us.Scale = MIN end -- collapsed: invisible until positioned
            Main.Visible = true
            task.wait() -- one frame so the layout (and the toggle position) can be measured
            if destroyed then return end
            local spot = Spots()

            Tween(DimLayer, {BackgroundTransparency = DimTarget}, 0.4)
            for i, fl in ipairs(Hex.Fills) do
                after((i - 1) * 0.05, function() Tween(fl.f, {BackgroundTransparency = Hex.FillAlpha}, 0.35) end)
            end
            for i, ln in ipairs(Hex.Lines) do
                after(0.08 + (i - 1) * 0.05, function() Tween(ln, {BackgroundTransparency = 0.45}, 0.3) end)
            end
            after(0.35, function() Hex.SetTickVis(1) end)

            FlyOut(Pieces.Hub, spot.Hub, 0.05, 0.6, BK)
            FlyOut(Pieces.Left, spot.Left, 0.10, 0.6)
            FlyOut(Pieces.Right, spot.Right, 0.18, 0.6)
            FlyOut(Pieces.Drag, spot.Drag, 0.26, 0.5)
            FlyOut(Pieces.Bottom, spot.Bottom, 0.32, 0.55)
            after(1.2, function() Reset() Fx.Opening = false end)
        end

        function Fx.OutroFS(done)
            Fx.Opening = true
            local spot = Spots()
            FlyIn(Pieces.Bottom, spot.Bottom, 0.00, 0.42)
            FlyIn(Pieces.Drag, spot.Drag, 0.06, 0.40)
            FlyIn(Pieces.Right, spot.Right, 0.12, 0.44)
            FlyIn(Pieces.Left, spot.Left, 0.18, 0.44)
            FlyIn(Pieces.Hub, spot.Hub, 0.24, 0.40)
            after(0.58, function()
                Hex.SetTickVis(0)
                for i, fl in ipairs(Hex.Fills) do
                    after((i - 1) * 0.04, function() Tween(fl.f, {BackgroundTransparency = 1}, 0.25) end)
                end
                for i, ln in ipairs(Hex.Lines) do
                    after((i - 1) * 0.04, function() Tween(ln, {BackgroundTransparency = 1}, 0.22) end)
                end
                Tween(DimLayer, {BackgroundTransparency = 1}, 0.35)
            end)
            after(1.0, function()
                Main.Visible = false
                Reset()
                Fx.Opening = false
                Safe(done)
            end)
        end
    end

    local sideOrder = 0
    function Win:CreateCategory(text)
        sideOrder += 1
        return New("Frame", {Size = UDim2.fromOffset(1, 20), BackgroundColor3 = Theme.Stroke, BorderSizePixel = 0, LayoutOrder = sideOrder, Visible = sideOrder > 1}, TabList)
    end

    function Win:CreateTab(name, icon, tabOpts)
        if type(icon) == "table" and tabOpts == nil then tabOpts, icon = icon, icon.Icon end
        tabOpts = tabOpts or {}
        local colCount = (tabOpts.Columns or opts.Columns) == 1 and 1 or 2
        sideOrder += 1
        name = tostring(name)
        local shownName = string.upper(name)
        local textW = TextService:GetTextSize(shownName, 12, Fonts.Medium, Vector2.new(1000, 100)).X
        local labelX = icon and 29 or 12
        local TabBtn = New("TextButton", {
            Size = UDim2.fromOffset(labelX + textW + 18, 32), BackgroundColor3 = Theme.Purple, BackgroundTransparency = 1,
            Text = "", AutoButtonColor = false, LayoutOrder = sideOrder,
        }, TabList)
        Corner(TabBtn, 8)
        Accent(TabBtn, "BackgroundColor3", "Purple")
        local TabStroke = Stroke(TabBtn, Theme.Purple, 1, 1)
        Accent(TabStroke, "Color", "Purple")
        local Bar = New("Frame", {
            Size = UDim2.new(1, -14, 0, 2), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 3),
            BackgroundColor3 = Theme.Purple, BorderSizePixel = 0, Visible = false,
        }, TabBtn)
        Corner(Bar, 1)
        Accent(Bar, "BackgroundColor3", "Purple")
        local tabIcon = icon and MakeIcon(TabBtn, icon, 15, Theme.Muted, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 9, 0.5, 0)})
        local TabLbl = Txt({
            Size = UDim2.new(0, textW + 2, 1, 0), Position = UDim2.fromOffset(tabIcon and 29 or 12, 0),
            Text = shownName, Font = Fonts.Bold, TextSize = 12, TextColor3 = Theme.Muted,
        }, TabBtn)

        local function MakeScroll(parent)
            local sf = New("ScrollingFrame", {
                Size = UDim2.new(1, (FS and (parent == Hex.LeftBody or parent == Hex.MidBody)) and -14 or 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, ScrollBarImageTransparency = 1,
                AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(),
                ScrollingDirection = Enum.ScrollingDirection.Y, Visible = false,
            }, parent)
            Accent(sf, "ScrollBarImageColor3", "Purple")
            return sf
        end
        local ScrollL, ScrollR, ScrollM = MakeScroll(Hex.LeftBody), MakeScroll(Hex.RightBody), MakeScroll(Hex.MidBody)
        local Scrolls = {ScrollL, ScrollR, ScrollM}

        local LastScroll = 0
        for _, sf in ipairs(Scrolls) do
            sf:GetPropertyChangedSignal("CanvasPosition"):Connect(function() LastScroll = os.clock() end)
        end
        local Page = setmetatable({}, {__newindex = function(_, k, v)
            if k == "ScrollingEnabled" then
                for _, sf in ipairs(Scrolls) do sf.ScrollingEnabled = v end
            end
        end})

        local function Column(order, parent)
            local c = New("Frame", {Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = order}, parent)
            New("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Center}, c)
            New("UIPadding", {PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 14)}, c)
            AutoOrder(c)
            return c
        end
        local Left, Right, Mid = Column(1, ScrollL), Column(2, ScrollR), Column(3, ScrollM)
        if FS then
            -- mode: false = left edge, true = right edge, "mid" = both edges (centered hex)
            local function Follow(col, mode)
                local lay = col:FindFirstChildOfClass("UIListLayout")
                if mode == true and lay then lay.HorizontalAlignment = Enum.HorizontalAlignment.Right end
                if mode == "mid" and lay then lay.HorizontalAlignment = Enum.HorizontalAlignment.Center end
                local padCache = setmetatable({}, {__mode = "k"})
                local aligned = setmetatable({}, {__mode = "k"})
                Connect(RunService.Heartbeat, function()
                    local sf = col.Parent
                    if not sf or not sf.Visible or not Main.Visible then return end
                    local rr = Hex.Root
                    local rp, rs = rr.AbsolutePosition, rr.AbsoluteSize
                    if rs.X < 10 or rs.Y < 10 then return end
                    local sideKey = mode == true and "Right" or (mode == "mid" and "Left" or "Left")
                    local bs = Hex.BodyScale and Hex.BodyScale[sideKey]
                    local sc = Hex.GetScale() * math.max(bs and bs.Scale or 1, 0.02)
                    local gap = 0.009 * rs.X + 14

                    -- screen X of the hex line (minus gap) at screen Y
                    local function edgeX(y, right)
                        local yc = math.clamp((y - rp.Y) / rs.Y, 0, 1)
                        local t = 1 - math.abs(2 * yc - 1)
                        local xe = (REACH_X - HEX_TIP * t) * rs.X
                        if right then return rp.X + rs.X - xe + gap end
                        return rp.X + xe - gap
                    end

                    -- every element follows the line on its own (not the whole section)
                    local function fit(el)
                        if not el.Visible then return end
                        local ap, az = el.AbsolutePosition, el.AbsoluteSize
                        if az.Y <= 0 then return end
                        if not el:GetAttribute("fw") then
                            local xs = el.Size.X
                            if xs.Scale ~= 1 or xs.Offset ~= 0 then return end
                            el:SetAttribute("fw", true)
                        end
                        local y0, y1 = ap.Y, ap.Y + az.Y
                        local wpx
                        if mode == "mid" then
                            -- width between left and right hex edges at this Y
                            local l0, l1 = edgeX(y0, false), edgeX(y1, false)
                            local r0, r1 = edgeX(y0, true), edgeX(y1, true)
                            wpx = math.min(r0, r1) - math.max(l0, l1)
                        elseif mode == true then
                            wpx = (ap.X + az.X) - math.min(edgeX(y0, true), edgeX(y1, true))
                        else
                            wpx = math.max(edgeX(y0, false), edgeX(y1, false)) - ap.X
                        end
                        local par = el.Parent
                        local maxpx = par.AbsoluteSize.X
                        local pad = padCache[par]
                        if pad == nil then
                            local up = par:FindFirstChildOfClass("UIPadding")
                            pad = up and (up.PaddingLeft.Offset + up.PaddingRight.Offset) or 0
                            padCache[par] = pad
                        end
                        maxpx = maxpx - pad * sc
                        wpx = math.clamp(wpx, math.min(80, maxpx), math.max(maxpx, 1))
                        local want = math.floor(wpx / sc)
                        local xs, ys = el.Size.X, el.Size.Y
                        if xs.Scale ~= 0 or math.abs(xs.Offset - want) >= 1 then
                            el.Size = UDim2.new(0, want, ys.Scale, ys.Offset)
                        end
                        local list = SlantOf[el]
                        if list then
                            if mode == "mid" then
                                -- slant both outer edges so the row looks like a hex slice
                                for _, t in ipairs(list) do
                                    ApplySlant(t, false, function(y) return edgeX(y, false) end, sc, rp.Y + rs.Y / 2)
                                end
                            else
                                local isRight = mode == true
                                for _, t in ipairs(list) do
                                    ApplySlant(t, isRight, function(y) return edgeX(y, isRight) end, sc, rp.Y + rs.Y / 2)
                                end
                            end
                        end
                    end

                    for _, box in ipairs(col:GetChildren()) do
                        if box:IsA("GuiObject") and box.Visible then
                            if mode == true and not aligned[box] then
                                aligned[box] = true
                                local bl = box:FindFirstChildOfClass("UIListLayout")
                                if bl then bl.HorizontalAlignment = Enum.HorizontalAlignment.Right end
                            end
                            for _, ch in ipairs(box:GetChildren()) do
                                if ch:IsA("GuiObject") then
                                    if ch:GetAttribute("SecContent") then
                                        if mode == true and not aligned[ch] then
                                            aligned[ch] = true
                                            ch:FindFirstChildOfClass("UIListLayout").HorizontalAlignment = Enum.HorizontalAlignment.Right
                                        end
                                        if ch.Visible then
                                            for _, el in ipairs(ch:GetChildren()) do
                                                if el:IsA("GuiObject") then fit(el) end
                                            end
                                        end
                                    else
                                        fit(ch) -- section header
                                    end
                                end
                            end
                        end
                    end
                end)
            end
            Follow(Left, false)
            Follow(Right, true)
            Follow(Mid, "mid")
        end

        local entry = {Btn = TabBtn, Scrolls = Scrolls, Selected = false, Left = Left, Right = Right, Mid = Mid, Columns = colCount}
        entry.Name = name
        local function Paint(anim)
            local sel = entry.Selected
            local tc = sel and Theme.Text or Theme.Muted
            local ic = sel and Theme.Purple or Theme.Muted
            local bt = sel and 0.82 or 1
            local stt = sel and 0.4 or 1
            if sel and anim then
                Bar.Visible = true
                Bar.Size = UDim2.new(0, 0, 0, 2)
                Tween(Bar, {Size = UDim2.new(1, -14, 0, 2)}, 0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            else
                Bar.Visible = sel
                Bar.Size = UDim2.new(1, -14, 0, 2)
            end
            if anim then
                Tween(TabBtn, {BackgroundTransparency = bt}, 0.16)
                Tween(TabStroke, {Transparency = stt}, 0.16)
                Tween(TabLbl, {TextColor3 = tc}, 0.16)
                if tabIcon and not tabIcon:GetAttribute("Custom") then Tween(tabIcon, {[IconProp(tabIcon)] = ic}, 0.16) end
            else
                TabBtn.BackgroundTransparency = bt
                TabStroke.Transparency = stt
                TabLbl.TextColor3 = tc
                if tabIcon and not tabIcon:GetAttribute("Custom") then tabIcon[IconProp(tabIcon)] = ic end
            end
        end
        entry.Paint = Paint
        Themed(TabBtn, function() Paint(false) end)
        table.insert(Tabs, entry)

        local Tab = {}
        local function Select()
            for _, t in ipairs(Tabs) do
                t.Selected = false
                for _, sf in ipairs(t.Scrolls) do sf.Visible = false end
                t.Paint(true)
            end
            entry.Selected = true
            local single = entry.Columns == 1
            -- single → only mid scroll; dual → left + right
            local show = single and {ScrollM} or {ScrollL, ScrollR}
            for _, sf in ipairs(show) do
                sf.Position = UDim2.fromOffset(0, 16)
                sf.Visible = true
                Tween(sf, {Position = UDim2.new()}, 0.32, Enum.EasingStyle.Quint)
            end
            if Hex.SetSingleColumn then Hex.SetSingleColumn(single) end
            if not single then
                Hex.SetOpen("Right", true)
                Hex.SetOpen("Left", true)
            end
            Paint(true)
        end
        local Select0 = Select
        Select = function()
            Select0()
            task.delay(0.06, function()
                if destroyed or not TabBtn.Parent then return end
                local vw = TabList.AbsoluteSize.X
                local cw = TabList.AbsoluteCanvasSize.X
                if cw <= vw + 1 then return end
                local bx = TabBtn.AbsolutePosition.X - TabList.AbsolutePosition.X + TabList.CanvasPosition.X
                local target = math.clamp(bx - (vw - TabBtn.AbsoluteSize.X) / 2, 0, cw - vw)
                Tween(TabList, {CanvasPosition = Vector2.new(target, 0)}, 0.3, Enum.EasingStyle.Quint)
            end)
        end
        function Tab:Select() Select() end
        entry.Select = Select
        TabBtn.MouseButton1Click:Connect(Select)
        TabBtn.MouseEnter:Connect(function() if not entry.Selected then Tween(TabBtn, {BackgroundTransparency = 0.92}, 0.12) end end)
        TabBtn.MouseLeave:Connect(function() if not entry.Selected then Tween(TabBtn, {BackgroundTransparency = 1}, 0.12) end end)
        if #Tabs == 1 then Select() end

        local function HasDesc(d) return d ~= nil and d ~= "" end
        local function N(o)
            if type(o) == "string" then o = {Title = o} end
            o = table.clone(o or {})
            o.Name = o.Name or o.Title
            return o
        end

        local function Elements(content)
            local E = {}

            local function Finish(frame, obj)
                obj.Frame = frame
                function obj:SetVisible(v) frame.Visible = v end
                function obj:Destroy() frame:Destroy() end
                return obj
            end
            local function Wrap(h) return New("Frame", {Size = UDim2.new(1, 0, 0, h), BackgroundTransparency = 1}, content) end
            local function Box(parent, y, h)
                local b = New("TextButton", {Size = UDim2.new(1, 0, 0, h), Position = UDim2.fromOffset(0, y), BackgroundColor3 = Theme.InputBg, Text = "", AutoButtonColor = false}, parent)
                Corner(b, 5)
                return b, Stroke(b, Theme.Stroke, 1, 0.1)
            end

            function E:CreateLabel(text)
                if type(text) == "table" then text = text.Title or text.Name or text.Desc end
                local l = Txt({Size = UDim2.new(1, 0, 0, 16), Text = text or "", Font = Fonts.Regular, TextSize = 12, TextColor3 = Theme.Muted, TextWrapped = true, AutomaticSize = Enum.AutomaticSize.Y}, content)
                return Finish(l, {SetText = function(_, t) l.Text = tostring(t) end})
            end

            function E:CreateParagraph(o)
                o = N(o)
                local f = New("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, content)
                New("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}, f)
                local title = Txt({Size = UDim2.new(1, 0, 0, 18), Text = o.Title or "", Font = Fonts.Bold, TextSize = 13, LayoutOrder = 1}, f)
                local body = Txt({
                    Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = o.Content or o.Desc or "", Font = Fonts.Regular,
                    TextSize = 11, TextColor3 = Theme.Muted, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 2,
                }, f)
                New("Frame", {Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = Theme.Stroke, BackgroundTransparency = 0.3, BorderSizePixel = 0, LayoutOrder = 3}, f)
                return Finish(f, {
                    SetTitle = function(_, t) title.Text = tostring(t) end,
                    SetContent = function(_, t) body.Text = tostring(t) end,
                })
            end

            function E:CreateDivider()
                return Finish(New("Frame", {Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = Theme.Stroke, BackgroundTransparency = 0.3, BorderSizePixel = 0}, content), {})
            end

            function E:CreateSpace(h)
                return Finish(New("Frame", {Size = UDim2.new(1, 0, 0, h or 6), BackgroundTransparency = 1}, content), {})
            end

            local KeyChipW = 52
            local function AttachKeybind(parent, o, rightOffset, trigger)
                if o.Keybind == nil or o.Keybind == false then return nil end
                local key = o.Keybind
                if type(key) == "string" then key = Enum.KeyCode[key] end
                if typeof(key) ~= "EnumItem" then key = nil end
                local listening = false
                local flag = o.KeybindFlag or (o.Flag and (tostring(o.Flag) .. "_Key")) or nil

                local chip = New("TextButton", {
                    Size = UDim2.fromOffset(KeyChipW, 18), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -rightOffset, 0.5, 0),
                    BackgroundColor3 = Theme.InputBg, Text = "", Font = Fonts.Mono, TextSize = 10,
                    TextColor3 = Theme.Muted, AutoButtonColor = false, ZIndex = 5, TextTruncate = Enum.TextTruncate.AtEnd,
                }, parent)
                Corner(chip, 5)
                Stroke(chip, Theme.Stroke, 1, 0.1)
                local function Refresh() chip.Text = key and key.Name or "None" end
                Refresh()
                SetFlag(flag, key and key.Name or "")

                local kb = {}
                local function SetKey(k, fire)
                    if type(k) == "string" then k = (k ~= "" and Enum.KeyCode[k]) or nil end
                    if k ~= nil and typeof(k) ~= "EnumItem" then return end
                    key = k
                    Refresh()
                    SetFlag(flag, key and key.Name or "")
                    if fire then Safe(o.KeybindChanged, key) end
                end
                function kb.Set(_, k) SetKey(k, true) end
                function kb.Get() return key end
                Register(flag, function(v) SetKey(v, true) end)

                local function StopListening()
                    if listening then
                        listening = false
                        Listening = math.max(0, Listening - 1)
                    end
                    Refresh()
                    Tween(chip, {BackgroundColor3 = Theme.InputBg, TextColor3 = Theme.Muted}, 0.16)
                end
                chip.MouseButton1Click:Connect(function()
                    if listening then return end
                    listening = true
                    Listening += 1
                    chip.Text = "..."
                    Tween(chip, {BackgroundColor3 = Theme.Purple, TextColor3 = Theme.Bg}, 0.15)
                end)
                Connect(UserInputService.InputBegan, function(input, gpe)
                    if listening then
                        if input.UserInputType == Enum.UserInputType.Keyboard then
                            if input.KeyCode == Enum.KeyCode.Backspace or input.KeyCode == Enum.KeyCode.Delete then
                                SetKey(nil, true)
                            elseif input.KeyCode ~= Enum.KeyCode.Escape then
                                SetKey(input.KeyCode, true)
                            end
                            task.defer(StopListening)
                        elseif IsPress(input) then
                            local p = PointerPos(input)
                            local a, sz = chip.AbsolutePosition, chip.AbsoluteSize
                            local inside = p.X >= a.X and p.X <= a.X + sz.X and p.Y >= a.Y and p.Y <= a.Y + sz.Y
                            if not inside then StopListening() end
                        end
                    elseif Listening == 0 and not gpe and key and input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == key then
                        trigger()
                    end
                end)
                return kb
            end

            function E:CreateButton(o)
                o = N(o)
                o.Keybind = nil
                local hasDesc = HasDesc(o.Desc)
                local secondary = o.Secondary == true
                local function lum(c) return 0.299 * c.R + 0.587 * c.G + 0.114 * c.B end
                local function fgC()
                    if secondary then return Theme.Text end
                    return lum(Theme.Purple) > 0.62 and Theme.Bg or Color3.new(1, 1, 1)
                end
                local function baseC() return secondary and Theme.Card or Color3.fromRGB(226, 226, 236) end
                local function hoverC() return secondary and Theme.CardHover or Color3.new(1, 1, 1) end
                local function pressC() return secondary and Theme.InputBg or Color3.fromRGB(170, 170, 188) end
                local fg = fgC()
                local hasKey = false
                local btn = New("TextButton", {Size = UDim2.new(1, 0, 0, hasDesc and 34 or 26), BackgroundTransparency = 1, Text = "", AutoButtonColor = false}, content)
                local bg = New("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = baseC(), BorderSizePixel = 0}, btn)
                Corner(bg, 6)
                local bst
                if secondary then
                    bst = Stroke(bg, Theme.Stroke, 1, 0)
                else
                    local g = New("UIGradient", {Rotation = 0}, bg)
                    Themed(g, function() g.Color = ColorSequence.new(Theme.Purple, Theme.Purple:Lerp(Theme.Pink, 0.55)) end)
                    bst = Stroke(bg, Theme.Pink, 1, 0.6)
                    Accent(bst, "Color", "Pink")
                end
                local lbl = Txt({
                    Size = hasDesc and UDim2.new(1, 0, 0, 18) or UDim2.fromScale(1, 1), Position = UDim2.fromOffset(0, hasDesc and 2 or 0), Text = o.Name or "Button", Font = Fonts.Bold, TextSize = 12, TextColor3 = fg,
                    TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 2, TextTruncate = Enum.TextTruncate.AtEnd,
                }, btn)
                local descLbl
                if hasDesc then
                    descLbl = Txt({
                        Size = UDim2.new(1, 0, 0, 12), Position = UDim2.fromOffset(0, 19), Text = tostring(o.Desc), Font = Fonts.Regular,
                        TextSize = 10, TextColor3 = fg, TextTransparency = 0.3, TextXAlignment = Enum.TextXAlignment.Center,
                        ZIndex = 2, TextTruncate = Enum.TextTruncate.AtEnd,
                    }, btn)
                end
                Themed(lbl, function()
                    local c = fgC()
                    lbl.TextColor3 = c
                    if descLbl then descLbl.TextColor3 = c end
                end)
                if o.Icon or hasKey then
                    local padR = (o.Icon and 18 or 0) + (hasKey and (KeyChipW + 8) or 0)
                    New("UIPadding", {PaddingRight = UDim.new(0, padR), PaddingLeft = UDim.new(0, hasKey and (KeyChipW + 8) or 0)}, lbl)
                end
                if o.Icon then
                    MakeIcon(btn, o.Icon, 14, fg, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), ZIndex = 3})
                end
                btn.MouseEnter:Connect(function()
                    Tween(bg, {BackgroundColor3 = hoverC()}, 0.12)
                    if secondary then Tween(bst, {Color = Theme.Purple}, 0.12) else Tween(bst, {Transparency = 0.15}, 0.12) end
                end)
                btn.MouseLeave:Connect(function()
                    Tween(bg, {BackgroundColor3 = baseC()}, 0.12)
                    if secondary then Tween(bst, {Color = Theme.Stroke}, 0.15) else Tween(bst, {Transparency = 0.6}, 0.15) end
                end)
                btn.MouseButton1Down:Connect(function() Tween(bg, {BackgroundColor3 = pressC()}, 0.08) end)
                btn.MouseButton1Up:Connect(function() Tween(bg, {BackgroundColor3 = hoverC()}, 0.1) end)
                btn.MouseButton1Click:Connect(function() Safe(o.Callback) end)
                local btnObj = {
                    SetText = function(_, t) lbl.Text = tostring(t) end,
                    Fire = function() Safe(o.Callback) end,
                }
                return Finish(btn, btnObj)
            end

            function E:CreateToggle(o)
                o = N(o)
                local state = (o.Default == true) or (o.Value == true)
                local d = HasDesc(o.Desc)
                local kbw = (o.Keybind ~= nil and o.Keybind ~= false) and (KeyChipW + 8) or 0
                local row = New("TextButton", {Size = UDim2.new(1, 0, 0, d and 36 or 24), BackgroundTransparency = 1, Text = "", AutoButtonColor = false}, content)
                Txt({Size = UDim2.new(1, -46 - kbw, 0, d and 18 or 24), Position = UDim2.fromOffset(0, d and 1 or 0), Text = o.Name or "Toggle", TextTruncate = Enum.TextTruncate.AtEnd}, row)
                if d then
                    Txt({Size = UDim2.new(1, -46 - kbw, 0, 14), Position = UDim2.fromOffset(0, 20), Text = o.Desc, Font = Fonts.Regular, TextSize = 11, TextColor3 = Theme.Muted, TextTruncate = Enum.TextTruncate.AtEnd}, row)
                end
                local bg = New("Frame", {Size = UDim2.fromOffset(32, 18), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = Theme.InputBg}, row)
                Corner(bg, 9)
                local bgStroke = Stroke(bg, Theme.Stroke, 1, 0.1)
                local knob = New("Frame", {Size = UDim2.fromOffset(12, 12), BackgroundColor3 = Theme.Muted}, bg)
                Corner(knob, 6)
                local function KnobPos() return state and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6) end
                Themed(bg, function()
                    bg.BackgroundColor3 = state and ToggleGreen or Theme.InputBg
                    knob.BackgroundColor3 = state and Color3.new(1, 1, 1) or Theme.Muted
                end)
                knob.Position = KnobPos()

                local obj = {}
                local function Set(v, fire)
                    state = v and true or false
                    SetFlag(o.Flag, state)
                    Tween(bg, {BackgroundColor3 = state and ToggleGreen or Theme.InputBg}, 0.2)
                    Tween(bgStroke, {Transparency = state and 1 or 0.1}, 0.2)
                    Tween(knob, {Position = KnobPos(), BackgroundColor3 = state and Color3.new(1, 1, 1) or Theme.Muted}, 0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                    if fire ~= false then Safe(o.Callback, state) end
                end
                function obj:Set(v) Set(v, true) end
                function obj:Get() return state end
                SetFlag(o.Flag, state)
                Register(o.Flag, function(v) Set(v, true) end)
                row.MouseButton1Click:Connect(function() Set(not state, true) end)
                local kb = AttachKeybind(row, o, 44, function() Set(not state, true) end)
                if kb then obj.SetKey, obj.GetKey = kb.Set, kb.Get end
                return Finish(row, obj)
            end

            function E:CreateSlider(o)
                o = N(o)
                local V = type(o.Value) == "table" and o.Value or {}
                local minV, maxV = o.Min or V.Min or 0, o.Max or V.Max or 100
                if maxV <= minV then maxV = minV + 1 end
                local inc = o.Increment or o.Step or V.Step or 1
                local dec = tostring(inc):match("%.(%d+)")
                dec = dec and #dec or 0
                local suffix = o.Suffix or ""
                local function Snap(n)
                    n = math.clamp(n, minV, maxV)
                    n = minV + math.floor((n - minV) / inc + 0.5) * inc
                    return tonumber(string.format("%." .. dec .. "f", math.clamp(n, minV, maxV)))
                end
                local val = Snap(o.Default or V.Default or (type(o.Value) == "number" and o.Value) or minV)

                local row = Wrap(42)
                Txt({Size = UDim2.new(0.6, 0, 0, 18), Text = o.Name or "Slider", TextTruncate = Enum.TextTruncate.AtEnd}, row)
                local valBox = New("TextBox", {
                    Size = UDim2.new(0.4, 0, 0, 18), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1,
                    Font = Fonts.Mono, TextSize = 11, TextColor3 = Theme.Muted, TextXAlignment = Enum.TextXAlignment.Right, ClearTextOnFocus = false, Text = "",
                }, row)
                local barBg = New("Frame", {Size = UDim2.new(1, -16, 0, 5), Position = UDim2.fromOffset(8, 28), BackgroundColor3 = Theme.InputBg}, row)
                Corner(barBg, 3)
                local barFill = New("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1)}, barBg)
                Corner(barFill, 3)
                AccentGradient(barFill, 0)
                local knob = New("Frame", {Size = UDim2.fromOffset(13, 13), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 2}, barBg)
                Corner(knob, 7)
                local knobStroke = Stroke(knob, Theme.Stroke, 1, 0.3)

                local dragging, pending, startP = false, nil, nil
                local releaseSink

                local function Visual(animate)
                    local ratio = (val - minV) / (maxV - minV)
                    valBox.Text = string.format("%." .. dec .. "f", val) .. suffix
                    if animate then
                        Tween(barFill, {Size = UDim2.new(ratio, 0, 1, 0)}, 0.08)
                        Tween(knob, {Position = UDim2.new(ratio, 0, 0.5, 0)}, 0.08)
                    else
                        barFill.Size = UDim2.new(ratio, 0, 1, 0)
                        knob.Position = UDim2.new(ratio, 0, 0.5, 0)
                    end
                end
                Visual(false)
                SetFlag(o.Flag, val)

                local obj = {}
                local function Set(v, fire)
                    val = Snap(v)
                    SetFlag(o.Flag, val)
                    Visual(not dragging)
                    if fire ~= false then Safe(o.Callback, val) end
                end
                function obj:Set(v) Set(v, true) end
                function obj:Get() return val end
                Register(o.Flag, function(v) Set(v, true) end)
                valBox.FocusLost:Connect(function()
                    local n = tonumber(valBox.Text:match("-?%d+%.?%d*"))
                    if n then Set(n, true) else Visual(false) end
                end)

                local hit = New("TextButton", {Size = UDim2.new(1, 0, 0, 26), Position = UDim2.fromOffset(0, 16), BackgroundTransparency = 1, Text = "", AutoButtonColor = false}, row)

                local function Update(input)
                    local p = PointerPos(input)
                    local w = math.max(barBg.AbsoluteSize.X, 1)
                    local pct = math.clamp((p.X - barBg.AbsolutePosition.X) / w, 0, 1)
                    local nv = Snap(minV + (maxV - minV) * pct)
                    if nv ~= val then Set(nv, true) end
                end
                local function Stop()
                    pending = nil
                    if dragging then
                        dragging = false
                        if releaseSink then releaseSink() releaseSink = nil end
                        Page.ScrollingEnabled = true
                        Tween(knob, {Size = UDim2.fromOffset(13, 13)}, 0.12)
                        Tween(knobStroke, {Transparency = 0.3}, 0.12)
                        Visual(true)
                    end
                end
                local function Arm(input)
                    if pending ~= input or dragging then return end
                    dragging = true
                    Click()
                    releaseSink = SinkBegin()
                    Page.ScrollingEnabled = false
                    Tween(knob, {Size = UDim2.fromOffset(17, 17)}, 0.12)
                    Tween(knobStroke, {Transparency = 0}, 0.12)
                    Update(input)
                end

                local tStart = 0
                hit.InputBegan:Connect(function(input)
                    if not IsPress(input) or pending then return end
                    if input.UserInputType == Enum.UserInputType.Touch then
                        if os.clock() - LastScroll < 0.15 then return end
                        pending, startP, tStart = input, PointerPos(input), os.clock()
                        local mine = input
                        task.delay(0.35, function()
                            if pending == mine and not dragging and (PointerPos(mine) - startP).Magnitude < 6 then
                                Arm(mine)
                            end
                        end)
                    else
                        pending, startP, tStart = input, PointerPos(input), os.clock()
                        Arm(input)
                    end
                end)
                Connect(UserInputService.InputChanged, function(input)
                    if not pending or not IsMove(input) then return end
                    if input.UserInputType == Enum.UserInputType.Touch then
                        if input ~= pending then return end
                        if not dragging then
                            local d = PointerPos(input) - startP
                            local ax, ay = math.abs(d.X), math.abs(d.Y)
                            if ay > 8 and ay > ax * 0.5 then
                                pending = nil
                            elseif ax > 10 and ax >= ay * 2 then
                                Arm(input)
                            end
                            return
                        end
                    elseif pending.UserInputType ~= Enum.UserInputType.MouseButton1 then
                        return
                    end
                    if dragging then Update(input) end
                end)
                Connect(UserInputService.InputEnded, function(input)
                    if not pending then return end
                    if input == pending or (input.UserInputType == Enum.UserInputType.MouseButton1 and pending.UserInputType == Enum.UserInputType.MouseButton1) then
                        if not dragging and pending.UserInputType == Enum.UserInputType.Touch and input == pending then
                            local quick = os.clock() - tStart <= 0.35
                            local still = (PointerPos(input) - startP).Magnitude < 6
                            local pageIdle = LastScroll < tStart
                            if quick and still and pageIdle then Update(input) end
                        end
                        Stop()
                    end
                end)
                return Finish(row, obj)
            end

            function E:CreateInput(o)
                o = N(o)
                local wrap = Wrap(48)
                Txt({Size = UDim2.new(1, 0, 0, 18), Text = o.Name or "Input", TextTruncate = Enum.TextTruncate.AtEnd}, wrap)
                local frame, bStroke = Box(wrap, 20, 26)
                frame:Destroy()
                local box = New("TextBox", {
                    Size = UDim2.new(1, 0, 0, 26), Position = UDim2.fromOffset(0, 20), BackgroundColor3 = Theme.InputBg,
                    Text = tostring(o.Default or o.Value or ""), PlaceholderText = o.Placeholder or "Enter value", Font = Fonts.Regular, TextSize = 12,
                    TextColor3 = Theme.Text, PlaceholderColor3 = Theme.Muted, ClearTextOnFocus = false,
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                }, wrap)
                New("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 28)}, box)
                Corner(box, 7)
                bStroke = Stroke(box, Theme.Stroke, 1, 0.1)
                -- (slant removed)
                MakeIcon(box, o.Icon or "pencil", 14, Theme.Muted, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 24, 0.5, 0)})
                SetFlag(o.Flag, box.Text)

                local obj = {}
                function obj:Get() return box.Text end
                local setting = false
                function obj:Set(v, fire)
                    setting = true
                    box.Text = tostring(v)
                    setting = false
                    SetFlag(o.Flag, box.Text)
                    if fire then Safe(o.Callback, box.Text, false) end
                end
                Register(o.Flag, function(v) obj:Set(v, true) end)
                box:GetPropertyChangedSignal("Text"):Connect(function()
                    if o.Numeric then
                        local cleaned = (box.Text:gsub("[^%d%.%-]", ""))
                        if cleaned ~= box.Text then box.Text = cleaned return end
                    end
                    SetFlag(o.Flag, box.Text)
                    if o.RealTime and not setting then Safe(o.Callback, box.Text, false) end
                end)
                box.Focused:Connect(function() Tween(bStroke, {Color = Theme.Purple, Transparency = 0}, 0.16) end)
                box.FocusLost:Connect(function(enter)
                    Tween(bStroke, {Color = Theme.Stroke, Transparency = 0.1}, 0.16)
                    if not o.RealTime then Safe(o.Callback, box.Text, enter) end
                end)
                return Finish(wrap, obj)
            end

            function E:CreateDropdown(o)
                o = N(o)
                local options = o.Options or o.Values or {}
                local multi = o.Multi == true
                local chosen, open = {}, false
                local MAXLIST = 180
                local wrap = New("Frame", {Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 1}, content)
                Txt({Size = UDim2.new(1, 0, 0, 18), Text = o.Name or "Dropdown", TextTruncate = Enum.TextTruncate.AtEnd}, wrap)
                local header, hStroke = Box(wrap, 20, 26)
                -- (slant removed)
                local chev = MakeIcon(header, "chevron-down", 14, Theme.Muted, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0)}, "▾")
                local cur = Txt({Size = UDim2.new(1, -34, 1, 0), Position = UDim2.fromOffset(10, 0), Font = Fonts.Regular, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd}, header)
                local Pop = New("Frame", {Size = UDim2.fromOffset(100, 100), BackgroundColor3 = Theme.Card, BorderSizePixel = 0, Active = true, Visible = false, ZIndex = 200}, RootGui)
                Corner(Pop, 6)
                local popStroke = Stroke(Pop, Theme.Purple, 1)
                Themed(Pop, function() Pop.BackgroundColor3 = Theme.Card end)
                local popCut = {gui = Pop, grad = New("UIGradient", {}, Pop), stroke = popStroke}
                popCut.sgrad = New("UIGradient", {}, popStroke)
                local rowCuts = setmetatable({}, {__mode = "k"})
                local searchIcon = MakeIcon(Pop, "search", 14, Theme.Muted, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromOffset(9, 17)}, "⌕")
                local sBox = New("TextBox", {
                    Size = UDim2.new(1, -36, 0, 26), Position = UDim2.fromOffset(28, 4), BackgroundTransparency = 1, Font = Fonts.Regular,
                    TextSize = 12, TextColor3 = Theme.Text, PlaceholderText = "Select option", PlaceholderColor3 = Theme.Muted,
                    TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, Text = "",
                }, Pop)
                local divider = New("Frame", {Size = UDim2.new(1, -12, 0, 1), Position = UDim2.fromOffset(6, 34), BackgroundColor3 = Theme.Stroke, BorderSizePixel = 0}, Pop)
                local list = New("ScrollingFrame", {
                    Size = UDim2.new(1, -12, 1, -42), Position = UDim2.fromOffset(6, 38), BackgroundTransparency = 1, BorderSizePixel = 0,
                    ScrollBarThickness = 2, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(),
                }, Pop)
                Accent(list, "ScrollBarImageColor3", "Purple")
                New("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, list)
                AutoOrder(list)
                local buttons, obj = {}, {}
                local function Value()
                    if multi then
                        local r = {}
                        for _, opt in ipairs(options) do if chosen[opt] then r[#r + 1] = opt end end
                        return r
                    end
                    for _, opt in ipairs(options) do if chosen[opt] then return opt end end
                end
                local function Visuals()
                    local names = {}
                    for _, opt in ipairs(options) do
                        local on = chosen[opt] == true
                        if on then names[#names + 1] = tostring(opt) end
                        local b = buttons[opt]
                        if b then
                            b.BackgroundColor3 = on and Theme.CardHover or Theme.InputBg
                            b.TextColor3 = on and Theme.Purple or Theme.Text
                        end
                    end
                    cur.Text = #names == 0 and "Select" or (multi and (#names > 2 and (#names .. " selected") or table.concat(names, ", ")) or names[1])
                end
                local function Place()
                    if not open then return end
                    local origin = RootGui.AbsolutePosition
                    local hp = header.AbsolutePosition - origin
                    local hs = header.AbsoluteSize
                    local mp = Main.AbsolutePosition - origin
                    local ms = Main.AbsoluteSize
                    local sc = RootGui.AbsoluteSize
                    if hp.Y + hs.Y < mp.Y + 40 or hp.Y > mp.Y + ms.Y then
                        Pop.Visible = false
                        return
                    end
                    Pop.Visible = true
                    local n = 0
                    for _, b in pairs(buttons) do if b.Visible then n += 1 end end
                    local GAP, EDGE = 4, 8
                    local want = math.min(math.max(n, 1) * 30 + 48, MAXLIST + 48)
                    local w = math.min(math.max(hs.X, 150), math.max(150, ms.X - EDGE * 2))
                    local anchorX = (FS and Fx.IsRight(header)) and (hp.X + hs.X - w) or hp.X
                    local x = math.clamp(anchorX, mp.X + EDGE, math.max(mp.X + EDGE, mp.X + ms.X - w - EDGE))
                    local below = (mp.Y + ms.Y) - (hp.Y + hs.Y) - GAP - EDGE
                    local above = hp.Y - mp.Y - GAP - EDGE
                    local h, y
                    if below >= want or below >= above then
                        h = math.max(math.min(want, below), 80)
                        y = hp.Y + hs.Y + GAP
                    else
                        h = math.max(math.min(want, above), 80)
                        y = hp.Y - GAP - h
                    end
                    h = math.min(h, sc.Y - EDGE * 2)
                    x = math.clamp(x, EDGE, math.max(EDGE, sc.X - w - EDGE))
                    y = math.clamp(y, EDGE, math.max(EDGE, sc.Y - h - EDGE))
                    Pop.Size = UDim2.fromOffset(w, h)
                    Pop.Position = UDim2.fromOffset(math.floor(x), math.floor(y))
                end
                Connect(RunService.Heartbeat, function()
                    if not FS or not Pop.Visible then
                        if popCut.patch then popCut.patch.clip.Visible = false end
                        return
                    end
                    local right = Fx.IsRight(header)
                    ApplySlant(popCut, right, function(y) return Fx.EdgeAt(right, y) end, 1, Fx.MidY())
                    local pp, pw = Pop.AbsolutePosition, Pop.AbsoluteSize.X
                    local edge = Fx.EdgeAt(right, pp.Y + 17)
                    local inL = right and math.clamp(edge - pp.X, 0, pw - 90) or 0
                    local inR = right and 0 or math.clamp(pp.X + pw - edge, 0, pw - 90)
                    if searchIcon then searchIcon.Position = UDim2.fromOffset(9 + inL, 17) end
                    sBox.Position = UDim2.fromOffset(28 + inL, 4)
                    sBox.Size = UDim2.new(1, -36 - inL - inR, 0, 26)
                    Fx.FitRow(divider, right, 1)
                    local lay = list:FindFirstChildOfClass("UIListLayout")
                    lay.HorizontalAlignment = right and Enum.HorizontalAlignment.Right or Enum.HorizontalAlignment.Left
                    for _, b in pairs(buttons) do
                        if b.Visible then
                            local c = rowCuts[b]
                            if not c then c = {gui = b, grad = New("UIGradient", {}, b)} rowCuts[b] = c end
                            Fx.FitRow(b, right, 1, c)
                        end
                    end
                end)
                local function Layout()
                    Pop.Visible = open
                    Place()
                    popCut.lastRot = nil
                    Tween(hStroke, {Color = open and Theme.Purple or Theme.Stroke, Transparency = open and 0 or 0.1}, 0.18)
                    if chev then Tween(chev, {Rotation = open and 180 or 0}, 0.2) end
                end
                local function Filter()
                    local q = sBox.Text:lower()
                    for item, b in pairs(buttons) do
                        b.Visible = q == "" or tostring(item):lower():find(q, 1, true) ~= nil
                    end
                    Place()
                end
                sBox:GetPropertyChangedSignal("Text"):Connect(Filter)
                local function Pick(item)
                    if multi then
                        chosen[item] = (not chosen[item]) or nil
                    else
                        chosen = {[item] = true}
                        open = false
                        Layout()
                        sBox.Text = ""
                    end
                    SetFlag(o.Flag, Value())
                    Visuals()
                    Safe(o.Callback, Value())
                end
                local function Build()
                    for _, b in pairs(buttons) do b:Destroy() end
                    buttons = {}
                    for _, item in ipairs(options) do
                        local b = New("TextButton", {
                            Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = Theme.InputBg, Text = tostring(item),
                            Font = Fonts.Regular, TextSize = 12, TextColor3 = Theme.Text, AutoButtonColor = false,
                        }, list)
                        Corner(b, 7)
                        buttons[item] = b
                        b.MouseEnter:Connect(function() Tween(b, {BackgroundColor3 = Theme.CardHover}, 0.12) end)
                        b.MouseLeave:Connect(function() Tween(b, {BackgroundColor3 = chosen[item] and Theme.CardHover or Theme.InputBg}, 0.12) end)
                        b.MouseButton1Click:Connect(function() Pick(item) end)
                    end
                    Visuals()
                    Filter()
                    if open then Layout() end
                end
                local dv = o.Default
                if dv == nil then dv = o.Value end
                if multi then
                    if type(dv) == "table" then for _, v in ipairs(dv) do chosen[v] = true end end
                else
                    local dflt = dv or options[1]
                    if dflt ~= nil then chosen[dflt] = true end
                end
                Build()
                SetFlag(o.Flag, Value())
                function obj:Get() return Value() end
                function obj:Set(v, fire)
                    chosen = {}
                    if multi and type(v) == "table" then
                        for _, x in ipairs(v) do chosen[x] = true end
                    elseif v ~= nil then
                        chosen[v] = true
                    end
                    SetFlag(o.Flag, Value())
                    Visuals()
                    if fire ~= false then Safe(o.Callback, Value()) end
                end
                function obj:Refresh(newOptions)
                    options = newOptions or {}
                    local keep = {}
                    for _, opt in ipairs(options) do if chosen[opt] then keep[opt] = true end end
                    chosen = keep
                    Build()
                    SetFlag(o.Flag, Value())
                end
                Register(o.Flag, function(v) obj:Set(v, true) end)
                header.MouseButton1Click:Connect(function()
                    open = not open
                    if open then sBox.Text = "" end
                    Layout()
                end)
                Connect(UserInputService.InputBegan, function(input)
                    if not open or not IsPress(input) then return end
                    local p = PointerPos(input)
                    local function inside(g)
                        local a, s = g.AbsolutePosition, g.AbsoluteSize
                        return p.X >= a.X and p.X <= a.X + s.X and p.Y >= a.Y and p.Y <= a.Y + s.Y
                    end
                    if not inside(Pop) and not inside(header) then open = false Layout() end
                end)
                header:GetPropertyChangedSignal("AbsolutePosition"):Connect(Place)
                header:GetPropertyChangedSignal("AbsoluteSize"):Connect(Place)
                Main:GetPropertyChangedSignal("AbsolutePosition"):Connect(Place)
                Main:GetPropertyChangedSignal("AbsoluteSize"):Connect(Place)
                content:GetAttributeChangedSignal("Collapsed"):Connect(function() if open then open = false Layout() end end)
                Main:GetPropertyChangedSignal("Visible"):Connect(function() if open and not Main.Visible then open = false Layout() end end)
                ScrollL:GetPropertyChangedSignal("Visible"):Connect(function() if open and not ScrollL.Visible then open = false Layout() end end)
                wrap.Destroying:Connect(function() Pop:Destroy() end)
                return Finish(wrap, obj)
            end

            function E:CreateKeybind(o)
                o = N(o)
                local key = o.Default or o.Value or Enum.KeyCode.F
                if type(key) == "string" then key = Enum.KeyCode[key] or Enum.KeyCode.F end
                local listening = false
                local row = Wrap(26)
                Txt({Size = UDim2.new(1, -70, 1, 0), Text = o.Name or "Keybind", TextTruncate = Enum.TextTruncate.AtEnd}, row)
                local bindBtn = New("TextButton", {
                    Size = UDim2.fromOffset(60, 20), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0),
                    BackgroundColor3 = Theme.InputBg, Text = key.Name, Font = Fonts.Medium, TextSize = 11,
                    TextColor3 = Theme.Muted, AutoButtonColor = false,
                }, row)
                Corner(bindBtn, 6)
                Stroke(bindBtn, Theme.Stroke, 1, 0.1)
                SetFlag(o.Flag, key.Name)

                local obj = {}
                local function SetKey(k, fire)
                    if type(k) == "string" then k = Enum.KeyCode[k] end
                    if typeof(k) ~= "EnumItem" then return end
                    key = k
                    bindBtn.Text = key.Name
                    SetFlag(o.Flag, key.Name)
                    if fire then Safe(o.OnChanged, key) end
                end
                function obj:Set(k) SetKey(k, true) end
                function obj:Get() return key end
                Register(o.Flag, function(v) SetKey(v, true) end)

                local function StopListening()
                    if listening then
                        listening = false
                        Listening = math.max(0, Listening - 1)
                    end
                    Tween(bindBtn, {BackgroundColor3 = Theme.InputBg, TextColor3 = Theme.Muted}, 0.16)
                end
                bindBtn.MouseButton1Click:Connect(function()
                    if listening then return end
                    listening = true
                    Listening += 1
                    bindBtn.Text = "..."
                    Tween(bindBtn, {BackgroundColor3 = Theme.Purple, TextColor3 = Theme.Bg}, 0.15)
                end)
                Connect(UserInputService.InputBegan, function(input, gpe)
                    if listening and input.UserInputType == Enum.UserInputType.Keyboard then
                        if input.KeyCode == Enum.KeyCode.Escape then bindBtn.Text = key.Name else SetKey(input.KeyCode, true) end
                        task.defer(StopListening)
                    elseif listening and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                        local p = PointerPos(input)
                        local a, sz = bindBtn.AbsolutePosition, bindBtn.AbsoluteSize
                        local inside = p.X >= a.X and p.X <= a.X + sz.X and p.Y >= a.Y and p.Y <= a.Y + sz.Y
                        if not inside then
                            bindBtn.Text = key.Name
                            StopListening()
                        end
                    elseif not listening and Listening == 0 and not gpe and input.KeyCode == key then
                        Safe(o.Callback, key)
                    end
                end)
                return Finish(row, obj)
            end

            function E:CreateColorpicker(o)
                o = N(o)
                local presets = {
                    Color3.fromRGB(168, 85, 247), Color3.fromRGB(236, 72, 153), Color3.fromRGB(244, 114, 182),
                    Color3.fromRGB(139, 92, 246), Color3.fromRGB(219, 39, 119), Color3.fromRGB(255, 255, 255),
                }
                local color = o.Default or Theme.Purple
                local h, s, v = color:ToHSV()
                local open = false
                local fullH = 188

                local wrap = New("Frame", {Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, ClipsDescendants = true}, content)
                local header = New("TextButton", {Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Text = "", AutoButtonColor = false}, wrap)
                Txt({Size = UDim2.new(1, -40, 1, 0), Text = o.Name or "Color", TextTruncate = Enum.TextTruncate.AtEnd}, header)
                local swatch = New("Frame", {Size = UDim2.fromOffset(26, 16), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = color}, header)
                Corner(swatch, 5)
                Stroke(swatch, Theme.Text, 1, 0.6)
                swatch:SetAttribute("NoRecolor", true)

                -- SV area is built from thin rows so each row can follow the slanted line
                local SV_ROWS, SV_H = 48, 96
                local svBox = New("Frame", {Size = UDim2.new(1, 0, 0, SV_H), Position = UDim2.fromOffset(0, 34), BackgroundTransparency = 1, Active = true}, wrap)
                local strips = {}
                for i = 1, SV_ROWS do
                    local f = New("Frame", {Size = UDim2.new(1, 0, 0, 3), Position = UDim2.fromOffset(0, (i - 1) * SV_H / SV_ROWS), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, svBox)
                    f:SetAttribute("NoRecolor", true)
                    strips[i] = {f = f, g = New("UIGradient", {}, f)}
                end
                local svCursor = New("Frame", {Size = UDim2.fromOffset(12, 12), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, ZIndex = 3}, svBox)
                Corner(svCursor, 6)
                Stroke(svCursor, Color3.new(1, 1, 1), 2)
                local function RowAt(frac)
                    return strips[math.clamp(math.floor(frac * SV_ROWS) + 1, 1, SV_ROWS)].f
                end

                local hueBar = New("Frame", {Size = UDim2.new(1, 0, 0, 14), Position = UDim2.fromOffset(0, 138), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, wrap)
                Corner(hueBar, 7)
                local keys = {}
                for i = 0, 6 do keys[#keys + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i == 6 and 0 or i / 6, 1, 1)) end
                New("UIGradient", {Color = ColorSequence.new(keys)}, hueBar)
                local hueCursor = New("Frame", {Size = UDim2.fromOffset(4, 20), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 3}, hueBar)
                Corner(hueCursor, 2)
                Stroke(hueCursor, Color3.new(0, 0, 0), 1, 0.4)

                local presetRow = New("Frame", {Size = UDim2.new(1, 0, 0, 22), Position = UDim2.fromOffset(0, 160), BackgroundTransparency = 1}, wrap)
                New("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), VerticalAlignment = Enum.VerticalAlignment.Center}, presetRow)

                local obj = {}
                local function Apply(fire)
                    color = Color3.fromHSV(h, s, v)
                    swatch.BackgroundColor3 = color
                    for i, st in ipairs(strips) do
                        local rv = 1 - (i - 1) / (SV_ROWS - 1)
                        st.g.Color = ColorSequence.new(Color3.new(rv, rv, rv), Color3.fromHSV(h, 1, rv))
                    end
                    hueCursor.Position = UDim2.new(h, 0, 0.5, 0)
                    SetFlag(o.Flag, color)
                    if fire then Safe(o.Callback, color) end
                end
                Apply(false)
                function obj:Get() return color end
                function obj:Set(c, fire)
                    h, s, v = c:ToHSV()
                    Apply(fire ~= false)
                end
                Register(o.Flag, function(c) obj:Set(c, true) end)

                for _, col in ipairs(presets) do
                    local sw = New("TextButton", {Size = UDim2.fromOffset(18, 18), BackgroundColor3 = col, Text = "", AutoButtonColor = false}, presetRow)
                    sw:SetAttribute("NoRecolor", true)
                    Corner(sw, 9)
                    Stroke(sw, Theme.Text, 1, 0.5)
                    sw.MouseButton1Click:Connect(function() obj:Set(col, true) end)
                end

                local active
                local function Update(input)
                    local p = PointerPos(input)
                    if active == "sv" then
                        local fy = math.clamp((p.Y - svBox.AbsolutePosition.Y) / svBox.AbsoluteSize.Y, 0, 1)
                        local row = RowAt(fy)
                        s = math.clamp((p.X - row.AbsolutePosition.X) / math.max(row.AbsoluteSize.X, 1), 0, 1)
                        v = 1 - fy
                    elseif active == "hue" then
                        h = math.clamp((p.X - hueBar.AbsolutePosition.X) / hueBar.AbsoluteSize.X, 0, 1)
                    end
                    Apply(true)
                end
                local releasePickSink
                local function Begin(which, input)
                    if IsPress(input) then
                        Click()
                        active = which
                        if releasePickSink then releasePickSink() end
                        releasePickSink = SinkBegin()
                        Page.ScrollingEnabled = false
                        Update(input)
                    end
                end
                svBox.InputBegan:Connect(function(i) Begin("sv", i) end)
                hueBar.InputBegan:Connect(function(i) Begin("hue", i) end)
                Connect(UserInputService.InputChanged, function(input)
                    if active and IsMove(input) then Update(input) end
                end)
                Connect(UserInputService.InputEnded, function(input)
                    if active and IsPress(input) then
                        active = nil
                        if releasePickSink then releasePickSink() releasePickSink = nil end
                        Page.ScrollingEnabled = true
                    end
                end)
                Connect(RunService.Heartbeat, function()
                    if wrap.AbsoluteSize.Y < 4 or not Main.Visible or not ScrollL.Visible then return end
                    local right = FS and Fx.IsRight(wrap)
                    local sc = Hex.GetScale()
                    Fx.FitRow(header, right, sc)
                    if wrap.AbsoluteSize.Y <= 30 * sc then return end
                    for _, st in ipairs(strips) do Fx.FitRow(st.f, right, sc) end
                    Fx.FitRow(hueBar, right, sc)
                    Fx.FitRow(presetRow, right, sc)
                    local row = RowAt(1 - v)
                    svCursor.Position = UDim2.fromOffset(
                        (row.AbsolutePosition.X - svBox.AbsolutePosition.X + s * row.AbsoluteSize.X) / sc, (1 - v) * SV_H)
                end)
                header.MouseButton1Click:Connect(function()
                    open = not open
                    Tween(wrap, {Size = UDim2.new(1, 0, 0, open and fullH or 26)}, 0.22)
                end)
                return Finish(wrap, obj)
            end

            function E:CreateProgressBar(o)
                o = N(o)
                local pct = math.clamp(o.Default or o.Value or 0, 0, 100)
                local row = Wrap(36)
                Txt({Size = UDim2.new(0.7, 0, 0, 18), Text = o.Name or "Progress", TextSize = 12}, row)
                local pLbl = Txt({Size = UDim2.new(0.3, 0, 0, 18), Position = UDim2.fromScale(0.7, 0), Text = math.floor(pct + 0.5) .. "%", Font = Fonts.Bold, TextSize = 11, TextColor3 = Theme.Muted, TextXAlignment = Enum.TextXAlignment.Right}, row)
                local bg = New("Frame", {Size = UDim2.new(1, 0, 0, 6), Position = UDim2.fromOffset(0, 24), BackgroundColor3 = Theme.InputBg}, row)
                Corner(bg, 3)
                local fill = New("Frame", {Size = UDim2.new(pct / 100, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1)}, bg)
                Corner(fill, 3)
                AccentGradient(fill, 0)
                local numVal = New("NumberValue", {Value = pct}, row)
                numVal.Changed:Connect(function(x) pLbl.Text = math.floor(x + 0.5) .. "%" end)
                local obj = {}
                function obj:Set(nv)
                    pct = math.clamp(nv, 0, 100)
                    SetFlag(o.Flag, pct)
                    Tween(fill, {Size = UDim2.new(pct / 100, 0, 1, 0)}, 0.3)
                    Tween(numVal, {Value = pct}, 0.3)
                end
                function obj:Get() return pct end
                return Finish(row, obj)
            end

            for _, base in ipairs({"Toggle", "Slider", "Input", "Dropdown", "Keybind", "Colorpicker", "ProgressBar", "Button", "Paragraph", "Divider", "Space", "Label"}) do E[base] = E["Create" .. base] end
            return E
        end

        local secCount, current = 0, nil
        local function NewSection(title, side)
            if side == nil then side = (secCount % 2 == 0) and "Left" or "Right" end
            secCount += 1
            local col
            if colCount == 1 then
                col = Mid -- centered hex panel
            elseif tostring(side):lower() == "right" then
                col = Right
            else
                col = Left
            end
            local box = New("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Theme.Card, BackgroundTransparency = FS and 1 or 0, BorderSizePixel = 0}, col)
            if not FS then
                Corner(box, 4)
                Stroke(box, Theme.Stroke, 1, 0.1)
            end
            New("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder}, box)

            local head, chev
            local hasTitle = title ~= nil and title ~= ""
            if hasTitle then
                head = New("TextButton", {Size = UDim2.new(1, 0, 0, FS and 34 or 28), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = 1}, box)
                local mk = New("Frame", {Size = FS and UDim2.fromOffset(4, 16) or UDim2.fromOffset(2, 10), Position = FS and UDim2.new(0, 0, 0.5, -8) or UDim2.new(0, 10, 0.5, -5), BackgroundColor3 = Theme.Purple, BorderSizePixel = 0}, head)
                Accent(mk, "BackgroundColor3", "Purple")
                Txt({Size = UDim2.new(1, -44, 1, 0), Position = UDim2.fromOffset(FS and 14 or 20, 0), Text = string.upper(title), Font = Fonts.Bold, TextColor3 = Theme.Text, TextSize = FS and 14 or 12, TextTruncate = Enum.TextTruncate.AtEnd}, head)
                local ul = New("Frame", {Size = UDim2.new(1, FS and 0 or -20, 0, FS and 2 or 1), Position = UDim2.new(0, FS and 0 or 10, 1, FS and -2 or -1), BackgroundColor3 = FS and Theme.Purple or Theme.Stroke, BackgroundTransparency = FS and 0 or 0.25, BorderSizePixel = 0}, head)
                if FS then
                    Accent(ul, "BackgroundColor3", "Purple")
                    New("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.6, 0.7), NumberSequenceKeypoint.new(1, 1)})}, ul)
                end
                chev = MakeIcon(head, "chevron-down", 14, Theme.Muted, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0)}, "▾")
            end
            local content = New("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 2}, box)
            content:SetAttribute("SecContent", true)
            New("UIPadding", {PaddingLeft = UDim.new(0, FS and 2 or 10), PaddingRight = UDim.new(0, FS and 2 or 10), PaddingTop = UDim.new(0, hasTitle and 8 or 10), PaddingBottom = UDim.new(0, 10)}, content)
            New("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, content)
            AutoOrder(content)

            if head then
                local tint = New("Frame", {Size = UDim2.new(1, 0, 1, -4), BackgroundColor3 = Theme.Purple, BorderSizePixel = 0, ZIndex = 0}, head)
                Corner(tint, 6)
                Accent(tint, "BackgroundColor3", "Purple")
                New("UIGradient", {Transparency = NumberSequence.new(0.78, 1)}, tint)

                local openSec, token = true, 0
                local lay = content:FindFirstChildOfClass("UIListLayout")
                local padding = content:FindFirstChildOfClass("UIPadding")
                head.MouseButton1Click:Connect(function()
                    openSec = not openSec
                    token += 1
                    local mine = token
                    local scale = Hex.GetScale()
                    local now = content.Visible and content.AbsoluteSize.Y / scale or 0
                    local full = lay.AbsoluteContentSize.Y / scale + padding.PaddingTop.Offset + padding.PaddingBottom.Offset
                    content.AutomaticSize = Enum.AutomaticSize.None
                    content.ClipsDescendants = true
                    content.Size = UDim2.new(1, 0, 0, now)
                    content.Visible = true
                    content:SetAttribute("Collapsed", not openSec)
                    Tween(content, {Size = UDim2.new(1, 0, 0, openSec and full or 0)}, openSec and 0.32 or 0.24,
                        Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                    if chev then Tween(chev, {Rotation = openSec and 0 or -90}, 0.24) end
                    task.delay(openSec and 0.33 or 0.25, function()
                        if mine ~= token or not content.Parent then return end
                        if openSec then
                            content.ClipsDescendants = false
                            content.Size = UDim2.new(1, 0, 0, 0)
                            content.AutomaticSize = Enum.AutomaticSize.Y
                        else
                            content.Visible = false
                        end
                    end)
                end)
            end

            local sec = Elements(content)
            sec.Frame = box
            current = sec
            return sec
        end

        local Tab = {}
        function Tab:Select() Select() end
        function Tab:CreateSection(title, side) return NewSection(title, side) end
        function Tab:Section(o, side)
            if type(o) == "table" then return NewSection(o.Title or o.Name, o.Side or side) end
            return NewSection(o, side)
        end
        function Tab:SetColumns(n)
            entry.Columns = (n == 1) and 1 or 2
            colCount = entry.Columns
            if entry.Selected then
                local single = entry.Columns == 1
                for _, sf in ipairs(Scrolls) do sf.Visible = false end
                local show = single and {ScrollM} or {ScrollL, ScrollR}
                for _, sf in ipairs(show) do sf.Visible = true end
                if Hex.SetSingleColumn then Hex.SetSingleColumn(single) end
                if not single then
                    Hex.SetOpen("Left", true)
                    Hex.SetOpen("Right", true)
                end
            end
        end
        for _, base in ipairs({"Toggle", "Slider", "Input", "Dropdown", "Keybind", "Colorpicker", "ProgressBar", "Button", "Paragraph", "Divider", "Space", "Label"}) do
            local fn = function(_, ...)
                local s = current or NewSection(nil, "Left")
                return s["Create" .. base](s, ...)
            end
            Tab[base] = fn
            Tab["Create" .. base] = fn
        end
        return Tab
    end

    function Win:Tab(o, icon, tabOpts)
        if type(o) == "table" then
            local to = tabOpts or {}
            if o.Columns ~= nil then to = {Columns = o.Columns} end
            return Win:CreateTab(o.Title or o.Name or "Tab", o.Icon, to)
        end
        return Win:CreateTab(o, icon, tabOpts)
    end
    function Win:Category(o)
        return Win:CreateCategory(type(o) == "table" and (o.Title or o.Name) or o)
    end
    function Win:SelectTab(i)
        local t = Tabs[i]
        if t and t.Select then t.Select() end
    end
    function Win:Dialog(o) CrystalUI:Dialog(o) end
    function Win:SetTheme(t)
        if type(t) == "string" then return CrystalUI:SetThemePreset(t) end
        CrystalUI:SetTheme(t)
    end

    local folderName = (tostring(opts.ConfigFolder or opts.Title or "Default"):gsub('[\\/:*?"<>|]', ""))
    local ConfigDir = "CrystalUI/" .. folderName

    local function CleanName(n)
        n = tostring(n or ""):gsub('[\\/:*?"<>|]', "")
        return n ~= "" and n or nil
    end

    local function Serialize()
        local out = {}
        for flag, value in pairs(Win.Flags) do out[flag] = EncodeValue(value) end
        for flag, value in pairs(PendingCfg) do out[flag] = value end
        return HttpService:JSONEncode(out)
    end

    function Win:SaveConfig(name)
        name = CleanName(name)
        if not name then return false, "Invalid name" end
        local ok, json = pcall(Serialize)
        if not ok then return false, tostring(json) end
        if HasFS() then
            local wok, err = pcall(function()
                if not isfolder("CrystalUI") then makefolder("CrystalUI") end
                if not isfolder(ConfigDir) then makefolder(ConfigDir) end
                writefile(ConfigDir .. "/" .. name .. ".json", json)
            end)
            if not wok then return false, tostring(err) end
        else
            MemoryConfigs[name] = json
        end
        return true
    end

    function Win:LoadConfig(name)
        name = CleanName(name)
        if not name then return false, "Invalid name" end
        local raw
        if HasFS() then
            local path = ConfigDir .. "/" .. name .. ".json"
            local rok, res = pcall(function() return isfile(path) and readfile(path) or nil end)
            raw = rok and res or nil
        else
            raw = MemoryConfigs[name]
        end
        if not raw then return false, "Config not found" end
        local dok, decoded = pcall(function() return HttpService:JSONDecode(raw) end)
        if not dok or type(decoded) ~= "table" then return false, "Corrupted config" end
        Loading += 1
        for flag, value in pairs(decoded) do
            local setter = Setters[flag]
            if setter then
                pcall(setter, DecodeValue(value))
            else
                PendingCfg[flag] = value
            end
        end
        task.delay(0.3, function() Loading = math.max(0, Loading - 1) end)
        return true
    end

    function Win:DeleteConfig(name)
        name = CleanName(name)
        if not name then return false end
        if HasFS() then
            local path = ConfigDir .. "/" .. name .. ".json"
            pcall(function() if isfile(path) and delfile then delfile(path) end end)
        else
            MemoryConfigs[name] = nil
        end
        return true
    end

    function Win:ListConfigs()
        local names = {}
        if HasFS() then
            pcall(function()
                if isfolder(ConfigDir) then
                    for _, path in ipairs(listfiles(ConfigDir)) do
                        local n = path:match("([^/\\]+)%.json$")
                        if n then names[#names + 1] = n end
                    end
                end
            end)
        else
            for n in pairs(MemoryConfigs) do names[#names + 1] = n end
        end
        table.sort(names)
        return names
    end

    local settingsTab
    -- ===== Nametag: shows hub icon + hub name above other players using the same hub =====
    -- Detection does NOT use chat. Two channels:
    --   1) Animation beacon on your character (replicates to others; we scan their Animator)
    --   2) Optional HTTP presence (opts.PresenceUrl) keyed by PlaceId + JobId + hub id
    local NT = {Show = opts.Nametag ~= false, Self = opts.MyNametag ~= false, Tagged = {}, Gui = {}, Tracks = {}}
    local function NtDrop(plr)
        NT.Tagged[plr] = nil
        local g = NT.Gui[plr]
        if g then pcall(function() g:Destroy() end) NT.Gui[plr] = nil end
    end
    Connect(Players.PlayerRemoving, function(p) NtDrop(p) end)

    local ntHubId = tostring(opts.NametagId or opts.Title or "CrystalUI")
    local ntHash = 5381
    for i = 1, #ntHubId do ntHash = (ntHash * 33 + ntHubId:byte(i)) % 1048576 end
    -- stable rare-ish animation id derived from hub id (valid R15 idle family, low chance of random clash)
    local NT_ANIM_POOL = {
        "rbxassetid://507766388", "rbxassetid://507766666", "rbxassetid://507770239",
        "rbxassetid://507770677", "rbxassetid://507771019", "rbxassetid://507771355",
    }
    local NT_ANIM_ID = opts.NametagAnimId or NT_ANIM_POOL[(ntHash % #NT_ANIM_POOL) + 1]
    local NT_ANIM_NAME = "CrystalBeacon_" .. tostring(ntHash)
    local NT_ATTR = "CrystalUI_" .. tostring(ntHash)

    local function NtHttpRequest(method, url, body)
        local payload = {
            Url = url,
            Method = method or "GET",
            Headers = {["Content-Type"] = "application/json"},
            Body = body,
        }
        local req = (syn and syn.request) or (http and http.request) or http_request or request
        if type(req) == "function" then
            local ok, res = pcall(req, payload)
            if ok and type(res) == "table" then return res.Body, res.StatusCode end
            return nil
        end
        if method == "GET" then
            local ok, res = pcall(function() return HttpService:GetAsync(url) end)
            if ok then return res, 200 end
        else
            local ok, res = pcall(function()
                return HttpService:RequestAsync({
                    Url = url, Method = method,
                    Headers = payload.Headers, Body = body,
                })
            end)
            if ok and type(res) == "table" then return res.Body, res.StatusCode end
        end
        return nil
    end

    -- play an almost-invisible looped animation on our character as a live beacon
    local function NtStartBeacon(char)
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        local animator = hum:FindFirstChildOfClass("Animator")
        if not animator then
            animator = Instance.new("Animator")
            animator.Parent = hum
        end
        -- stop previous beacon on this character
        for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
            if tr.Name == NT_ANIM_NAME or (tr.Animation and tr.Animation.Name == NT_ANIM_NAME) then
                pcall(function() tr:Stop(0) end)
            end
        end
        local anim = Instance.new("Animation")
        anim.Name = NT_ANIM_NAME
        anim.AnimationId = NT_ANIM_ID
        local ok, track = pcall(function() return animator:LoadAnimation(anim) end)
        if not ok or not track then return end
        track.Name = NT_ANIM_NAME
        track.Looped = true
        track.Priority = Enum.AnimationPriority.Core
        pcall(function()
            track:Play(0.15, 0.001, 0.01) -- near-zero weight & speed: invisible but replicates
            track:AdjustWeight(0.001, 0)
            track:AdjustSpeed(0.01)
        end)
        NT.Tracks[char] = track
        -- local attribute for same-client / debug (does not need to replicate)
        pcall(function() char:SetAttribute(NT_ATTR, true) end)
        pcall(function() hum:SetAttribute(NT_ATTR, true) end)
    end

    local function NtStopBeacon(char)
        local track = char and NT.Tracks[char]
        if track then pcall(function() track:Stop(0) end) NT.Tracks[char] = nil end
        if char then
            pcall(function() char:SetAttribute(NT_ATTR, nil) end)
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then pcall(function() hum:SetAttribute(NT_ATTR, nil) end) end
        end
    end

    local function NtHasBeacon(plr)
        if not plr or plr == localPlayer then return false end
        local char = plr.Character
        if not char then return false end
        if char:GetAttribute(NT_ATTR) == true then return true end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum and hum:GetAttribute(NT_ATTR) == true then return true end
        local animator = hum and hum:FindFirstChildOfClass("Animator")
        if not animator then return false end
        for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
            if tr.Name == NT_ANIM_NAME then return true end
            local a = tr.Animation
            if not a or a.AnimationId ~= NT_ANIM_ID then continue end
            -- name replicates on some clients; otherwise match Core + near-zero weight/speed beacon profile
            if a.Name == NT_ANIM_NAME then return true end
            local pri = tr.Priority
            local weight = tonumber(tr.WeightCurrent) or tonumber(tr.WeightTarget) or 1
            local speed = tonumber(tr.Speed) or 1
            if tr.Looped and pri == Enum.AnimationPriority.Core and weight <= 0.05 and speed <= 0.05 then
                return true
            end
        end
        return false
    end

    -- optional HTTP presence for games where animation tracks don't replicate cleanly
    local presenceUrl = type(opts.PresenceUrl) == "string" and opts.PresenceUrl ~= "" and opts.PresenceUrl or nil
    local function NtPresenceKey()
        return tostring(game.PlaceId) .. ":" .. tostring(game.JobId) .. ":" .. tostring(ntHash)
    end
    local function NtPresencePulse()
        if not presenceUrl or destroyed or not localPlayer then return end
        local url = presenceUrl:gsub("/$", "") .. "/p/" .. HttpService:UrlEncode(NtPresenceKey())
        local body = HttpService:JSONEncode({
            userId = localPlayer.UserId,
            name = localPlayer.DisplayName or localPlayer.Name,
            t = os.time(),
            on = true,
        })
        task.spawn(function()
            NtHttpRequest("POST", url, body)
            local raw = NtHttpRequest("GET", url)
            if type(raw) ~= "string" or raw == "" then return end
            local ok, data = pcall(function() return HttpService:JSONDecode(raw) end)
            if not ok or type(data) ~= "table" then return end
            local list = data.users or data
            if type(list) ~= "table" then return end
            local now = os.time()
            for _, row in pairs(list) do
                if type(row) == "table" and tonumber(row.userId) and row.on ~= false then
                    local age = now - (tonumber(row.t) or now)
                    if age <= 90 then
                        local plr = Players:GetPlayerByUserId(tonumber(row.userId))
                        if plr and plr ~= localPlayer then NT.Tagged[plr] = true end
                    end
                end
            end
        end)
    end
    local function NtPresenceOff()
        if not presenceUrl or not localPlayer then return end
        local url = presenceUrl:gsub("/$", "") .. "/p/" .. HttpService:UrlEncode(NtPresenceKey())
        local body = HttpService:JSONEncode({userId = localPlayer.UserId, on = false, t = os.time()})
        task.spawn(NtHttpRequest, "POST", url, body)
    end

    local function NtBindChar(plr, char)
        if plr ~= localPlayer or not char then return end
        task.defer(function()
            if destroyed or char.Parent == nil then return end
            NtStartBeacon(char)
        end)
        local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 5)
        if hum then
            Connect(hum.Died, function() NtStopBeacon(char) end)
        end
    end
    if localPlayer then
        if localPlayer.Character then NtBindChar(localPlayer, localPlayer.Character) end
        Connect(localPlayer.CharacterAdded, function(char) NtBindChar(localPlayer, char) end)
    end

    -- scan other players for the beacon (no chat involved)
    task.spawn(function()
        while not destroyed do
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= localPlayer then
                    if NtHasBeacon(plr) then
                        NT.Tagged[plr] = true
                    end
                end
            end
            if presenceUrl then NtPresencePulse() end
            task.wait(1.25)
        end
    end)
    if presenceUrl then
        task.delay(1.5, NtPresencePulse)
    end

    local function NtMake(plr)
        local ch = plr.Character
        local head = ch and ch:FindFirstChild("Head")
        if not head then return end
        local g = NT.Gui[plr]
        if g and g.Parent and g.Adornee == head then return end
        if g then pcall(function() g:Destroy() end) end
        g = New("BillboardGui", {
            Name = "CrystalNametag", Adornee = head, AlwaysOnTop = true, Size = UDim2.fromOffset(220, 30),
            StudsOffset = Vector3.new(0, 2.7, 0), LightInfluence = 0, ResetOnSpawn = false,
        }, GuiParent)
        local pill = New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(0, 26),
            AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.35, BorderSizePixel = 0,
        }, g)
        Corner(pill, 13)
        Stroke(pill, Theme.Purple, 1, 0.35)
        New("UIPadding", {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 12)}, pill)
        New("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, pill)
        MakeIcon(pill, opts.Icon or "gem", 16, Color3.new(1, 1, 1), {LayoutOrder = 1}, "*")
        Txt({Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, Text = (plr == localPlayer) and tostring(opts.NametagText or opts.Title or "Crystal UI") or plr.DisplayName, Font = Fonts.Bold, TextSize = 13, TextColor3 = Color3.new(1, 1, 1), LayoutOrder = 2}, pill)
        NT.Gui[plr] = g
    end

    task.spawn(function()
        while not destroyed do
            for plr in pairs(NT.Tagged) do
                if plr.Parent then
                    if NT.Show then
                        local ok = pcall(NtMake, plr)
                        if not ok then NT.Gui[plr] = nil end
                    elseif NT.Gui[plr] then
                        pcall(function() NT.Gui[plr]:Destroy() end)
                        NT.Gui[plr] = nil
                    end
                else
                    NtDrop(plr)
                end
            end
            -- your own tag (only you can see it)
            if localPlayer then
                if NT.Self then
                    local ok = pcall(NtMake, localPlayer)
                    if not ok then NT.Gui[localPlayer] = nil end
                elseif NT.Gui[localPlayer] then
                    pcall(function() NT.Gui[localPlayer]:Destroy() end)
                    NT.Gui[localPlayer] = nil
                end
            end
            task.wait(1)
        end
    end)

    local function NtCleanup()
        if localPlayer and localPlayer.Character then NtStopBeacon(localPlayer.Character) end
        for char in pairs(NT.Tracks) do NtStopBeacon(char) end
        NtPresenceOff()
        for p in pairs(NT.Gui) do NtDrop(p) end
    end
    table.insert(Connections, {Disconnect = NtCleanup})
    local baseDestroy = Win.Destroy
    function Win:Destroy()
        NtCleanup()
        baseDestroy(Win)
    end

    function Win:SetNametag(show, mine)
        if show ~= nil then
            NT.Show = show and true or false
            if not NT.Show then
                for p, g in pairs(NT.Gui) do
                    if p ~= localPlayer then pcall(function() g:Destroy() end) NT.Gui[p] = nil end
                end
            end
        end
        if mine ~= nil then
            NT.Self = mine and true or false
            if not NT.Self and NT.Gui[localPlayer] then
                pcall(function() NT.Gui[localPlayer]:Destroy() end)
                NT.Gui[localPlayer] = nil
            end
        end
    end
    function Win:RegisterNametagUser(plr) if plr and plr ~= localPlayer then NT.Tagged[plr] = true end end
    function Win:GetNametagUsers()
        local out = {}
        for p in pairs(NT.Tagged) do if p.Parent then out[#out + 1] = p end end
        return out
    end

    function Win:SetPerformance(key, value)
        if Perf[key] == nil then return false end
        Perf[key] = value and true or false
        return true
    end
    function Win:GetPerformance() return table.clone(Perf) end

    function Win:AddSettingsTab(name, tabOpts)
        if settingsTab then return settingsTab end
        local tab = Win:CreateTab(name or "Settings", "settings", tabOpts)
        settingsTab = tab

        tab:CreateSection("Config", "Left")
        if not HasFS() then
            tab:CreateParagraph({Title = "Memory mode", Content = "This executor has no file system support - configs stay in memory until the game closes."})
        end
        local OnNameChanged
        local nameInput = tab:CreateInput({Name = "Config name", Default = "default", Placeholder = "my_config",
            Callback = function(v) if OnNameChanged then OnNameChanged(v) end end})
        local dd = tab:CreateDropdown({
            Name = "Saved configs",
            Options = Win:ListConfigs(),
            Callback = function(item) if item then nameInput:Set(item) if OnNameChanged then OnNameChanged(item) end end end,
        })
        local function Refresh() dd:Refresh(Win:ListConfigs()) end

        tab:CreateButton({Name = "Save Config", Icon = "save", Callback = function()
            local ok, err = Win:SaveConfig(nameInput:Get())
            Refresh()
            CrystalUI:Notify({Title = ok and "Config Saved" or "Save Failed", Content = ok and ("Saved '" .. nameInput:Get() .. "'") or tostring(err), Type = ok and "success" or "error", Duration = 2.5})
        end})
        tab:CreateButton({Name = "Load Config", Secondary = true, Callback = function()
            local ok, err = Win:LoadConfig(nameInput:Get())
            CrystalUI:Notify({Title = ok and "Config Loaded" or "Load Failed", Content = ok and "Applied saved settings." or tostring(err), Type = ok and "success" or "error", Duration = 2.5})
        end})
        tab:CreateButton({Name = "Delete Config", Secondary = true, Icon = "trash-2", Callback = function()
            CrystalUI:Dialog({
                Title = "Delete config?",
                Content = "Delete '" .. tostring(nameInput:Get()) .. "'?",
                ConfirmText = "Delete", Danger = true,
                OnConfirm = function()
                    Win:DeleteConfig(nameInput:Get())
                    Refresh()
                    CrystalUI:Notify({Title = "Deleted", Content = "Config removed.", Type = "warning", Duration = 2.5})
                end,
            })
        end})
        tab:CreateButton({Name = "Refresh List", Secondary = true, Icon = "refresh-cw", Callback = Refresh})
        local metaPath = "CrystalUI/" .. folderName .. "_auto.json"
        local meta = {autoLoad = false, autoSave = false, name = "default"}
        if HasFS() then
            pcall(function()
                if isfile(metaPath) then
                    local d = HttpService:JSONDecode(readfile(metaPath))
                    if type(d) == "table" then for k, v in pairs(d) do meta[k] = v end end
                end
            end)
        end
        local function SaveMeta()
            if not HasFS() then return end
            pcall(function()
                if not isfolder("CrystalUI") then makefolder("CrystalUI") end
                writefile(metaPath, HttpService:JSONEncode(meta))
            end)
        end
        local saveQueued = false
        local function SetAutoSave(on, silent)
            meta.autoSave = on and true or false
            meta.name = CleanName(nameInput:Get()) or meta.name
            SaveMeta()
            AutoSaveHook = on and function()
                if Loading > 0 or saveQueued then return end
                saveQueued = true
                task.delay(0.1, function()
                    saveQueued = false
                    if destroyed or not meta.autoSave or Loading > 0 then return end
                    Win:SaveConfig(CleanName(nameInput:Get()) or meta.name)
                end)
            end or nil
            if on and AutoSaveHook and not silent then AutoSaveHook() end
        end
        OnNameChanged = function(v)
            local n = CleanName(v)
            if not n then return end
            meta.name = n
            SaveMeta()
            if AutoSaveHook then AutoSaveHook() end
        end
        tab:CreateToggle({Name = "Auto Load Save", Desc = "Load the saved config automatically on start", Default = meta.autoLoad, Callback = function(v)
            meta.autoLoad = v
            meta.name = CleanName(nameInput:Get()) or meta.name
            SaveMeta()
        end})
        tab:CreateToggle({Name = "Auto Save Config", Desc = "Save automatically whenever a value changes", Default = meta.autoSave, Callback = SetAutoSave})
        if meta.autoLoad then
            Loading += 1
            Win:Busy(true)
            nameInput:Set(meta.name)
            task.delay(0.8, function()
                if destroyed then return end
                local ok = Win:LoadConfig(meta.name)
                task.delay(1, function()
                    Loading = math.max(0, Loading - 1)
                    Win:Busy(false)
                    if meta.autoSave and AutoSaveHook then AutoSaveHook() end
                end)
                if ok then CrystalUI:Notify({Title = "Auto Load", Content = "Loaded '" .. meta.name .. "'", Duration = 2.5}) end
            end)
        end
        if meta.autoSave then
            if not meta.autoLoad then nameInput:Set(meta.name) end
            SetAutoSave(true, true)
        end

        tab:CreateSection("Theme", "Right")
        tab:CreateDropdown({
            Name = "Theme",
            Options = CrystalUI.ThemeNames,
            Default = CrystalUI.CurrentTheme,
            Callback = function(item)
                if item and item ~= CrystalUI.CurrentTheme then
                    CrystalUI:SetThemePreset(item)
                    CrystalUI:Notify({Title = "Theme Updated", Content = "Applied " .. item, Duration = 2})
                end
            end,
        })
        tab:CreateSection("Nametag", "Right")
        tab:CreateToggle({Name = "My Nametag", Desc = "Show or hide your own nametag (only you see it)", Default = NT.Self, Flag = "CrystalNametagSelf",
            Callback = function(v) Win:SetNametag(nil, v) end})
        tab:CreateToggle({Name = "Other Nametag", Desc = "See nametags above other users of this script", Default = NT.Show, Flag = "CrystalNametagShow",
            Callback = function(v) Win:SetNametag(v) end})

        tab:CreateSection("Performance", "Right")
        local perfToggles, perfBusy = {}, false
        tab:CreateToggle({Name = "Performance Mode", Desc = "Turn off every heavy effect at once", Default = false, Flag = "CrystalPerfMode",
            Callback = function(v)
                perfBusy = true
                for _, t in ipairs(perfToggles) do t:Set(not v) end
                perfBusy = false
            end})
        for _, it in ipairs({
            {"Borders", "Animated Borders", "Flowing rainbow glow on the edge lines"},
            {"Ticks", "Edge Ticks", "Moving dashes along the panel edges"},
            {"Particles", "Floating Particles", "Drifting dots behind the hub"},
            {"PillPulse", "Pill Pulse", "Pulsing dot on the hub pill"},
            {"Rainbow", "Rainbow Theme Animation", "Live color cycling of the Rainbow theme"},
            {"Animations", "UI Animations", "Off = every transition is instant"},
            {"InfoLive", "Live Info Stats", "Refresh the info page 4x per second (off = 1x)"},
        }) do
            local key = it[1]
            perfToggles[#perfToggles + 1] = tab:CreateToggle({Name = it[2], Desc = it[3], Default = Perf[key], Flag = "CrystalPerf" .. key,
                Callback = function(v) Perf[key] = v and true or false end})
        end
        return tab
    end
    Win.AddConfigsTab = Win.AddSettingsTab
    Win.AddThemesTab = Win.AddSettingsTab

    return Win
end

return CrystalUI
