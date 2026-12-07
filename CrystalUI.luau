--// Crystal UI Library v4.0 (WindUI-style API) | Themes: Purple (default) • Dark • Dark Blue • Rainbow
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TextService = game:GetService("TextService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local ContextActionService = game:GetService("ContextActionService")

local CrystalUI = {}
CrystalUI.__index = CrystalUI
CrystalUI.Version = "4.0"

--==================================================================
-- Font (ค่าเริ่มต้น = Fredoka ตัวอ้วนมน แบบในภาพตัวอย่าง)
-- ใช้: CreateWindow({Font = "Fredoka"})  หรือ CrystalUI:SetFont("Mix") ก่อนสร้างหน้าต่าง
--   Fredoka = Fredoka One ทั้งหมด | Mix = หัวข้อ Fredoka + เนื้อหา Nunito | Gotham = แบบเดิม
--==================================================================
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

--==================================================================
-- Theme (สเลทเข้มแบบ Maru Hub, Purple/Pink = สี accent ที่เปลี่ยนสดได้)
--==================================================================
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
CrystalUI.ThemeNames = {"Purple", "Dark", "Dark Blue", "Rainbow"}
CrystalUI.CurrentTheme = "Purple" -- ค่าเริ่มต้น

local ToggleGreen = Color3.fromRGB(34, 197, 94)
local Theme = {Danger = Color3.fromRGB(239, 68, 68)}
for k, v in pairs(Presets.Purple) do Theme[k] = v end
CrystalUI.Theme = Theme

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

-- เปลี่ยนสีทุก element ที่ใช้สีเก่าของธีม ให้เป็นสีใหม่ (ทั้งหน้าต่าง ไม่ใช่แค่ accent)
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

--==================================================================
-- Helpers
--==================================================================
local function Connect(signal, fn)
    local c = signal:Connect(fn)
    table.insert(Connections, c)
    return c
end

local function New(class, props, parent)
    local inst = Instance.new(class)
    for k, v in pairs(props or {}) do inst[k] = v end
    if parent then inst.Parent = parent end
    return inst
end

local function Tween(obj, props, t, style, dir)
    if not obj or not obj.Parent then return end
    local anim = TweenService:Create(obj, TweenInfo.new(t or 0.2, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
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

-- Sounds (Roblox built-in client sounds; override with opts.LoadSound / opts.DoneSound = id or "rbxassetid://..." , opts.Sound = false to mute)
CrystalUI.Sounds = {
    Load = "rbxasset://sounds/switch.wav",
    Done = "rbxasset://sounds/electronicpingshort.wav",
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

--==================================================================
-- Icons (Footagesus/Icons v2, มี fallback ถ้าโหลดไม่ได้)
--==================================================================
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

-- สร้างไอคอน: ใช้รูปจาก lib ถ้าได้, ไม่งั้นใช้ตัวอักษร fallback / สัญลักษณ์ที่ส่งมา
local function MakeIcon(parent, name, size, color, props, fallback)
    size = size or 18
    -- รองรับรูปที่อัปโหลดเอง: ใส่เป็นเลข id หรือ "rbxassetid://..."
    local nameStr = tostring(name or "")
    if nameStr:match("^%d+$") then nameStr = "rbxassetid://" .. nameStr end
    if nameStr:find("^rbxassetid://") then
        local img = New("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(size, size),
            Image = nameStr,
            ScaleType = Enum.ScaleType.Fit,
            ResampleMode = Enum.ResamplerMode.Pixelated, -- พิกเซลอาร์ตคมชัด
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

--==================================================================
-- Root GUI + Cleanup
--==================================================================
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
-- ให้ GUI เต็มจอจริง (ค่าเริ่มต้น CoreUISafe กันพื้นที่ปุ่ม Roblox ด้านบน/ซ้าย ทำให้ลากไม่ทั่วจอ)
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

--==================================================================
-- Draggable
--==================================================================
-- กันอินพุตทะลุไปโดนเกม/กล้อง ระหว่างลาก/กดค้างบน UI (กล้องจะได้ไม่หมุนตาม)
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
            -- ไม่จำกัดขอบ: หน้าต่างตามนิ้ว/เมาส์เสมอ จึงลากไปได้ทั่วจอ (รวมทับปุ่ม Roblox ด้านบน)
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

--==================================================================
-- Config encode / decode
--==================================================================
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

--==================================================================
-- Notifications (การ์ดเป็น CanvasGroup เพื่อให้มุมโค้งตัดเนื้อหาข้างในจริง)
--==================================================================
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

--==================================================================
-- Dialog
--==================================================================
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

--==================================================================
-- Window
--==================================================================
function CrystalUI:CreateWindow(opts)
    -- รองรับพารามิเตอร์แบบ WindUI: Title / Icon / Author / Folder / Theme
    opts = table.clone(opts or {})
    opts.Title = opts.Title or opts.Name
    if opts.SubTitle == nil then opts.SubTitle = opts.Author end
    opts.ConfigFolder = opts.ConfigFolder or opts.Folder
    if type(opts.Theme) == "string" and Presets[opts.Theme] then
        CrystalUI:SetThemePreset(opts.Theme)
    end
    if type(opts.Font) == "string" then CrystalUI:SetFont(opts.Font) end
    local Win = {Flags = {}}
    local Setters, Tabs, MemoryConfigs = {}, {}, {}
    local destroyed = false
    WindowCount += 1

    local AutoSaveHook
    local Loading = 0          -- >0 ระหว่างโหลด config (กันเซฟทับ)
    local PendingCfg = {}      -- ค่าที่โหลดมาแต่ element ยังไม่ถูกสร้าง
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

    local vp = ScreenSize()
    local req = opts.Size or UDim2.fromOffset(700, 440)
    local initW = math.min(req.X.Scale * vp.X + req.X.Offset, vp.X - 24)
    local initH = math.min(req.Y.Scale * vp.Y + req.Y.Offset, vp.Y - 24)
    local minW = math.min(opts.MinWidth or 420, initW)
    local minH = math.min(opts.MinHeight or 280, initH)
    local maxW, maxH = opts.MaxWidth or 1400, opts.MaxHeight or 900

    local function Limits()
        local v = ScreenSize()
        return math.max(minW, math.min(maxW, v.X - 16)), math.max(minH, math.min(maxH, v.Y - 16))
    end

    local maximized = false
    local restoreSize, restorePos

    -- ใช้ Frame ธรรมดาแทน CanvasGroup เพราะ CanvasGroup เรนเดอร์เป็นเท็กซ์เจอร์ ทำให้ตัวหนังสือเบลอ
    local function CenterPos(w, h)
        return UDim2.new(0.5, -math.floor(w / 2), 0.5, -math.floor(h / 2))
    end
    local StripSolid = Theme.Bg:Lerp(Theme.Sidebar, 0.8)

    local TOP_H, TAB_H, FOOT_H = 32, 50, 22   -- TAB_H = แถวของ Dock แท็บด้านล่าง

    local Main = New("Frame", {
        Name = "CrystalWindWindow",
        Size = UDim2.fromOffset(initW - 40, initH - 40),
        Position = CenterPos(initW - 40, initH - 40),
        BackgroundColor3 = Theme.Bg,
        BackgroundTransparency = 0.04,
        BorderSizePixel = 0,
        Active = true, -- กันคลิก/ลากทะลุหน้าต่างไปโดนเกม
    }, RootGui)
    Corner(Main, 6)
    local BgFx = New("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.3, BorderSizePixel = 0}, Main)
    BgFx:SetAttribute("NoRecolor", true)
    Corner(BgFx, 6)
    do
        local g = New("UIGradient", {Rotation = 90}, BgFx)
        Themed(g, function() g.Color = ColorSequence.new(Theme.Sidebar:Lerp(Theme.Purple, 0.06), Theme.Bg) end)
    end
    local mainStroke = Stroke(Main, Theme.Stroke, 1)
    -- ฝาเฟดสำหรับเปิด/พับหน้าต่าง (แทน GroupTransparency)
    local FadeCover = New("Frame", {
        Name = "Fade", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Theme.Bg,
        BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex = 60,
    }, Main)
    Corner(FadeCover, 6)
    -- วงเล็บมุมสไตล์ HUD (FiveM)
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
        Brackets(Main, 14, 2, 3, 70)
    end
    ------------------------------------------------------------------
    -- Loading UI (แสดงก่อนเปิดหน้าต่าง): ชื่อ Hub / % / แถบความคืบหน้า 0-100 / status
    -- ปิด: CreateWindow({Loading = false})
    -- ตั้งเอง: Win:SetLoading(40, "กำลังโหลดสคริปต์...") ... Win:SetLoading(100) หรือ Win:FinishLoading()
    -- ถ้าไม่เรียก SetLoading เลย จะวิ่งอัตโนมัติ: LoadingTime = วินาที (ค่าเริ่มต้น 2.5), LoadingSteps = {"ข้อความ", ...}
    -- LoadingTitle = ชื่อที่แสดง (ค่าเริ่มต้น = Title)
    ------------------------------------------------------------------
    local useLoading = opts.Loading ~= false
    local loadingActive = useLoading
    local LoadWrap, loadConn, loadFinishing = nil, nil, false
    local loadTarget, loadShown, loadManual = 0, 0, false
    local pctLbl, statusLbl, loadFill, loadScale

    -- ชิ้นส่วนที่ใช้เล่นแอนิเมชัน (ผูกค่าทีหลังเมื่อสร้างเสร็จ)
    local Fx = {Opening = false}
    local lastSizeU, lastPosU, lastRect
    local function MainRect()
        local ap, sz = Main.AbsolutePosition, Main.AbsoluteSize
        return ap.X + sz.X / 2, ap.Y + sz.Y / 2, sz.X, sz.Y
    end

    -- เปิด: เส้นแสงขยายจากกลาง → ขยายเป็นหน้าต่าง → หัว/เนื้อหา/Dock ไหลเข้าทีละชิ้น
    local function PlayOpen(sizeU, posU, cx, cy, w, h)
        if destroyed then return end
        Fx.Opening = true
        local w0 = math.max(60, w * 0.12)
        Main.ClipsDescendants = true
        Main.Size = UDim2.fromOffset(w0, 2)
        Main.Position = UDim2.fromOffset(cx - w0 / 2, cy - 1)
        FadeCover.BackgroundTransparency = 0
        FadeCover.Visible = true
        Main.Visible = true
        if Fx.Strip then Fx.Strip.Position = UDim2.fromOffset(0, -10) end
        if Fx.Container then Fx.Container.Position = UDim2.fromOffset(0, TOP_H + 14) end
        if Fx.Dock then Fx.Dock.Position = UDim2.new(0.5, 0, 0.5, 24) end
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
                if Fx.Strip then Tween(Fx.Strip, {Position = UDim2.new()}, 0.4, Enum.EasingStyle.Quint) end
            end)
            task.delay(0.22, function()
                if not destroyed and Fx.Container then Tween(Fx.Container, {Position = UDim2.fromOffset(0, TOP_H)}, 0.45, Enum.EasingStyle.Quint) end
            end)
            task.delay(0.32, function()
                if not destroyed and Fx.Dock then Tween(Fx.Dock, {Position = UDim2.fromScale(0.5, 0.5)}, 0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out) end
            end)
        end)
        task.delay(1.1, function()
            if destroyed then return end
            FadeCover.Visible = false
            Main.ClipsDescendants = false
            Fx.Opening = false
        end)
    end

    -- ปิด: Dock จม → ยุบเหลือเส้น → เส้นหด → หาย
    local function PlayClose(done)
        local cx, cy, w, h = MainRect()
        lastSizeU, lastPosU, lastRect = Main.Size, Main.Position, {cx, cy, w, h}
        Fx.Opening = true
        Main.ClipsDescendants = true
        FadeCover.BackgroundTransparency = 1
        FadeCover.Visible = true
        Tween(FadeCover, {BackgroundTransparency = 0}, 0.2)
        if Fx.Dock then Tween(Fx.Dock, {Position = UDim2.new(0.5, 0, 0.5, 24)}, 0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.In) end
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
            Name = "CrystalLoading", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(LW, 232), BackgroundColor3 = Theme.Bg, BorderSizePixel = 0, ZIndex = 200,
        }, RootGui)
        Corner(LoadWrap, 24)
        loadScale = New("UIScale", {Scale = 0.7}, LoadWrap)
        Stroke(LoadWrap, Theme.Stroke, 1, 0)
        Tween(loadScale, {Scale = 1}, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        if opts.Sound ~= false then PlaySfx(opts.LoadSound or CrystalUI.Sounds.Load, 0.5) end

        -- Glowing accent edges (top and bottom), like the reference card
        for _, top in ipairs({true, false}) do
            local edge = New("Frame", {
                AnchorPoint = Vector2.new(0.5, top and 0 or 1), Position = UDim2.new(0.5, 0, top and 0 or 1, 0),
                Size = UDim2.new(0.55, 0, 0, 2), BackgroundColor3 = Theme.Purple, BorderSizePixel = 0, ZIndex = 202,
            }, LoadWrap)
            local eg = New("UIGradient", {
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.1), NumberSequenceKeypoint.new(1, 1),
                }),
            }, edge)
            Accent(edge, "BackgroundColor3", "Purple")
        end

        -- Logo inside a ring (the ring has a spinning accent arc)
        local ringHolder = New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 22), Size = UDim2.fromOffset(78, 78),
            BackgroundTransparency = 1, ZIndex = 201,
        }, LoadWrap)
        local ringBase = New("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 201}, ringHolder)
        Corner(ringBase, 39)
        Stroke(ringBase, Theme.Stroke, 2, 0)
        local ringSpin = New("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 202}, ringHolder)
        Corner(ringSpin, 39)
        local spinStroke = New("UIStroke", {Color = Color3.new(1, 1, 1), Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, ringSpin)
        local spinGrad = New("UIGradient", {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.3, 0.15),
                NumberSequenceKeypoint.new(0.31, 1), NumberSequenceKeypoint.new(1, 1),
            }),
        }, spinStroke)
        Themed(spinGrad, function() spinGrad.Color = ColorSequence.new(Theme.Purple, Theme.Pink) end)
        MakeIcon(ringHolder, opts.Icon or "gem", 34, Color3.new(1, 1, 1), {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = 203}, "*")

        -- Hub title
        Txt({
            Size = UDim2.new(1, -32, 0, 30), Position = UDim2.fromOffset(16, 112),
            Text = string.upper(tostring(opts.LoadingTitle or opts.Title or "Crystal UI")),
            Font = Fonts.Bold, TextSize = 22, TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 201,
        }, LoadWrap)

        -- status
        statusLbl = Txt({
            Size = UDim2.new(1, -32, 0, 18), Position = UDim2.fromOffset(16, 146), Text = "Preparing...", Font = Fonts.Regular,
            TextSize = 12, TextColor3 = Theme.Muted, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 201,
        }, LoadWrap)

        -- slim progress bar + percent
        local track = New("Frame", {
            Size = UDim2.new(1, -56, 0, 4), Position = UDim2.fromOffset(28, 180), BackgroundColor3 = Theme.InputBg,
            BorderSizePixel = 0, ZIndex = 201,
        }, LoadWrap)
        Corner(track, 2)
        loadFill = New("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 202}, track)
        Corner(loadFill, 2)
        AccentGradient(loadFill, 0)
        pctLbl = Txt({
            Size = UDim2.new(1, 0, 0, 14), Position = UDim2.fromOffset(0, 192), Text = "0%", Font = Fonts.Medium, TextSize = 10,
            TextColor3 = Theme.Muted, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 201,
        }, LoadWrap)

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
            -- Loading ยุบหาย
            Tween(loadScale, {Scale = 0}, 0.38, Enum.EasingStyle.Back, Enum.EasingDirection.In)
            task.wait(0.4)
            if loadConn then loadConn:Disconnect() loadConn = nil end
            if LoadWrap then LoadWrap:Destroy() LoadWrap = nil end
            loadingActive = false
            if destroyed then return end
            -- แล้ว Crystal UI ค่อยๆ ยุบ/ขยายขึ้นมา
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

    ------------------------------------------------------------------
    -- Title bar: โลโก้ + ชื่อ + ชื่อรอง | ปุ่ม − □ × (พับ / ขยาย / ลบ UI)
    ------------------------------------------------------------------
    local Strip = New("Frame", {Size = UDim2.new(1, 0, 0, TOP_H), BackgroundColor3 = StripSolid, BorderSizePixel = 0, Active = true}, Main)
    Corner(Strip, 6)
    New("Frame", {Size = UDim2.new(1, 0, 0, 12), Position = UDim2.fromOffset(0, TOP_H - 12), BackgroundColor3 = StripSolid, BorderSizePixel = 0}, Strip)
    MakeDraggable(Strip, Main, function() return not maximized end)
    New("Frame", {Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = Theme.Stroke, BorderSizePixel = 0}, Strip)
    local stripSeg = New("Frame", {Size = UDim2.fromOffset(40, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = Theme.Purple, BorderSizePixel = 0, ZIndex = 3}, Strip)
    Accent(stripSeg, "BackgroundColor3", "Purple")

    local function Dot(i, icon, glyph)
        local d = New("TextButton", {
            Size = UDim2.fromOffset(22, 22), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8 - (i - 1) * 25, 0.5, 0),
            BackgroundColor3 = Theme.CardHover, BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
        }, Strip)
        Corner(d, 6)
        MakeIcon(d, icon, 14, Theme.Muted, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5)}, glyph)
        d.MouseEnter:Connect(function() Tween(d, {BackgroundTransparency = 0.3}, 0.12) end)
        d.MouseLeave:Connect(function() Tween(d, {BackgroundTransparency = 1}, 0.12) end)
        return d
    end
    local RedBtn = Dot(1, "x", "×")          -- ลบ UI
    local YellowBtn = Dot(2, "square", "□")  -- ขยาย/คืนขนาด
    local GreenBtn = Dot(3, "minus", "–")    -- พับ UI

    -- กลุ่มขวา: [แท็ก][🔍] | (ปุ่ม − □ ×) แท็กยาวตามข้อความและไม่ทับปุ่ม
    local RightGroup = New("Frame", {
        Size = UDim2.new(0, 0, 0, 22), AutomaticSize = Enum.AutomaticSize.X, AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -86, 0.5, 0), BackgroundTransparency = 1,
    }, Strip)
    New("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, RightGroup)
    if opts.Tag then
        local TagFrame = New("Frame", {Size = UDim2.fromOffset(0, 16), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Theme.CardHover, LayoutOrder = 1}, RightGroup)
        Corner(TagFrame, 4)
        Stroke(TagFrame, Theme.Stroke, 1)
        New("UIPadding", {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8)}, TagFrame)
        Txt({Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = tostring(opts.Tag), Font = Fonts.Bold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Center}, TagFrame)
    end
    local SearchBtn = New("TextButton", {Size = UDim2.fromOffset(22, 22), BackgroundColor3 = Theme.CardHover, BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = 2}, RightGroup)
    Corner(SearchBtn, 6)
    MakeIcon(SearchBtn, "search", 14, Theme.Muted, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5)}, "⌕")
    SearchBtn.MouseEnter:Connect(function() Tween(SearchBtn, {BackgroundTransparency = 0.3}, 0.12) end)
    SearchBtn.MouseLeave:Connect(function() Tween(SearchBtn, {BackgroundTransparency = 1}, 0.12) end)
    New("Frame", {Size = UDim2.fromOffset(1, 18), BackgroundColor3 = Theme.Stroke, BorderSizePixel = 0, LayoutOrder = 3}, RightGroup)
    -- ค้นหาทั้ง UI: พิมพ์คำ แล้วกดผลลัพธ์เพื่อไปที่แท็บนั้น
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
                    for _, d in ipairs(t.Page:GetDescendants()) do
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

    local logo = MakeIcon(Strip, opts.Icon or "gem", 20, Color3.new(1, 1, 1), {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 11, 0.5, 0)})
    if not logo then
        logo = New("Frame", {Size = UDim2.fromOffset(14, 14), Position = UDim2.new(0, 17, 0.5, -7), Rotation = 45, BackgroundColor3 = Color3.new(1, 1, 1)}, Strip)
        Corner(logo, 3)
        AccentGradient(logo, 45)
    end
    local TitleHolder = New("Frame", {Size = UDim2.new(1, -200, 1, 0), Position = UDim2.fromOffset(38, 0), BackgroundTransparency = 1, ClipsDescendants = true}, Strip)
    New("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, TitleHolder)
    local TitleLbl = Txt({Size = UDim2.new(0, 0, 0, 18), AutomaticSize = Enum.AutomaticSize.X, Text = string.upper(opts.Title or "Crystal UI"), Font = Fonts.Bold, TextSize = 13, LayoutOrder = 1}, TitleHolder)
    local SubLbl = Txt({Size = UDim2.new(0, 0, 0, 16), AutomaticSize = Enum.AutomaticSize.X, Text = opts.SubTitle or "", Font = Fonts.Regular, TextSize = 11, TextColor3 = Theme.Muted, LayoutOrder = 2}, TitleHolder)
    local function FitTitle() TitleHolder.Size = UDim2.new(1, -(44 + 92 + RightGroup.AbsoluteSize.X), 1, 0) end
    RightGroup:GetPropertyChangedSignal("AbsoluteSize"):Connect(FitTitle)
    FitTitle()
    function Win:SetTitle(t) TitleLbl.Text = tostring(t) end
    function Win:SetSubTitle(t) SubLbl.Text = tostring(t) end

    ------------------------------------------------------------------
    -- ปุ่มลอย Toggle UI (แสดงตลอด)
    ------------------------------------------------------------------
    -- แถบดำด้านบนสไตล์ Dynamic Island: [ไอคอน Hub] [ชื่อ Hub] [● เขียว=พร้อม / แดง=ยังไม่พร้อม]
    -- แตะ = เปิด/พับ UI | ลากย้ายได้ | opts.TogglePosition = UDim2 ตำแหน่งเริ่มต้น
    local Toggler = New("TextButton", {
        Name = "CrystalToggle", AnchorPoint = Vector2.new(0.5, 0),
        Position = opts.TogglePosition or UDim2.new(0.5, 0, 0, 6),
        Size = UDim2.fromOffset(0, 34), AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 100,
    }, RootGui)
    Toggler:SetAttribute("NoRecolor", true)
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

    -- สถานะ: แดง = ยังไม่พร้อม (กำลังโหลด) | เขียว = พร้อมใช้งาน
    local ready, readyHold = false, 0
    function Win:SetReady(v)
        ready = v and true or false
        local c = ready and READY_C or WAIT_C
        Tween(dot, {BackgroundColor3 = c}, 0.25)
        Tween(glow, {BackgroundColor3 = c}, 0.25)
    end
    function Win:IsReady() return ready end
    -- Win:Busy(true) ก่อนงานโหลดหนักๆ (แดง) แล้ว Win:Busy(false) เมื่อเสร็จ (เขียว) ซ้อนกันได้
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
            Tween(glow, {Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 0.92}, 0.9, Enum.EasingStyle.Sine)
            task.wait(0.9)
            Tween(glow, {Size = UDim2.fromOffset(11, 11), BackgroundTransparency = 0.65}, 0.9, Enum.EasingStyle.Sine)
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
        if opts.KeepPill or not Toggler.Parent then return end
        pillToken += 1
        local my = pillToken
        Tween(pillScale, {Scale = 0}, 0.22, Enum.EasingStyle.Back, Enum.EasingDirection.In)
        task.delay(0.24, function()
            if my == pillToken and Toggler.Parent then Toggler.Visible = false end
        end)
    end
    function Fx.PillShow()
        if not Toggler.Parent then return end
        pillToken += 1
        Toggler.Visible = true
        pillScale.Scale = 0
        Tween(pillScale, {Scale = 1}, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    end

    ------------------------------------------------------------------
    -- Info Panel สไตล์ FiveM (pause menu): กดค้างที่ปุ่ม Toggle ~0.5 วินาที
    --   โลโก้ + ชื่อ Hub อยู่กลาง | แท็บซ้าย-ขวา: PROFILE / STATUS / SERVER / PLAYERS
    --   รองรับมือถือ (แท็บเรียงแถวใต้โลโก้) และคอม (แท็บสองข้างโลโก้)
    -- ตัวเลือก: CreateWindow({InfoPanel = false, HoldTime = 0.5, InfoKey = Enum.KeyCode.F2})
    -- โค้ด: Win:OpenInfo() / Win:CloseInfo() / Win:ToggleInfo()
    -- เพิ่มสถานะเอง (โชว์ในแท็บ STATUS): Win:AddInfoStat("Level", function(hum, root) return 10 end)
    ------------------------------------------------------------------
    local RunService = game:GetService("RunService")
    local StatsService = game:GetService("Stats")
    local MarketplaceService = game:GetService("MarketplaceService")
    local localPlayer = Players.LocalPlayer

    local suppressClick = false
    local islandConn, Island = nil, nil -- Island = ฉากหลัง/overlay ของ Info Panel, islandConn = ตัวอัปเดตตอนเปิด
    local InfoStats = {}
    local infoBuilt, infoOpen, infoBusy = false, false, false
    local PanelScale, InfoLayout, InfoRebuild, InfoUpdate
    local fps, ping = 60, 0

    function Win:AddInfoStat(name, fn)
        table.insert(InfoStats, {name = tostring(name), fn = fn})
    end
    Win.AddIslandStat = Win.AddInfoStat -- ชื่อเดิม

    local function Num(v) return tostring(math.floor((tonumber(v) or 0) + 0.5)) end
    local function FmtTime(sec)
        sec = math.max(0, math.floor(sec))
        return string.format("%02d:%02d:%02d", sec // 3600, (sec % 3600) // 60, sec % 60)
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
    -- Win:AddInfoAction("Name", "icon-name", function() ... end)  -> adds a tile to Quick actions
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
        local Z = 120 -- below notifications (150) so Notify shows on top

        -- Dim backdrop (tap outside to close)
        Island = New("TextButton", {
            Name = "CrystalInfo", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1,
            BorderSizePixel = 0, Text = "", AutoButtonColor = false, Visible = false, ZIndex = Z,
        }, RootGui)
        Island:SetAttribute("NoRecolor", true)

        local Content = New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(900, 420),
            BackgroundTransparency = 1, Active = true, ZIndex = Z + 1,
        }, Island)
        local FitScale = New("UIScale", {Scale = 1}, Content) -- shrinks the whole dashboard to fit small phone screens
        local Inner = New("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1}, Content)
        PanelScale = New("UIScale", {Scale = 0.92}, Inner)

        ------------------------------------------------------------
        -- Header: welcome text (left) | hub name, clock, close (right)
        ------------------------------------------------------------
        local HEAD_H = 50
        local Header = New("Frame", {Size = UDim2.new(1, 0, 0, HEAD_H), BackgroundTransparency = 1}, Inner)
        local welcome = Txt({
            Size = UDim2.new(1, -240, 0, 26), Position = UDim2.fromOffset(4, 0), Text = "Welcome back", Font = Fonts.Bold,
            TextSize = 20, TextTruncate = Enum.TextTruncate.AtEnd,
        }, Header)
        local greet = Txt({
            Size = UDim2.new(1, -240, 0, 14), Position = UDim2.fromOffset(4, 29), Text = "", Font = Fonts.Regular,
            TextSize = 11, TextColor3 = Theme.Muted, TextTruncate = Enum.TextTruncate.AtEnd,
        }, Header)

        local RightGroup = New("Frame", {
            AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 4), Size = UDim2.fromOffset(0, 28),
            AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1,
        }, Header)
        New("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder,
        }, RightGroup)
        RightGroup:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
            local w = math.max(60, Header.AbsoluteSize.X - RightGroup.AbsoluteSize.X - 16)
            welcome.Size = UDim2.new(0, w, 0, 26)
            greet.Size = UDim2.new(0, w, 0, 14)
        end)

        local function Pill(order)
            local p = New("Frame", {
                Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Theme.Card,
                BackgroundTransparency = 0.2, BorderSizePixel = 0, LayoutOrder = order,
            }, RightGroup)
            Corner(p, 14)
            Stroke(p, Theme.Stroke, 1, 0.1)
            New("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}, p)
            local l = Txt({Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X, Font = Fonts.Bold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center}, p)
            return p, l
        end
        local hubPill, hubLbl = Pill(1)
        hubLbl.Text = tostring(opts.Title or "Crystal UI")
        local timePill, timeLbl = Pill(2)
        timeLbl.Text = "--:--"

        local CloseBtn = New("TextButton", {
            Size = UDim2.fromOffset(28, 28), BackgroundColor3 = Theme.Card, BackgroundTransparency = 0.2, BorderSizePixel = 0,
            Text = "", AutoButtonColor = false, LayoutOrder = 3,
        }, RightGroup)
        CloseBtn:SetAttribute("NoRecolor", true)
        local closeIcon = MakeIcon(CloseBtn, "x", 14, Theme.Danger, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5)}, "X")
        if closeIcon then closeIcon:SetAttribute("NoRecolor", true) end
        Corner(CloseBtn, 14)
        Stroke(CloseBtn, Theme.Danger, 1, 0.65):SetAttribute("NoRecolor", true)
        CloseBtn.MouseEnter:Connect(function() Tween(CloseBtn, {BackgroundColor3 = Theme.CardHover}, 0.12) end)
        CloseBtn.MouseLeave:Connect(function() Tween(CloseBtn, {BackgroundColor3 = Theme.Card}, 0.12) end)

        ------------------------------------------------------------
        -- Body: scrolling grid of cards (4 / 2 / 1 columns depending on screen width)
        ------------------------------------------------------------
        local Body = New("ScrollingFrame", {
            Position = UDim2.fromOffset(0, HEAD_H + 8), Size = UDim2.new(1, 0, 1, -(HEAD_H + 8 + 26)), BackgroundTransparency = 1,
            BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.Purple, AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y, ClipsDescendants = true,
        }, Inner)
        Accent(Body, "ScrollBarImageColor3", "Purple")
        local BodyList = New("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Top,
        }, Body)
        New("UIPadding", {PaddingRight = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6)}, Body)

        local Cols = {}
        for i = 1, 4 do
            local c = New("Frame", {Size = UDim2.new(0.25, -9, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = i}, Body)
            New("UIListLayout", {Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder}, c)
            Cols[i] = c
        end

        -- Footer: [ESC] Close
        local Footer = New("Frame", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0), Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1}, Inner)
        New("UIPadding", {PaddingLeft = UDim.new(0, 4)}, Footer)
        New("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6),
            VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder,
        }, Footer)
        local escKey = New("Frame", {Size = UDim2.fromOffset(0, 16), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Theme.Card, BorderSizePixel = 0, LayoutOrder = 1}, Footer)
        Corner(escKey, 4)
        Stroke(escKey, Theme.Stroke, 1, 0)
        New("UIPadding", {PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5)}, escKey)
        Txt({Size = UDim2.fromOffset(0, 16), AutomaticSize = Enum.AutomaticSize.X, Text = "ESC", Font = Fonts.Bold, TextSize = 9, TextColor3 = Theme.Muted, TextXAlignment = Enum.TextXAlignment.Center}, escKey)
        Txt({Size = UDim2.fromOffset(0, 16), AutomaticSize = Enum.AutomaticSize.X, Text = "Close", Font = Fonts.Medium, TextSize = 10, TextColor3 = Theme.Muted, LayoutOrder = 2}, Footer)

        ------------------------------------------------------------
        -- Helpers
        ------------------------------------------------------------
        local CardList = {}
        local function MakeCard(title)
            local c = New("Frame", {
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Theme.Card,
                BackgroundTransparency = 0.2, BorderSizePixel = 0,
            })
            Corner(c, 16)
            Stroke(c, Theme.Stroke, 1, 0.1)
            New("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 12)}, c)
            New("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, c)
            local titleLbl
            if title then
                titleLbl = Txt({Size = UDim2.new(1, 0, 0, 14), Text = title, Font = Fonts.Bold, TextSize = 12, LayoutOrder = 0}, c)
            end
            AutoOrder(c)
            CardList[#CardList + 1] = c
            return c, titleLbl
        end

        local function Divider(parent)
            New("Frame", {Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = Theme.Stroke, BackgroundTransparency = 0.4, BorderSizePixel = 0}, parent)
        end

        local function StatGrid(parent, labels)
            local holder = New("Frame", {Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1}, parent)
            New("UIGridLayout", {CellSize = UDim2.new(1 / #labels, -6, 0, 34), CellPadding = UDim2.fromOffset(6, 0), SortOrder = Enum.SortOrder.LayoutOrder}, holder)
            local setters = {}
            for i, l in ipairs(labels) do
                local cell = New("Frame", {BackgroundTransparency = 1, LayoutOrder = i}, holder)
                local v = Txt({Size = UDim2.new(1, 0, 0, 20), Text = "-", Font = Fonts.Bold, TextSize = 15, TextTruncate = Enum.TextTruncate.AtEnd}, cell)
                Txt({Size = UDim2.new(1, 0, 0, 12), Position = UDim2.fromOffset(0, 21), Text = l, Font = Fonts.Regular, TextSize = 10, TextColor3 = Theme.Muted}, cell)
                setters[i] = function(t) v.Text = tostring(t) end
            end
            return setters
        end

        local function BtnRow(parent, items)
            local holder = New("Frame", {Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1}, parent)
            New("UIGridLayout", {CellSize = UDim2.new(1 / #items, -4, 0, 26), CellPadding = UDim2.fromOffset(6, 0), SortOrder = Enum.SortOrder.LayoutOrder}, holder)
            for i, it in ipairs(items) do
                local b = New("TextButton", {
                    BackgroundColor3 = Theme.InputBg, BorderSizePixel = 0, Text = it[1], Font = Fonts.Bold, TextSize = 11,
                    TextColor3 = Theme.Text, AutoButtonColor = false, LayoutOrder = i,
                }, holder)
                Corner(b, 8)
                Stroke(b, Theme.Stroke, 1, 0.2)
                b.MouseEnter:Connect(function() Tween(b, {BackgroundColor3 = Theme.CardHover}, 0.12) end)
                b.MouseLeave:Connect(function() Tween(b, {BackgroundColor3 = Theme.InputBg}, 0.12) end)
                b.MouseButton1Click:Connect(function() Safe(it[2]) end)
            end
        end

        -- label (left) / value (right) row; copy = tap to copy
        local function Row(card, label, copy)
            local r = New("TextButton", {Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Text = "", AutoButtonColor = false}, card)
            Txt({Size = UDim2.new(0.38, 0, 1, 0), Text = string.upper(label), Font = Fonts.Medium, TextSize = 10, TextColor3 = Theme.Muted}, r)
            local val = Txt({
                Size = UDim2.new(0.62, 0, 1, 0), Position = UDim2.fromScale(0.38, 0), Text = "-", Font = Fonts.Bold, TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
            }, r)
            local current = "-"
            if copy then
                r.MouseButton1Click:Connect(function() if current ~= "-" and current ~= "" then CopyText(current) end end)
                r.MouseEnter:Connect(function() Tween(val, {TextColor3 = Theme.Pink}, 0.12) end)
                r.MouseLeave:Connect(function() Tween(val, {TextColor3 = Theme.Text}, 0.12) end)
            end
            return function(text)
                current = tostring(text)
                val.Text = current
            end
        end

        ------------------------------------------------------------
        -- Card 1: Profile
        ------------------------------------------------------------
        local cProfile = MakeCard(nil)
        local pRow = New("Frame", {Size = UDim2.new(1, 0, 0, 52), BackgroundTransparency = 1}, cProfile)
        local avatarImg = New("ImageLabel", {Size = UDim2.fromOffset(52, 52), BackgroundColor3 = Theme.InputBg, BorderSizePixel = 0, Image = ""}, pRow)
        Corner(avatarImg, 26)
        Stroke(avatarImg, Theme.Purple, 1.5, 0.15)
        local meName = Txt({Size = UDim2.new(1, -64, 0, 20), Position = UDim2.fromOffset(62, 8), Text = "Player", Font = Fonts.Bold, TextSize = 15, TextTruncate = Enum.TextTruncate.AtEnd}, pRow)
        local meUser = Txt({Size = UDim2.new(1, -64, 0, 14), Position = UDim2.fromOffset(62, 29), Text = "", Font = Fonts.Regular, TextSize = 11, TextColor3 = Theme.Muted, TextTruncate = Enum.TextTruncate.AtEnd}, pRow)
        local pStats = StatGrid(cProfile, {"Account", "Member", "Team"})
        Divider(cProfile)
        local meJoined = Txt({Size = UDim2.new(1, 0, 0, 12), Text = "", Font = Fonts.Regular, TextSize = 10, TextColor3 = Theme.Muted, TextTruncate = Enum.TextTruncate.AtEnd}, cProfile)
        local meUid = Txt({Size = UDim2.new(1, 0, 0, 12), Text = "", Font = Fonts.Regular, TextSize = 10, TextColor3 = Theme.Muted, TextTruncate = Enum.TextTruncate.AtEnd}, cProfile)

        ------------------------------------------------------------
        -- Card 2: Quick actions
        ------------------------------------------------------------
        local cActions = MakeCard("Quick actions")
        local ActionHolder = New("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, cActions)
        New("UIGridLayout", {CellSize = UDim2.new(1 / 3, -6, 0, 52), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder}, ActionHolder)
        local actionBtns = {}
        local function BuildActions()
            for _, b in ipairs(actionBtns) do b:Destroy() end
            actionBtns = {}
            local list = {
                {name = "Reset", icon = "refresh-cw", fb = "R", fn = function()
                    local ch = localPlayer and localPlayer.Character
                    local h = ch and ch:FindFirstChildOfClass("Humanoid")
                    if h then h.Health = 0 end
                end},
                {name = "Job ID", icon = "copy", fb = "C", fn = function() CopyText(game.JobId ~= "" and game.JobId or "Studio / Local") end},
                {name = "Game link", icon = "link", fb = "L", fn = function() CopyText("https://www.roblox.com/games/" .. game.PlaceId) end},
            }
            for _, a in ipairs(InfoActions) do list[#list + 1] = a end
            for i = 1, math.min(#list, 9) do
                local a = list[i]
                local b = New("TextButton", {BackgroundColor3 = Theme.InputBg, BorderSizePixel = 0, Text = "", AutoButtonColor = false, LayoutOrder = i}, ActionHolder)
                Corner(b, 10)
                Stroke(b, Theme.Stroke, 1, 0.2)
                MakeIcon(b, a.icon or "zap", 16, Theme.Pink, {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 9)}, a.fb or "•")
                Txt({Size = UDim2.new(1, -4, 0, 14), Position = UDim2.fromOffset(2, 31), Text = a.name, Font = Fonts.Bold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd}, b)
                b.MouseEnter:Connect(function() Tween(b, {BackgroundColor3 = Theme.CardHover}, 0.12) end)
                b.MouseLeave:Connect(function() Tween(b, {BackgroundColor3 = Theme.InputBg}, 0.12) end)
                b.MouseButton1Click:Connect(function() Safe(a.fn) end)
                actionBtns[#actionBtns + 1] = b
            end
        end

        ------------------------------------------------------------
        -- Card 3: Current map
        ------------------------------------------------------------
        local cMap = MakeCard("Current map")
        local mRow = New("Frame", {Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1}, cMap)
        local mapIcon = New("ImageLabel", {Size = UDim2.fromOffset(44, 44), BackgroundColor3 = Theme.InputBg, BorderSizePixel = 0, Image = ""}, mRow)
        Corner(mapIcon, 10)
        Stroke(mapIcon, Theme.Stroke, 1, 0.1)
        local mapName = Txt({Size = UDim2.new(1, -54, 0, 18), Position = UDim2.fromOffset(54, 5), Text = "Loading...", Font = Fonts.Bold, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd}, mRow)
        local mapBy = Txt({Size = UDim2.new(1, -54, 0, 14), Position = UDim2.fromOffset(54, 24), Text = "", Font = Fonts.Regular, TextSize = 11, TextColor3 = Theme.Muted, TextTruncate = Enum.TextTruncate.AtEnd}, mRow)
        local setPlace = Row(cMap, "Place ID", true)
        local setType = Row(cMap, "Server", false)
        BtnRow(cMap, {
            {"Copy link", function() CopyText("https://www.roblox.com/games/" .. game.PlaceId) end},
            {"Job ID", function() CopyText(game.JobId ~= "" and game.JobId or "Studio / Local") end},
        })

        ------------------------------------------------------------
        -- Card 4: This server
        ------------------------------------------------------------
        local cServer = MakeCard("This server")
        local sStats = StatGrid(cServer, {"Players", "Ping", "Uptime"})
        BtnRow(cServer, {{"Rejoin", Rejoin}, {"Server hop", ServerHop}})

        ------------------------------------------------------------
        -- Card 5: Performance (tiles)
        ------------------------------------------------------------
        local cPerf = MakeCard("Performance")
        local TileHolder = New("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, cPerf)
        New("UIGridLayout", {CellSize = UDim2.new(0.5, -4, 0, 40), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder}, TileHolder)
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
                local f = New("Frame", {BackgroundColor3 = Theme.InputBg, BorderSizePixel = 0, LayoutOrder = i}, TileHolder)
                Corner(f, 10)
                Stroke(f, Theme.Stroke, 1, 0.2)
                local v = Txt({Size = UDim2.new(1, -8, 0, 18), Position = UDim2.fromOffset(4, 4), Text = "-", Font = Fonts.Bold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd}, f)
                Txt({Size = UDim2.new(1, -8, 0, 12), Position = UDim2.fromOffset(4, 23), Text = string.upper(list[i].name), Font = Fonts.Medium, TextSize = 9, TextColor3 = Theme.Muted, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd}, f)
                tiles[i] = {frame = f, val = v, d = list[i]}
            end
        end

        ------------------------------------------------------------
        -- Card 6: Players
        ------------------------------------------------------------
        local cPlayers = MakeCard(nil)
        local plHead = New("Frame", {Size = UDim2.new(1, 0, 0, 14), BackgroundTransparency = 1}, cPlayers)
        Txt({Size = UDim2.new(0.6, 0, 1, 0), Text = "Players", Font = Fonts.Bold, TextSize = 12}, plHead)
        local plCount = Txt({Size = UDim2.new(0.4, 0, 1, 0), Position = UDim2.fromScale(0.6, 0), Text = "", Font = Fonts.Medium, TextSize = 11, TextColor3 = Theme.Muted, TextXAlignment = Enum.TextXAlignment.Right}, plHead)
        local PlayerList = New("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, cPlayers)
        New("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, PlayerList)
        local moreLbl = Txt({Size = UDim2.new(1, 0, 0, 12), Text = "", Font = Fonts.Regular, TextSize = 10, TextColor3 = Theme.Muted, Visible = false, LayoutOrder = 1000}, PlayerList)

        local rows = {}
        local MAX_ROWS = 5
        local function MakePlayerRow(plr)
            local me = plr == localPlayer
            local f = New("Frame", {Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1}, PlayerList)
            local img = New("ImageLabel", {Size = UDim2.fromOffset(24, 24), Position = UDim2.fromOffset(0, 2), BackgroundColor3 = Theme.InputBg, BorderSizePixel = 0, Image = ""}, f)
            Corner(img, 12)
            if me then Stroke(img, Theme.Purple, 1, 0.2) end
            LoadThumb(plr.UserId, img)
            Txt({Size = UDim2.new(1, -90, 1, 0), Position = UDim2.fromOffset(32, 0), Text = plr.DisplayName .. (me and "  (You)" or ""), Font = Fonts.Bold, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd}, f)
            local hp = Txt({Size = UDim2.fromOffset(52, 28), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Text = "-", Font = Fonts.Mono, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Right}, f)
            hp:SetAttribute("NoRecolor", true)
            rows[plr] = {frame = f, hp = hp}
        end

        local function RefreshPlayers()
            local list = Players:GetPlayers()
            table.sort(list, function(a, b)
                if a == b then return false end
                if a == localPlayer then return true end
                if b == localPlayer then return false end
                return a.DisplayName:lower() < b.DisplayName:lower()
            end)
            local shown = {}
            for i = 1, math.min(#list, MAX_ROWS) do
                local plr = list[i]
                shown[plr] = true
                if not rows[plr] then MakePlayerRow(plr) end
                local r = rows[plr]
                r.frame.LayoutOrder = i
                local ch = plr.Character
                local h = ch and ch:FindFirstChildOfClass("Humanoid")
                if h then
                    local ratio = math.clamp(h.Health / math.max(h.MaxHealth, 1), 0, 1)
                    r.hp.Text = Num(ratio * 100) .. "%"
                    r.hp.TextColor3 = HpColor(ratio)
                else
                    r.hp.Text = "-"
                    r.hp.TextColor3 = Theme.Muted
                end
            end
            for plr, r in pairs(rows) do
                if not shown[plr] then
                    r.frame:Destroy()
                    rows[plr] = nil
                end
            end
            moreLbl.Visible = #list > MAX_ROWS
            moreLbl.Text = "+" .. (#list - MAX_ROWS) .. " more"
            plCount.Text = #list .. " / " .. Players.MaxPlayers
        end

        ------------------------------------------------------------
        -- Card 7: Status
        ------------------------------------------------------------
        local cStatus = MakeCard("Status")
        local hpRow = New("Frame", {Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1}, cStatus)
        Txt({Size = UDim2.new(0.4, 0, 0, 14), Text = "HEALTH", Font = Fonts.Medium, TextSize = 10, TextColor3 = Theme.Muted}, hpRow)
        local hpNum = Txt({Size = UDim2.new(0.6, 0, 0, 14), Position = UDim2.fromScale(0.4, 0), Text = "- / -", Font = Fonts.Mono, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right}, hpRow)
        local hpBg = New("Frame", {Size = UDim2.new(1, 0, 0, 6), Position = UDim2.fromOffset(0, 19), BackgroundColor3 = Theme.InputBg, BorderSizePixel = 0}, hpRow)
        Corner(hpBg, 3)
        local hpFill = New("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(74, 222, 128), BorderSizePixel = 0}, hpBg)
        hpFill:SetAttribute("NoRecolor", true)
        Corner(hpFill, 3)
        local setState = Row(cStatus, "State", false)
        local setPos = Row(cStatus, "Position", true)

        ------------------------------------------------------------
        -- Layout: 4 columns (wide) / 2 columns / 1 column (phone portrait)
        ------------------------------------------------------------
        local colCount = 0
        local ORDER = {cPerf, cActions, cMap, cServer, cProfile, cPlayers, cStatus}
        InfoLayout = function()
            local sc = ScreenSize()
            local wide = sc.X >= 560
            local n
            if wide then
                -- fixed 880x400 design, scaled down to fit (4 columns like the reference)
                Content.Size = UDim2.fromOffset(880, 400)
                FitScale.Scale = math.min(1, (sc.X - 16) / 880, (sc.Y - 16) / 400)
                n = 4
            else
                -- portrait phone: normal size, 2 or 1 columns, scrollable
                Content.Size = UDim2.fromOffset(math.max(sc.X - 16, 260), math.max(math.min(sc.Y - 16, 420), 240))
                FitScale.Scale = 1
                n = (sc.X - 16) >= 460 and 2 or 1
            end
            hubPill.Visible = wide
            timePill.Visible = sc.X >= 400
            welcome.TextSize = n == 1 and 16 or 20
            if n ~= colCount then
                colCount = n
                BodyList.FillDirection = n == 1 and Enum.FillDirection.Vertical or Enum.FillDirection.Horizontal
                for i, c in ipairs(Cols) do
                    c.Visible = i <= n
                    if n == 1 then c.Size = UDim2.new(1, 0, 0, 0)
                    elseif n == 2 then c.Size = UDim2.new(0.5, -6, 0, 0)
                    else c.Size = UDim2.new(0.25, -9, 0, 0) end
                end
                for idx, card in ipairs(ORDER) do
                    card.LayoutOrder = idx
                    card.Parent = Cols[((idx - 1) % n) + 1]
                end
            end
        end
        Connect(RootGui:GetPropertyChangedSignal("AbsoluteSize"), function()
            if infoOpen and InfoLayout then InfoLayout() end
        end)

        ------------------------------------------------------------
        -- Fill data
        ------------------------------------------------------------
        local mapFetched = false
        InfoRebuild = function()
            if localPlayer then
                welcome.Text = "Welcome back, " .. localPlayer.DisplayName
                local hr = tonumber(os.date("%H")) or 12
                greet.Text = (hr < 12 and "Good morning" or (hr < 18 and "Good afternoon" or "Good evening")) .. ", have a good one"
                meName.Text = localPlayer.DisplayName
                meUser.Text = "@" .. localPlayer.Name
                LoadThumb(localPlayer.UserId, avatarImg)
                local days = localPlayer.AccountAge
                pStats[1](days >= 365 and (math.floor(days / 365) .. "y") or (days .. "d"))
                local mem = tostring(localPlayer.MembershipType):match("%.(%w+)$") or "None"
                pStats[2](mem)
                pStats[3](localPlayer.Team and localPlayer.Team.Name or "-")
                local okj, joined = pcall(function() return os.date("%B %Y", os.time() - days * 86400) end)
                meJoined.Text = "Joined Roblox in " .. (okj and joined or "-")
                meUid.Text = "User ID " .. tostring(localPlayer.UserId) .. "  •  " .. days .. " days old"
            end
            setPlace(game.PlaceId)
            local pid = game.PrivateServerId
            if pid ~= nil and pid ~= "" then
                setType(game.PrivateServerOwnerId ~= 0 and "VIP" or "Reserved")
            else
                setType("Public")
            end
            pcall(function() mapIcon.Image = "rbxthumb://type=GameIcon&id=" .. game.GameId .. "&w=150&h=150" end)
            if not mapFetched then
                mapFetched = true
                task.spawn(function()
                    local ok, inf = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end)
                    if ok and inf then
                        mapName.Text = tostring(inf.Name or game.Name)
                        local creator = inf.Creator and inf.Creator.Name
                        mapBy.Text = creator and ("By " .. tostring(creator)) or ""
                    else
                        mapName.Text = tostring(game.Name)
                    end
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
            sStats[3](FmtTime(workspace.DistributedGameTime))
            if tickN % 4 == 0 then RefreshPlayers() end
        end

        Island.MouseButton1Click:Connect(function() Win:CloseInfo() end)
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
            if t < 0.25 then return end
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
        InfoRebuild()
        Island.BackgroundTransparency = 1
        Island.Visible = true
        PanelScale.Scale = 0.9
        Tween(Island, {BackgroundTransparency = 0.45}, 0.22)
        Tween(PanelScale, {Scale = 1}, 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        StartTick()
        task.delay(0.3, function() infoBusy = false end)
    end

    function Win:CloseInfo()
        if not infoOpen or infoBusy then return end
        infoOpen, infoBusy = false, true
        StopTick()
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
        -- กดค้างที่ปุ่ม Toggle (ไม่ลาก) ตามเวลา HoldTime แล้วเปิด Info Panel
        local holdT = tonumber(opts.HoldTime) or 0.5
        local pressing, pressId = false, 0
        Toggler.InputBegan:Connect(function(input)
            if not IsPress(input) then return end
            pressing = true
            pressId += 1
            local my = pressId
            task.delay(holdT, function()
                if pressing and my == pressId and not togglerMoved() and not destroyed and not infoOpen then
                    suppressClick = true
                    Win:OpenInfo()
                end
            end)
        end)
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
        if maximized then return end
        local sc = ScreenSize()
        local ap, sz = Main.AbsolutePosition, Main.AbsoluteSize
        if ap.X > sc.X - 40 or ap.X + sz.X < 40 or ap.Y > sc.Y - 30 or ap.Y + sz.Y < 40 then
            Main.Position = CenterPos(sz.X, sz.Y)
        end
    end

    function Win:Hide()
        if hidden or busy or destroyed or loadingActive or Fx.Opening then return end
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
    GreenBtn.MouseButton1Click:Connect(function() Win:Hide() end)
    RedBtn.MouseButton1Click:Connect(function()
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

    -- Resize grip (ลากมุมขวาล่าง)
    local resizing, resizeStart, startSize = false, nil, nil
    local releaseResizeSink
    -- มุมจับปรับขนาดแบบเส้นโค้ง (ควอเตอร์วงกลมที่ซ้อนกับมุมโค้งของหน้าต่าง)
    -- วางอยู่นอกหน้าต่าง โค้งเป็นวงเดียวกับมุมโค้งของ Main (รัศมี 14) ห่างออกมา 5px
    local CORNER_R, GAP, THICK = 9, 5, 2.5
    local ArcR = CORNER_R + GAP
    local ResizeGrip = New("TextButton", {
        Size = UDim2.fromOffset(ArcR + THICK + 8, ArcR + THICK + 8),
        Position = UDim2.new(1, -CORNER_R, 1, -CORNER_R), BackgroundTransparency = 1,
        Text = "", AutoButtonColor = false, ZIndex = 20,
    }, Main)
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
        if IsPress(input) and not maximized then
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

    -- หน้าต่างลากได้อิสระ ไม่มีการจำกัดขอบจอ
    -- 🟡 ปรับขนาด: ขยายเต็ม/คืนขนาดเดิม
    YellowBtn.MouseButton1Click:Connect(function()
        maximized = not maximized
        ResizeGrip.Visible = not maximized
        if maximized then
            restoreSize, restorePos = Main.Size, Main.Position
            Tween(Main, {Size = UDim2.new(1, -32, 1, -32), Position = UDim2.fromOffset(16, 16)}, 0.26)
        else
            Tween(Main, {Size = restoreSize, Position = restorePos}, 0.26)
        end
    end)

    function Win:SetSize(w, h)
        if maximized then return end
        local mw, mh = Limits()
        local nw, nh = math.clamp(w, minW, mw), math.clamp(h, minH, mh)
        Tween(Main, {Size = UDim2.fromOffset(nw, nh), Position = CenterPos(nw, nh)}, 0.26)
    end

    ------------------------------------------------------------------
    -- Dock แท็บด้านล่าง (ลอยกลาง สไตล์ HUD) + ส่วนท้ายหน้าต่าง (โปรไฟล์ + ป้ายคีย์ลัด)
    ------------------------------------------------------------------
    local DockHolder = New("Frame", {Size = UDim2.new(1, 0, 0, TAB_H), Position = UDim2.new(0, 0, 1, -(FOOT_H + TAB_H)), BackgroundTransparency = 1}, Main)
    local Dock = New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(120, 38),
        BackgroundColor3 = StripSolid, BackgroundTransparency = 0.05, BorderSizePixel = 0,
    }, DockHolder)
    Corner(Dock, 6)
    Accent(Stroke(Dock, Theme.Purple, 1, 0.45), "Color", "Purple")
    local TabList = New("ScrollingFrame", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
        ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.X,
        AutomaticCanvasSize = Enum.AutomaticSize.X, CanvasSize = UDim2.new(),
    }, Dock)
    New("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4),
        VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder,
    }, TabList)
    New("UIPadding", {PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6)}, TabList)
    local function FitDock()
        local maxW = math.max(100, DockHolder.AbsoluteSize.X - 24)
        Dock.Size = UDim2.fromOffset(math.clamp(TabList.AbsoluteCanvasSize.X + 4, 100, maxW), 38)
    end
    TabList:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(FitDock)
    DockHolder:GetPropertyChangedSignal("AbsoluteSize"):Connect(FitDock)

    local Footer = New("Frame", {Size = UDim2.new(1, 0, 0, FOOT_H), Position = UDim2.new(0, 0, 1, -FOOT_H), BackgroundColor3 = StripSolid, BorderSizePixel = 0, Active = true}, Main)
    Corner(Footer, 6)
    New("Frame", {Size = UDim2.new(1, 0, 0, 12), BackgroundColor3 = StripSolid, BorderSizePixel = 0}, Footer)
    New("Frame", {Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = Theme.Stroke, BorderSizePixel = 0}, Footer)
    local avatar = New("ImageLabel", {Size = UDim2.fromOffset(18, 18), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), BackgroundColor3 = Theme.Card, Image = ""}, Footer)
    Corner(avatar, 9)
    local lp = Players.LocalPlayer
    local nameText = lp and (lp.DisplayName .. " (@" .. lp.Name .. ")") or "Player"
    -- ชื่อแสดงครบ: ใช้ AutomaticSize ตามความยาวข้อความจริง ไม่ตัดด้วย "..." และไม่ล็อกความกว้าง
    local NameHolder = New("Frame", {
        Size = UDim2.new(1, -(34 + ((opts.ToggleKey ~= false) and 132 or 12)), 1, 0), Position = UDim2.fromOffset(34, 0),
        BackgroundTransparency = 1, ClipsDescendants = true,
    }, Footer)
    New("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6),
        VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder,
    }, NameHolder)
    Txt({
        Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = nameText, Font = Fonts.Bold, TextSize = 11,
        TextTruncate = Enum.TextTruncate.None, LayoutOrder = 1,
    }, NameHolder)
    if opts.UserTag then
        Txt({
            Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = tostring(opts.UserTag), Font = Fonts.Bold,
            TextSize = 10, TextColor3 = Theme.Muted, TextTruncate = Enum.TextTruncate.None, LayoutOrder = 2,
        }, NameHolder)
    end
    if toggleKey then
        local function KeyText() return (toggleKey.Name:gsub("(%l)(%u)", "%1 %2")) end
        local function KW(t) return TextService:GetTextSize(t, 11, Fonts.Medium, Vector2.new(300, 30)).X + 18 end
        local Badge = New("TextButton", {
            Size = UDim2.fromOffset(KW(KeyText()), 20), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -26, 0.5, 0),
            BackgroundColor3 = Theme.InputBg, Text = KeyText(), Font = Fonts.Medium, TextSize = 11,
            TextColor3 = Theme.Muted, AutoButtonColor = false,
        }, Footer)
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

    local Container = New("Frame", {
        Size = UDim2.new(1, 0, 1, -(TOP_H + TAB_H + FOOT_H)), Position = UDim2.fromOffset(0, TOP_H),
        BackgroundTransparency = 1, ClipsDescendants = true,
    }, Main)
    Fx.Strip, Fx.Dock, Fx.Container = Strip, Dock, Container

    -- เลย์เอาต์ 2 คอลัมน์ → 1 คอลัมน์อัตโนมัติเมื่อหน้าต่างแคบ
    local function Relayout()
        local tooNarrow = Container.AbsoluteSize.X < 440
        for _, t in ipairs(Tabs) do t.SetNarrow(tooNarrow or t.Columns == 1) end
    end
    Container:GetPropertyChangedSignal("AbsoluteSize"):Connect(Relayout)

    local sideOrder = 0
    -- ในแถบแนวนอน หมวดหมู่กลายเป็นเส้นคั่นบางๆ ระหว่างกลุ่มแท็บ
    function Win:CreateCategory(text)
        sideOrder += 1
        local f = New("Frame", {Size = UDim2.fromOffset(1, 20), BackgroundColor3 = Theme.Stroke, BorderSizePixel = 0, LayoutOrder = sideOrder, Visible = sideOrder > 1}, TabList)
        return f
    end

    ------------------------------------------------------------------
    -- Tabs → Sections (2 คอลัมน์) → Elements
    ------------------------------------------------------------------
    function Win:CreateTab(name, icon, tabOpts)
        -- Columns: 1 หรือ 2 (ตั้งต่อแท็บได้ ถ้าไม่ใส่จะใช้ค่าของหน้าต่าง opts.Columns, ค่าเริ่มต้น 2)
        if type(icon) == "table" and tabOpts == nil then tabOpts, icon = icon, icon.Icon end
        tabOpts = tabOpts or {}
        local colCount = (tabOpts.Columns or opts.Columns) == 1 and 1 or 2
        sideOrder += 1
        name = tostring(name)
        local shownName = string.upper(name)
        local textW = TextService:GetTextSize(shownName, 12, Fonts.Medium, Vector2.new(1000, 100)).X
        local labelX = icon and 29 or 12
        local TabBtn = New("TextButton", {
            Size = UDim2.fromOffset(labelX + textW + 14, 26), BackgroundColor3 = Theme.CardHover, BackgroundTransparency = 1,
            Text = "", AutoButtonColor = false, LayoutOrder = sideOrder,
        }, TabList)
        Corner(TabBtn, 6)
        local TabStroke = Stroke(TabBtn, Theme.Stroke, 1, 1)
        -- เส้นใต้แท็บที่เลือก (อยู่ติดขอบล่างของแถบแท็บ)
        local Bar = New("Frame", {
            Size = UDim2.new(1, -14, 0, 2), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 5),
            BackgroundColor3 = Theme.Purple, BorderSizePixel = 0, Visible = false,
        }, TabBtn)
        Corner(Bar, 1)
        Accent(Bar, "BackgroundColor3", "Purple")
        local tabIcon = icon and MakeIcon(TabBtn, icon, 15, Theme.Muted, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 9, 0.5, 0)})
        local TabLbl = Txt({
            Size = UDim2.new(0, textW + 2, 1, 0), Position = UDim2.fromOffset(tabIcon and 29 or 12, 0),
            Text = shownName, Font = Fonts.Medium, TextSize = 12, TextColor3 = Theme.Muted,
        }, TabBtn)

        local PageGroup = New("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false}, Container)

        local function MakeScroll(props, parent)
            local sf = New("ScrollingFrame", {
                BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
                AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(),
                ScrollingDirection = Enum.ScrollingDirection.Y,
            }, parent)
            for k, v in pairs(props) do sf[k] = v end
            Accent(sf, "ScrollBarImageColor3", "Purple")
            return sf
        end

        -- จอกว้าง: 2 คอลัมน์ แต่ละคอลัมน์เลื่อนแยกกัน
        local Cols = New("Frame", {Size = UDim2.new(1, -22, 1, 0), Position = UDim2.fromOffset(11, 0), BackgroundTransparency = 1}, PageGroup)
        New("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, Cols)
        local ScrollL = MakeScroll({Size = UDim2.new(0.5, -4, 1, 0), LayoutOrder = 1}, Cols)
        local ScrollR = MakeScroll({Size = UDim2.new(0.5, -4, 1, 0), LayoutOrder = 2}, Cols)

        -- จอแคบ: คอลัมน์เดียว เลื่อนรวมกัน
        local PageScroll = MakeScroll({Size = UDim2.fromScale(1, 1), Visible = false}, PageGroup)
        local Stack = New("Frame", {Size = UDim2.new(1, -22, 0, 0), Position = UDim2.fromOffset(11, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, PageScroll)
        New("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, Stack)
        New("UIPadding", {PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 14)}, Stack)

        local Scrolls = {ScrollL, ScrollR, PageScroll}
        -- เวลาล่าสุดที่หน้ากำลังเลื่อน (ใช้กันสไลด์บาร์โดนแตะ/ลากพลาดตอนหน้ายังไหลอยู่)
        local LastScroll = 0
        for _, sf in ipairs(Scrolls) do
            sf:GetPropertyChangedSignal("CanvasPosition"):Connect(function() LastScroll = os.clock() end)
        end
        -- ให้ Page.ScrollingEnabled = ... (ใช้ใน Slider/ColorPicker) ควบคุมทุก ScrollingFrame ของแท็บนี้
        local Page = setmetatable({}, {__newindex = function(_, k, v)
            if k == "ScrollingEnabled" then
                for _, sf in ipairs(Scrolls) do sf.ScrollingEnabled = v end
            end
        end})

        local function Column(order, parent)
            local c = New("Frame", {Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = order}, parent)
            New("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, c)
            New("UIPadding", {PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 14)}, c)
            AutoOrder(c)
            return c
        end
        local Left, Right = Column(1, ScrollL), Column(2, ScrollR)

        local entry = {Btn = TabBtn, Page = PageGroup, Selected = false, Left = Left, Right = Right, Columns = colCount}
        entry.Name = name
        local isNarrow = nil
        function entry.SetNarrow(narrow)
            -- โหมด 1 คอลัมน์: ซ่อนคอลัมน์ขวาที่ว่าง (ไม่เหลือช่องว่างเปล่า)
            Right.Visible = entry.Columns ~= 1 or #Right:GetChildren() > 2
            if narrow == isNarrow then return end
            isNarrow = narrow
            Cols.Visible = not narrow
            PageScroll.Visible = narrow
            if narrow then
                Left.Size, Right.Size = UDim2.new(1, 0, 0, 0), UDim2.new(1, 0, 0, 0)
                Left.Parent, Right.Parent = Stack, Stack
            else
                Left.Size, Right.Size = UDim2.new(1, -6, 0, 0), UDim2.new(1, -6, 0, 0)
                Left.Parent, Right.Parent = ScrollL, ScrollR
            end
        end
        local function Paint(anim)
            local sel = entry.Selected
            local tc = sel and Theme.Text or Theme.Muted
            local bt = sel and 0 or 1
            local stt = sel and 0.1 or 1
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
                if tabIcon and not tabIcon:GetAttribute("Custom") then Tween(tabIcon, {[IconProp(tabIcon)] = tc}, 0.16) end
            else
                TabBtn.BackgroundTransparency = bt
                TabStroke.Transparency = stt
                TabLbl.TextColor3 = tc
                if tabIcon and not tabIcon:GetAttribute("Custom") then tabIcon[IconProp(tabIcon)] = tc end
            end
        end
        entry.Paint = Paint
        Themed(TabBtn, function() Paint(false) end)
        table.insert(Tabs, entry)
        Relayout()

        local Tab = {}
        local function Select()
            for _, t in ipairs(Tabs) do
                t.Selected = false
                t.Page.Visible = false
                t.Paint(true)
            end
            entry.Selected = true
            PageGroup.Position = UDim2.fromOffset(0, 16)
            PageGroup.Visible = true
            Tween(PageGroup, {Position = UDim2.new()}, 0.32, Enum.EasingStyle.Quint)
            Paint(true)
        end
        function Tab:Select() Select() end
        entry.Select = Select
        TabBtn.MouseButton1Click:Connect(Select)
        TabBtn.MouseEnter:Connect(function() if not entry.Selected then Tween(TabBtn, {BackgroundTransparency = 0.6}, 0.12) end end)
        TabBtn.MouseLeave:Connect(function() if not entry.Selected then Tween(TabBtn, {BackgroundTransparency = 1}, 0.12) end end)
        if #Tabs == 1 then Select() end

        --------------------------------------------------------------
        -- Elements (ใช้ได้ทั้งใน Section และเรียกผ่าน Tab ตรงๆ)
        --------------------------------------------------------------
        local function HasDesc(d) return d ~= nil and d ~= "" end
        -- ทำสำเนา options และให้ Title ใช้แทน Name ได้ (สไตล์ WindUI)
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

            -- ปุ่มลัด (Keybind) แบบฝังในแถว Toggle / Button
            -- ใช้: CreateToggle({Name=..., Keybind = Enum.KeyCode.G}) หรือ Keybind = true (ยังไม่ตั้งปุ่ม)
            -- กดปุ่มที่ตั้งไว้ = สั่งงานเหมือนกดแถวนั้น | คลิกป้ายปุ่มเพื่อเปลี่ยน | Esc = ยกเลิก | Backspace/Delete = ลบปุ่ม
            -- Flag ของปุ่มลัด = o.KeybindFlag หรือ (o.Flag .. "_Key") | callback เมื่อเปลี่ยน = o.KeybindChanged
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

            -- ปุ่ม: ค่าเริ่มต้น = ปุ่มขาวตัวอักษรเข้ม | Secondary = true → ปุ่มเข้มมีกรอบ | Icon = "plus" ไอคอนด้านขวา
            function E:CreateButton(o)
                o = N(o)
                o.Keybind = nil -- ปุ่ม (Button) ไม่รองรับปุ่มลัด
                local hasDesc = HasDesc(o.Desc)
                local secondary = o.Secondary == true
                -- ปุ่มหลัก = ไล่สี accent (Purple→Pink) ตามธีม | ปุ่ม Secondary = การ์ดเข้ม + ขอบเรืองเมื่อ hover
                local function lum(c) return 0.299 * c.R + 0.587 * c.G + 0.114 * c.B end
                local function fgC()
                    if secondary then return Theme.Text end
                    return lum(Theme.Purple) > 0.62 and Theme.Bg or Color3.new(1, 1, 1)
                end
                local function baseC() return secondary and Theme.Card or Color3.fromRGB(226, 226, 236) end
                local function hoverC() return secondary and Theme.CardHover or Color3.new(1, 1, 1) end
                local function pressC() return secondary and Theme.InputBg or Color3.fromRGB(170, 170, 188) end
                local fg = fgC()
                local hasKey = false -- ปิดระบบ keybind ของ Button แล้ว
                local btn = New("TextButton", {Size = UDim2.new(1, 0, 0, hasDesc and 42 or 30), BackgroundTransparency = 1, Text = "", AutoButtonColor = false}, content)
                local bg = New("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = baseC(), BorderSizePixel = 0}, btn)
                Corner(bg, 7)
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
                    Size = hasDesc and UDim2.new(1, 0, 0, 26) or UDim2.fromScale(1, 1), Position = UDim2.fromOffset(0, hasDesc and 4 or 0), Text = o.Name or "Button", Font = Fonts.Bold, TextSize = 12, TextColor3 = fg,
                    TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 2, TextTruncate = Enum.TextTruncate.AtEnd,
                }, btn)
                local descLbl
                if hasDesc then
                    descLbl = Txt({
                        Size = UDim2.new(1, 0, 0, 14), Position = UDim2.fromOffset(0, 26), Text = tostring(o.Desc), Font = Fonts.Regular,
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
                -- แถบเว้นขอบ 9px ซ้าย/ขวา เพื่อให้ปุ่มกลม (knob) ไม่ล้นออกนอกแถว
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
                    Visual(not dragging) -- ระหว่างลากไม่หน่วง ตามนิ้ว/เมาส์ทันที
                    if fire ~= false then Safe(o.Callback, val) end
                end
                function obj:Set(v) Set(v, true) end
                function obj:Get() return val end
                Register(o.Flag, function(v) Set(v, true) end)
                valBox.FocusLost:Connect(function()
                    local n = tonumber(valBox.Text:match("-?%d+%.?%d*"))
                    if n then Set(n, true) else Visual(false) end
                end)

                -- พื้นที่กดใหญ่ขึ้น: ทั้งความกว้างแถว สูง 32px ครอบแถบและปุ่มกลม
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
                        -- หน้ากำลังเลื่อน/ยังไหลตามแรงเฉื่อย → นิ้วที่แตะมาหยุดหน้า ไม่ใช่มาปรับค่า
                        if os.clock() - LastScroll < 0.15 then return end
                        pending, startP, tStart = input, PointerPos(input), os.clock()
                        -- กดค้างนิ่งๆ ~0.35 วิ = ตั้งใจจับสไลด์ → ลากได้ทุกทิศ
                        local mine = input
                        task.delay(0.35, function()
                            if pending == mine and not dragging and (PointerPos(mine) - startP).Magnitude < 6 then
                                Arm(mine)
                            end
                        end)
                    else
                        pending, startP, tStart = input, PointerPos(input), os.clock()
                        Arm(input) -- เมาส์: กดแล้วค่าเลื่อนไปที่เมาส์ทันที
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
                                pending = nil -- ปัดขึ้น/ลง (รวมเฉียงที่ไปทางตั้ง) = เลื่อนหน้า ยกเลิกสไลด์
                            elseif ax > 10 and ax >= ay * 2 then
                                Arm(input) -- ลากแนวนอนชัดเจนเท่านั้นถึงเริ่มสไลด์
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
                        -- แตะสั้นๆ บนมือถือ → กระโดดไปค่านั้น เฉพาะเมื่อ: แตะเร็ว, นิ้วนิ่ง, และหน้าไม่ได้เลื่อนระหว่างนั้น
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
                frame:Destroy() -- ใช้ TextBox แทนปุ่ม
                local box = New("TextBox", {
                    Size = UDim2.new(1, 0, 0, 26), Position = UDim2.fromOffset(0, 20), BackgroundColor3 = Theme.InputBg,
                    Text = tostring(o.Default or o.Value or ""), PlaceholderText = o.Placeholder or "Enter value", Font = Fonts.Regular, TextSize = 12,
                    TextColor3 = Theme.Text, PlaceholderColor3 = Theme.Muted, ClearTextOnFocus = false,
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                }, wrap)
                New("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 28)}, box)
                Corner(box, 7)
                bStroke = Stroke(box, Theme.Stroke, 1, 0.1)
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
                local chev = MakeIcon(header, "chevron-down", 14, Theme.Muted, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0)}, "▾")
                local cur = Txt({Size = UDim2.new(1, -34, 1, 0), Position = UDim2.fromOffset(10, 0), Font = Fonts.Regular, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd}, header)
                -- ลิสต์ตัวเลือกลอยใต้แถบ (อยู่บน RootGui จึงไม่โดนตัด/จมหน้าต่าง)
                local Pop = New("Frame", {Size = UDim2.fromOffset(100, 100), BackgroundColor3 = Theme.Card, BorderSizePixel = 0, Active = true, Visible = false, ZIndex = 200}, RootGui)
                Corner(Pop, 6)
                Stroke(Pop, Theme.Purple, 1)
                Themed(Pop, function() Pop.BackgroundColor3 = Theme.Card end)
                MakeIcon(Pop, "search", 14, Theme.Muted, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromOffset(9, 17)}, "⌕")
                local sBox = New("TextBox", {
                    Size = UDim2.new(1, -36, 0, 26), Position = UDim2.fromOffset(28, 4), BackgroundTransparency = 1, Font = Fonts.Regular,
                    TextSize = 12, TextColor3 = Theme.Text, PlaceholderText = "Select option", PlaceholderColor3 = Theme.Muted,
                    TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, Text = "",
                }, Pop)
                New("Frame", {Size = UDim2.new(1, -12, 0, 1), Position = UDim2.fromOffset(6, 34), BackgroundColor3 = Theme.Stroke, BorderSizePixel = 0}, Pop)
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
                    -- เปิดใต้แถบที่กด อยู่ในหน้าต่าง (พิกัดอิงจาก RootGui กัน inset ของมือถือ)
                    local origin = RootGui.AbsolutePosition
                    local hp = header.AbsolutePosition - origin
                    local hs = header.AbsoluteSize
                    local mp = Main.AbsolutePosition - origin
                    local ms = Main.AbsoluteSize
                    local sc = RootGui.AbsoluteSize
                    -- แถบเลื่อนออกนอกพื้นที่หน้าต่าง (ตอนเลื่อนหน้า) → ซ่อนลิสต์ไว้ก่อน
                    if hp.Y + hs.Y < mp.Y + 40 or hp.Y > mp.Y + ms.Y then
                        Pop.Visible = false
                        return
                    end
                    Pop.Visible = true
                    local n = 0
                    for _, b in pairs(buttons) do if b.Visible then n += 1 end end
                    local GAP, EDGE = 4, 8
                    local want = math.min(math.max(n, 1) * 30 + 48, MAXLIST + 48)
                    -- ความกว้างเท่าแถบ และไม่ให้ล้นขอบหน้าต่าง
                    local w = math.min(math.max(hs.X, 150), math.max(150, ms.X - EDGE * 2))
                    local x = math.clamp(hp.X, mp.X + EDGE, math.max(mp.X + EDGE, mp.X + ms.X - w - EDGE))
                    -- เปิดลงล่างก่อน ถ้าที่ไม่พอและด้านบนกว้างกว่าค่อยเปิดขึ้นบน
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
                    -- กันหลุดขอบจอ
                    h = math.min(h, sc.Y - EDGE * 2)
                    x = math.clamp(x, EDGE, math.max(EDGE, sc.X - w - EDGE))
                    y = math.clamp(y, EDGE, math.max(EDGE, sc.Y - h - EDGE))
                    Pop.Size = UDim2.fromOffset(w, h)
                    Pop.Position = UDim2.fromOffset(math.floor(x), math.floor(y))
                end
                local function Layout()
                    Pop.Visible = open
                    Place()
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
                Main:GetPropertyChangedSignal("Visible"):Connect(function() if open and not Main.Visible then open = false Layout() end end)
                PageGroup:GetPropertyChangedSignal("Visible"):Connect(function() if open and not PageGroup.Visible then open = false Layout() end end)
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

                local svBox = New("Frame", {Size = UDim2.new(1, 0, 0, 96), Position = UDim2.fromOffset(0, 34), BackgroundColor3 = Color3.fromHSV(h, 1, 1), BorderSizePixel = 0}, wrap)
                Corner(svBox, 8)
                local white = New("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, svBox)
                Corner(white, 8)
                New("UIGradient", {Transparency = NumberSequence.new(0, 1)}, white)
                local black = New("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0}, svBox)
                Corner(black, 8)
                New("UIGradient", {Rotation = 90, Transparency = NumberSequence.new(1, 0)}, black)
                local svCursor = New("Frame", {Size = UDim2.fromOffset(12, 12), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, ZIndex = 3}, svBox)
                Corner(svCursor, 6)
                Stroke(svCursor, Color3.new(1, 1, 1), 2)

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
                    svBox.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                    svCursor.Position = UDim2.fromScale(s, 1 - v)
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
                        s = math.clamp((p.X - svBox.AbsolutePosition.X) / svBox.AbsoluteSize.X, 0, 1)
                        v = 1 - math.clamp((p.Y - svBox.AbsolutePosition.Y) / svBox.AbsoluteSize.Y, 0, 1)
                    elseif active == "hue" then
                        h = math.clamp((p.X - hueBar.AbsolutePosition.X) / hueBar.AbsoluteSize.X, 0, 1)
                    end
                    Apply(true)
                end
                local releasePickSink
                local function Begin(which, input)
                    if IsPress(input) then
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

            -- ชื่อสั้นแบบ WindUI: Section:Button{} = Section:CreateButton{}
            for _, base in ipairs({"Toggle", "Slider", "Input", "Dropdown", "Keybind", "Colorpicker", "ProgressBar", "Button", "Paragraph", "Divider", "Space", "Label"}) do E[base] = E["Create" .. base] end
            return E
        end

        local secCount, current = 0, nil
        local function NewSection(title, side)
            if side == nil then side = (secCount % 2 == 0) and "Left" or "Right" end
            secCount += 1
            local col = (colCount ~= 1 and tostring(side):lower() == "right") and Right or Left
            local box = New("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Theme.Card, BorderSizePixel = 0}, col)
            Corner(box, 4)
            Stroke(box, Theme.Stroke, 1, 0.1)
            New("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder}, box)

            local head, chev
            local hasTitle = title ~= nil and title ~= ""
            if hasTitle then
                head = New("TextButton", {Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = 1}, box)
                local mk = New("Frame", {Size = UDim2.fromOffset(2, 10), Position = UDim2.new(0, 10, 0.5, -5), BackgroundColor3 = Theme.Purple, BorderSizePixel = 0}, head)
                Accent(mk, "BackgroundColor3", "Purple")
                Txt({Size = UDim2.new(1, -44, 1, 0), Position = UDim2.fromOffset(20, 0), Text = string.upper(title), Font = Fonts.Bold, TextColor3 = Theme.Text, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd}, head)
                New("Frame", {Size = UDim2.new(1, -20, 0, 1), Position = UDim2.new(0, 10, 1, -1), BackgroundColor3 = Theme.Stroke, BackgroundTransparency = 0.25, BorderSizePixel = 0}, head)
                chev = MakeIcon(head, "chevron-down", 14, Theme.Muted, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0)}, "▾")
            end
            local content = New("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 2}, box)
            New("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), PaddingTop = UDim.new(0, hasTitle and 8 or 10), PaddingBottom = UDim.new(0, 10)}, content)
            New("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, content)
            AutoOrder(content)

            if head then
                local openSec = true
                head.MouseButton1Click:Connect(function()
                    openSec = not openSec
                    content.Visible = openSec
                    if chev then Tween(chev, {Rotation = openSec and 0 or -90}, 0.18) end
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
        -- Tab:Section({Title = "Combat", Side = "Left"}) หรือ Tab:Section("Combat", "Left")
        function Tab:Section(o, side)
            if type(o) == "table" then return NewSection(o.Title or o.Name, o.Side or side) end
            return NewSection(o, side)
        end
        function Tab:SetColumns(n)
            entry.Columns = (n == 1) and 1 or 2
            colCount = entry.Columns
            Relayout()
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

    --==================================================================
    -- API แบบ WindUI (ไม่ต้องมีคำว่า Create)
    --==================================================================
    -- Win:Tab({Title = "Main", Icon = "home", Columns = 2})
    function Win:Tab(o, icon, tabOpts)
        if type(o) == "table" then
            local to = tabOpts or {}
            if o.Columns ~= nil then to = {Columns = o.Columns} end
            return Win:CreateTab(o.Title or o.Name or "Tab", o.Icon, to)
        end
        return Win:CreateTab(o, icon, tabOpts)
    end
    -- Win:Category("Main") หรือ Win:Category({Title = "Main"})
    function Win:Category(o)
        return Win:CreateCategory(type(o) == "table" and (o.Title or o.Name) or o)
    end
    -- Win:SelectTab(1) เลือกแท็บตามลำดับที่สร้าง
    function Win:SelectTab(i)
        local t = Tabs[i]
        if t and t.Select then t.Select() end
    end
    function Win:Dialog(o) CrystalUI:Dialog(o) end
    -- Win:SetTheme("Dark") หรือ Win:SetTheme({Purple = Color3...})
    function Win:SetTheme(t)
        if type(t) == "string" then return CrystalUI:SetThemePreset(t) end
        CrystalUI:SetTheme(t)
    end

    --==================================================================
    -- Config system
    --==================================================================
    local folderName = (tostring(opts.ConfigFolder or opts.Title or "Default"):gsub('[\\/:*?"<>|]', ""))
    local ConfigDir = "CrystalUI/" .. folderName

    local function CleanName(n)
        n = tostring(n or ""):gsub('[\\/:*?"<>|]', "")
        return n ~= "" and n or nil
    end

    local function Serialize()
        local out = {}
        for flag, value in pairs(Win.Flags) do out[flag] = EncodeValue(value) end
        for flag, value in pairs(PendingCfg) do out[flag] = value end -- ค่าที่ยังรอ element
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
        -- Auto load / auto save (เก็บแยกจากไฟล์ config จะได้ไม่ปนในรายชื่อ)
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
                -- เซฟทุกครั้งที่มีการเปลี่ยน (รวมการเปลี่ยนที่เกิดในเฟรมเดียวกันเป็นครั้งเดียว)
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
            SetAutoSave(true, true) -- ตอนเปิดสคริปต์ ไม่เซฟทับไฟล์เดิมด้วยค่าเริ่มต้น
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
        return tab
    end
    -- ชื่อเก่ายังใช้ได้ แต่ทั้งหมดรวมเป็นแท็บ Settings แท็บเดียว
    Win.AddConfigsTab = Win.AddSettingsTab
    Win.AddThemesTab = Win.AddSettingsTab

    return Win
end

return CrystalUI