--!native
--[[
    Crystal Spy - ดัดแปลงจาก SimpleSpy V3 (78n, ต้นฉบับ V2 โดย exx)
    https://github.com/78n/SimpleSpy
    สัญญาอนุญาต CC BY-NC 4.0 https://creativecommons.org/licenses/by-nc/4.0/
    สิ่งที่แก้: เปลี่ยนชื่อ, UI ใหม่, จัดหมวดหมู่, รวมรีโมทซ้ำ, กรองสแปม
]]

if getgenv().CrystalSpyExecuted and type(getgenv().CrystalSpyShutdown) == "function" then
    getgenv().CrystalSpyShutdown()
end

local realconfigs = {
    logcheckcaller = false,
    autoblock = false,
    funcEnabled = true,
    advancedinfo = false,
    --logreturnvalues = false,
    supersecretdevtoggle = false
}

local configs = newproxy(true)
local configsmetatable = getmetatable(configs)

configsmetatable.__index = function(self,index)
    return realconfigs[index]
end

local oth = syn and syn.oth
local unhook = oth and oth.unhook
local hook = oth and oth.hook

local lower = string.lower
local byte = string.byte
local round = math.round
local running = coroutine.running
local resume = coroutine.resume
local status = coroutine.status
local yield = coroutine.yield
local create = coroutine.create
local close = coroutine.close
local OldDebugId = game.GetDebugId
local info = debug.info

local IsA = game.IsA
local tostring = tostring
local tonumber = tonumber
local delay = task.delay
local spawn = task.spawn
local clear = table.clear
local clone = table.clone

local function blankfunction(...)
    return ...
end

local get_thread_identity = (syn and syn.get_thread_identity) or getidentity or getthreadidentity
local set_thread_identity = (syn and syn.set_thread_identity) or setidentity
local islclosure = islclosure or is_l_closure
local threadfuncs = (get_thread_identity and set_thread_identity and true) or false

local getinfo = getinfo or blankfunction
local getupvalues = getupvalues or debug.getupvalues or blankfunction
local getconstants = getconstants or debug.getconstants or blankfunction

local getcustomasset = getsynasset or getcustomasset
local getcallingscript = getcallingscript or blankfunction
local newcclosure = newcclosure or blankfunction
local clonefunction = clonefunction or blankfunction
local cloneref = cloneref or blankfunction
local request = request or syn and syn.request
local makewritable = makewriteable or function(tbl)
    setreadonly(tbl,false)
end
local makereadonly = makereadonly or function(tbl)
    setreadonly(tbl,true)
end
local isreadonly = isreadonly or table.isfrozen

local setclipboard = setclipboard or toclipboard or set_clipboard or (Clipboard and Clipboard.set) or function(...)
    return ErrorPrompt("Attempted to set clipboard: "..(...),true)
end

local hookmetamethod = hookmetamethod or (makewriteable and makereadonly and getrawmetatable) and function(obj: object, metamethod: string, func: Function)
    local old = getrawmetatable(obj)

    if hookfunction then
        return hookfunction(old[metamethod],func)
    else
        local oldmetamethod = old[metamethod]
        makewriteable(old)
        old[metamethod] = func
        makereadonly(old)
        return oldmetamethod
    end
end

local function Create(instance, properties, children)
    local obj = Instance.new(instance)

    for i, v in next, properties or {} do
        obj[i] = v
        for _, child in next, children or {} do
            child.Parent = obj;
        end
    end
    return obj;
end

local function SafeGetService(service)
    return cloneref(game:GetService(service))
end

local function Search(logtable,tbl)
    table.insert(logtable,tbl)
    
    for i,v in tbl do
        if type(v) == "table" then
            return table.find(logtable,v) ~= nil or Search(v)
        end
    end
end

local function IsCyclicTable(tbl)
    local checkedtables = {}

    local function SearchTable(tbl)
        table.insert(checkedtables,tbl)
        
        for i,v in next, tbl do -- Stupid mistake on my part thanks 59it for pointing it out
            if type(v) == "table" then
                return table.find(checkedtables,v) and true or SearchTable(v)
            end
        end
    end

    return SearchTable(tbl)
end

local function deepclone(args: table, copies: table): table
    local copy = nil
    copies = copies or {}

    if type(args) == 'table' then
        if copies[args] then
            copy = copies[args]
        else
            copy = {}
            copies[args] = copy
            for i, v in next, args do
                copy[deepclone(i, copies)] = deepclone(v, copies)
            end
        end
    elseif typeof(args) == "Instance" then
        copy = cloneref(args)
    else
        copy = args
    end
    return copy
end

local function rawtostring(userdata)
    if type(userdata) == "table" or typeof(userdata) == "userdata" then
        local rawmetatable = getrawmetatable(userdata)
        local cachedstring = rawmetatable and rawget(rawmetatable, "__tostring")

        if cachedstring then
            local wasreadonly = isreadonly(rawmetatable)
            if wasreadonly then
                makewritable(rawmetatable)
            end
            rawset(rawmetatable, "__tostring", nil)
            local safestring = tostring(userdata)
            rawset(rawmetatable, "__tostring", cachedstring)
            if wasreadonly then
                makereadonly(rawmetatable)
            end
            return safestring
        end
    end
    return tostring(userdata)
end

local CoreGui = SafeGetService("CoreGui")
local Players = SafeGetService("Players")
local RunService = SafeGetService("RunService")
local UserInputService = SafeGetService("UserInputService")
local TweenService = SafeGetService("TweenService")
local ContentProvider = SafeGetService("ContentProvider")
local TextService = SafeGetService("TextService")
local http = SafeGetService("HttpService")
local GuiInset = game:GetService("GuiService"):GetGuiInset() :: Vector2 -- pulled from rewrite

local function jsone(str) return http:JSONEncode(str) end
local function jsond(str)
    local suc,err = pcall(http.JSONDecode,http,str)
    return suc and err or suc
end

function ErrorPrompt(Message,state)
    if getrenv then
        local ErrorPrompt = getrenv().require(CoreGui:WaitForChild("RobloxGui"):WaitForChild("Modules"):WaitForChild("ErrorPrompt")) -- File can be located in your roblox folder (C:\Users\%Username%\AppData\Local\Roblox\Versions\whateverversionitis\ExtraContent\scripts\CoreScripts\Modules)
        local prompt = ErrorPrompt.new("Default",{HideErrorCode = true})
        local ErrorStoarge = Create("ScreenGui",{Parent = CoreGui,ResetOnSpawn = false})
        local thread = state and running()
        prompt:setParent(ErrorStoarge)
        prompt:setErrorTitle("Crystal Spy Error")
        prompt:updateButtons({{
            Text = "Proceed",
            Callback = function()
                prompt:_close()
                ErrorStoarge:Destroy()
                if thread then
                    resume(thread)
                end
            end,
            Primary = true
        }}, 'Default')
        prompt:_open(Message)
        if thread then
            yield(thread)
        end
    else
        warn(Message)
    end
end

local Highlight = (isfile and loadfile and isfile("Highlight.lua") and loadfile("Highlight.lua")()) or loadstring(game:HttpGet("https://raw.githubusercontent.com/78n/SimpleSpy/main/Highlight.lua"))()
local LazyFix = loadstring(game:HttpGet("https://raw.githubusercontent.com/78n/Roblox/refs/heads/main/Lua/Libraries/DataToCode/DataToCode.luau"))() -- Very lazy fix as I'm legit just pasting it from the rewrite

local SimpleSpy3 = Create("ScreenGui", {Name = "CrystalSpy", ResetOnSpawn = false})
local Storage = Create("Folder", {})
--- The event currently selected.Log (defaults to nil)
local selected = nil
--- The blacklist (can be a string name or the Remote Instance)
local blacklist = {}
--- The block list (can be a string name or the Remote Instance)
local blocklist = {}
--- Whether or not to add getNil function
local getNil = false
--- Array of remotes (and original functions) connected to
local connectedRemotes = {}
--- True = hookfunction, false = namecall
local toggle = false
--- used to prevent recursives
local prevTables = {}
--- used for hookfunction
getgenv().SIMPLESPYCONFIG_MaxRemotes = 300
local indent = 4
local scheduled = {}
local schedulerconnect
local SimpleSpy = {}
local topstr = ""
local bottomstr = ""
local codebox
local p
local getnilrequired = false



local connections = {}
local DecompiledScripts = {}
local generation = {}
local running_threads = {}
local originalnamecall

local remoteEvent = Instance.new("RemoteEvent",Storage)
local unreliableRemoteEvent = Instance.new("UnreliableRemoteEvent")
local remoteFunction = Instance.new("RemoteFunction",Storage)
local NamecallHandler = Instance.new("BindableEvent",Storage)
local IndexHandler = Instance.new("BindableEvent",Storage)
local GetDebugIdHandler = Instance.new("BindableFunction",Storage) --Thanks engo for the idea of using BindableFunctions

local originalEvent = remoteEvent.FireServer
local originalUnreliableEvent = unreliableRemoteEvent.FireServer
local originalFunction = remoteFunction.InvokeServer
local GetDebugIDInvoke = GetDebugIdHandler.Invoke

function GetDebugIdHandler.OnInvoke(obj: Instance) -- To avoid having to set thread identity and ect
    return OldDebugId(obj)
end

local function ThreadGetDebugId(obj: Instance): string 
    return GetDebugIDInvoke(GetDebugIdHandler,obj) -- indexing to avoid having to setnamecall later
end

local synv3 = false

if syn and identifyexecutor then
    local _, version = identifyexecutor()
    if (version and version:sub(1, 2) == 'v3') then
        synv3 = true
    end
end

xpcall(function()
    if isfile and readfile and isfolder and makefolder then
        local cachedconfigs = isfile("CrystalSpy//Settings.json") and jsond(readfile("CrystalSpy//Settings.json"))

        if cachedconfigs then
            for i,v in next, realconfigs do
                if cachedconfigs[i] == nil then
                    cachedconfigs[i] = v
                end
            end
            realconfigs = cachedconfigs
        end

        if not isfolder("CrystalSpy") then
            makefolder("CrystalSpy")
        end
        if not isfolder("CrystalSpy//Assets") then
            makefolder("CrystalSpy//Assets")
        end
        if not isfile("CrystalSpy//Settings.json") then
            writefile("CrystalSpy//Settings.json",jsone(realconfigs))
        end

        configsmetatable.__newindex = function(self,index,newindex)
            realconfigs[index] = newindex
            writefile("CrystalSpy//Settings.json",jsone(realconfigs))
        end
    else
        configsmetatable.__newindex = function(self,index,newindex)
            realconfigs[index] = newindex
        end
    end
end,function(err)
    ErrorPrompt(("An error has occured: (%s)"):format(err))
end)

local function logthread(thread: thread)
    table.insert(running_threads,thread)
end

---------------------------------------------------------------- หน้าตา
local T = {
    bg = Color3.fromRGB(24, 27, 34), side = Color3.fromRGB(30, 34, 43),
    raised = Color3.fromRGB(40, 45, 57), line = Color3.fromRGB(52, 58, 73),
    text = Color3.fromRGB(232, 236, 244), dim = Color3.fromRGB(143, 152, 171),
    accent = Color3.fromRGB(94, 200, 232), good = Color3.fromRGB(108, 206, 140),
    bad = Color3.fromRGB(236, 102, 114), event = Color3.fromRGB(240, 196, 92),
    func = Color3.fromRGB(167, 139, 250), unreliable = Color3.fromRGB(244, 142, 96),
}
local W, H, BAR = 640, 380, 40

local function corner(o, r) Create("UICorner", {Parent = o, CornerRadius = UDim.new(0, r or 6)}) return o end
local function box(parent, props)
    props.Parent = parent
    props.BorderSizePixel = 0
    return Create("Frame", props)
end
local function label(parent, text, props)
    local p = {Parent = parent, Text = text, BackgroundTransparency = 1, Font = Enum.Font.Gotham,
        TextSize = 13, TextColor3 = T.text, TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd}
    for k, v in next, props do p[k] = v end
    return Create("TextLabel", p)
end
local function button(parent, text, props, onClick)
    local p = {Parent = parent, Text = text, AutoButtonColor = true, BorderSizePixel = 0,
        BackgroundColor3 = T.raised, Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = T.text}
    for k, v in next, props do p[k] = v end
    local b = corner(Create("TextButton", p))
    if onClick then
        b.MouseButton1Click:Connect(function()
            logthread(running())
            onClick(b)
        end)
    end
    return b
end
local function row(parent, y, h)
    local f = box(parent, {BackgroundTransparency = 1, Position = UDim2.new(0, 8, 0, y), Size = UDim2.new(1, -16, 0, h)})
    Create("UIListLayout", {Parent = f, FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder})
    return f
end

local Background = corner(box(SimpleSpy3, {BackgroundColor3 = T.bg, ClipsDescendants = true,
    Position = UDim2.fromOffset(120, 80), Size = UDim2.fromOffset(W, H)}), 10)
Create("UIStroke", {Parent = Background, Color = T.line})
local Scale = Create("UIScale", {Parent = Background})

local TopBar = box(Background, {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, BAR), Active = true})
label(TopBar, "◆  Crystal Spy", {Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = T.accent,
    Position = UDim2.fromOffset(14, 0), Size = UDim2.new(0, 160, 1, 0)})

local LeftPanel = box(Background, {BackgroundColor3 = T.side, Position = UDim2.fromOffset(0, BAR), Size = UDim2.new(0, 230, 1, -BAR)})
local SearchBox = corner(Create("TextBox", {Parent = LeftPanel, BackgroundColor3 = T.raised, BorderSizePixel = 0,
    Position = UDim2.fromOffset(8, 8), Size = UDim2.new(1, -16, 0, 28), Font = Enum.Font.Gotham, TextSize = 13,
    TextColor3 = T.text, PlaceholderText = "ค้นหาชื่อรีโมท", PlaceholderColor3 = T.dim, Text = "", ClearTextOnFocus = false}))
local Tabs1, Tabs2 = row(LeftPanel, 42, 24), row(LeftPanel, 70, 24)
local LogList = Create("ScrollingFrame", {Parent = LeftPanel, BackgroundTransparency = 1, BorderSizePixel = 0,
    Position = UDim2.fromOffset(8, 102), Size = UDim2.new(1, -12, 1, -108), CanvasSize = UDim2.new(), ScrollBarThickness = 3})
local UIListLayout = Create("UIListLayout", {Parent = LogList, Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder})
UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    LogList.CanvasSize = UDim2.fromOffset(0, UIListLayout.AbsoluteContentSize.Y / Scale.Scale)
end)
local EmptyHint = label(LeftPanel, "ยังไม่มีรีโมทในหมวดนี้", {TextColor3 = T.dim, TextXAlignment = Enum.TextXAlignment.Center,
    Position = UDim2.fromOffset(8, 130), Size = UDim2.new(1, -16, 0, 20)})

local RightPanel = box(Background, {BackgroundTransparency = 1, Position = UDim2.fromOffset(230, BAR), Size = UDim2.new(1, -230, 1, -BAR)})
local CodeBox = box(RightPanel, {BackgroundColor3 = Color3.fromRGB(40, 44, 52), Position = UDim2.fromOffset(8, 8),
    Size = UDim2.new(1, -16, 1, -112), ClipsDescendants = true})
local ActionTabs = row(RightPanel, H - BAR - 96, 24)
local Actions = box(RightPanel, {BackgroundTransparency = 1, Position = UDim2.fromOffset(8, H - BAR - 66), Size = UDim2.new(1, -16, 0, 36)})
-- ใช้ชื่อ TextLabel ต่อเพื่อให้โค้ดส่วนปุ่มเรียกง่าย: แถบบอกสถานะด้านล่าง
local TextLabel = label(RightPanel, "เลือกรีโมทจากรายการด้านซ้าย", {TextColor3 = T.dim, TextSize = 12,
    Position = UDim2.new(0, 10, 1, -26), Size = UDim2.new(1, -20, 0, 22)})

local function ThreadIsNotDead(thread: thread): boolean
    return not status(thread) == "dead"
end

---------------------------------------------------------------- รายการรีโมท (รวมตัวเดียวกันเป็นแถวเดียว)
local SPAM_CALLS, SPAM_WINDOW = 8, 2 -- ยิงเกิน 8 ครั้งใน 2 วินาที = สแปม
local entries, entryCount, order = {}, 0, 0
local currentTab = "all"
local tabButtons = {}

local function passes(e)
    local query = lower(SearchBox.Text)
    if query ~= "" and not lower(e.Name):find(query, 1, true) then return false end
    if currentTab == "spam" then return e.spam end
    if currentTab == "pinned" then return e.pinned end
    if e.spam and not e.pinned then return false end
    return currentTab == "all" or currentTab == e.kind
end

local function refreshList()
    local shown, spam = 0, 0
    for _, e in next, entries do
        e.Log.Visible = passes(e)
        if e.Log.Visible then shown += 1 end
        if e.spam then spam += 1 end
    end
    EmptyHint.Visible = shown == 0
    tabButtons.spam.Text = spam > 0 and ("สแปม " .. spam) or "สแปม"
end

local function addTab(parent, key, text)
    tabButtons[key] = button(parent, text, {Size = UDim2.new(1/3, -3, 1, 0)}, function()
        currentTab = key
        for k, b in next, tabButtons do
            b.BackgroundColor3 = k == key and T.accent or T.raised
            b.TextColor3 = k == key and T.bg or T.text
        end
        refreshList()
    end)
end
addTab(Tabs1, "all", "ทั้งหมด")
addTab(Tabs1, "event", "Event")
addTab(Tabs1, "function", "Function")
addTab(Tabs2, "unreliable", "Unreliable")
addTab(Tabs2, "pinned", "ปักหมุด")
addTab(Tabs2, "spam", "สแปม")
tabButtons.all.BackgroundColor3, tabButtons.all.TextColor3 = T.accent, T.bg
SearchBox:GetPropertyChangedSignal("Text"):Connect(refreshList)

local function showScript(e)
    local ok, result = pcall(genScript, e.Remote, e.args)
    result = ok and result or ("-- สร้างสคริปต์ไม่สำเร็จ: " .. tostring(result))
    if e.Blocked then result = "-- รีโมทนี้ถูกบล็อก ไม่ได้ส่งถึงเซิร์ฟเวอร์\n\n" .. result end
    e.GenScript = result
    codebox:setRaw(result)
end

local function select_(e)
    if selected then selected.Button.BackgroundColor3 = T.side end
    selected = e
    e.Button.BackgroundColor3 = T.raised
    showScript(e)
    TextLabel.Text = ("%s  ยิงแล้ว %d ครั้ง (แสดงค่าครั้งล่าสุดตอนที่กด)"):format(e.Name, e.count)
end

local function removeOldest()
    local oldestId, oldest
    for id, e in next, entries do
        if e ~= selected and not e.pinned and (not oldest or e.order < oldest.order) then
            oldestId, oldest = id, e
        end
    end
    if oldest then
        oldest.Log:Destroy()
        entries[oldestId] = nil
        entryCount -= 1
    end
end

local function newEntry(kind, data)
    order += 1
    local color = kind == "function" and T.func or kind == "unreliable" and T.unreliable or T.event
    local holder = box(LogList, {BackgroundTransparency = 1, Size = UDim2.new(1, -4, 0, 30), LayoutOrder = -order})
    local e = {Name = data.remote.Name, Remote = data.remote, kind = kind, order = order, count = 0,
        times = {}, spam = false, pinned = false, Log = holder}
    e.Button = button(holder, "", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = T.side}, function() select_(e) end)
    corner(box(e.Button, {BackgroundColor3 = color, Position = UDim2.fromOffset(6, 8), Size = UDim2.fromOffset(3, 14)}), 2)
    label(e.Button, e.Name, {Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -64, 1, 0)})
    e.Counter = label(e.Button, "", {TextColor3 = T.dim, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right,
        Position = UDim2.new(1, -46, 0, 0), Size = UDim2.fromOffset(40, 30)})
    return e
end

function remoteHandler(data)
    local method, remote = lower(data.method), data.remote
    local kind
    if remote:IsA("RemoteFunction") then
        if method == "invokeserver" then kind = "function" end
    elseif method == "fireserver" then
        kind = remote:IsA("UnreliableRemoteEvent") and "unreliable" or "event"
    end
    if not kind then return end

    local e = entries[data.id]
    if e and e.spam and configs.autoblock and not e.pinned then return end
    local isNew = not e
    if isNew then
        if entryCount >= getgenv().SIMPLESPYCONFIG_MaxRemotes then removeOldest() end
        e = newEntry(kind, data)
        entries[data.id] = e
        entryCount += 1
    end

    e.count += 1
    e.args, e.Function, e.Source = data.args, data.infofunc, data.callingscript
    e.metamethod, e.Blocked, e.FunctionText = data.metamethod, data.blockcheck, nil
    e.Counter.Text = e.count > 1 and ("x" .. (e.count > 999 and "999+" or e.count)) or ""

    local now = tick()
    table.insert(e.times, now)
    while e.times[1] and now - e.times[1] > SPAM_WINDOW do table.remove(e.times, 1) end
    local becameSpam = not e.spam and #e.times > SPAM_CALLS
    if becameSpam then e.spam = true end
    if isNew or becameSpam then refreshList() end
end

---------------------------------------------------------------- ปุ่มคำสั่ง แยกตามหมวด
local pages, pageButtons = {}, {}
local function showPage(name)
    for k, page in next, pages do
        page.Visible = k == name
        pageButtons[k].BackgroundColor3 = k == name and T.line or T.bg
    end
end
local function addPage(name)
    pageButtons[name] = button(ActionTabs, name, {Size = UDim2.new(0.25, -3, 1, 0), BackgroundColor3 = T.bg}, function() showPage(name) end)
    pages[name] = row(Actions, 0, 36)
    pages[name].Position, pages[name].Size = UDim2.new(), UDim2.fromScale(1, 1)
    return function(text, onClick)
        return button(pages[name], text, {Size = UDim2.new(0.25, -3, 1, 0), TextWrapped = true}, onClick)
    end
end
local function need()
    if not selected then TextLabel.Text = "เลือกรีโมทก่อน" end
    return selected
end
local function copy(text)
    setclipboard(text)
    TextLabel.Text = "คัดลอกแล้ว"
end

local use = addPage("ใช้งาน")
use("คัดลอกโค้ด", function() copy(codebox:getString()) end)
use("คัดลอก path", function() local e = need() if e then copy(v2s(e.Remote)) end end)
use("ยิงซ้ำ", function()
    local e = need()
    if not e then return end
    TextLabel.Text = "กำลังยิง..."
    local ok, err = pcall(function()
        if e.Remote:IsA("RemoteFunction") then
            e.Remote:InvokeServer(unpack(e.args))
        else
            e.Remote:FireServer(unpack(e.args))
        end
    end)
    TextLabel.Text = ok and "ยิงแล้ว" or ("ผิดพลาด: " .. tostring(err))
end)
use("ปักหมุด", function()
    local e = need()
    if not e then return end
    e.pinned = not e.pinned
    TextLabel.Text = e.pinned and "ปักหมุดแล้ว" or "เลิกปักหมุดแล้ว"
    refreshList()
end)

local inspect = addPage("ตรวจสอบ")
inspect("สคริปต์ต้นทาง", function()
    local e = need()
    if not e then return end
    local source = e.Source or (e.Function and rawget(getfenv(e.Function), "script"))
    if source then copy(v2s(source)) else TextLabel.Text = "หาสคริปต์ไม่เจอ" end
end)
inspect("ข้อมูลฟังก์ชัน", function()
    local e = need()
    if not e then return end
    local func = e.Function
    if type(func) ~= "function" then TextLabel.Text = "ไม่มีข้อมูล (เปิด 'เก็บข้อมูลฟังก์ชัน' ก่อน)" return end
    codebox:setRaw("-- กำลังสร้างข้อมูล...")
    RunService.Heartbeat:Wait()
    local lclosure = islclosure(func)
    local details = {
        info = getinfo(func),
        constants = lclosure and deepclone(getconstants(func)) or "C closure",
        upvalues = deepclone(getupvalues(func)),
        script = {SourceScript = rawget(getfenv(func), "script") or "nil", CallingScript = e.Source or "nil"},
    }
    if configs.advancedinfo then
        details.metamethod = e.metamethod
        details.protos = lclosure and getprotos(func) or "C closure"
        details.remoteDebugId = ThreadGetDebugId(e.Remote)
    end
    codebox:setRaw(v2v({functionInfo = details}))
    TextLabel.Text = "เสร็จแล้ว"
end)
inspect("Decompile", function()
    local e = need()
    if not e then return end
    if not decompile then TextLabel.Text = "executor นี้ไม่มี decompile" return end
    if not e.Source then TextLabel.Text = "หาสคริปต์ไม่เจอ" return end
    codebox:setRaw("-- กำลัง decompile...")
    local ok, result = pcall(function()
        DecompiledScripts[e.Source] = DecompiledScripts[e.Source] or decompile(e.Source)
        return DecompiledScripts[e.Source]
    end)
    codebox:setRaw(ok and result or ("--[[ " .. tostring(result) .. " ]]"))
end)
inspect("ดูโค้ดล่าสุด", function() local e = need() if e then select_(e) end end)

local filter = addPage("กรอง")
filter("ซ่อนตัวนี้", function()
    local e = need()
    if e then blacklist[ThreadGetDebugId(e.Remote)] = true TextLabel.Text = "จะไม่บันทึกรีโมทนี้อีก" end
end)
filter("ซ่อนชื่อนี้", function()
    local e = need()
    if e then blacklist[e.Name] = true TextLabel.Text = "จะไม่บันทึกรีโมทชื่อนี้อีก" end
end)
filter("บล็อกตัวนี้", function()
    local e = need()
    if e then blocklist[ThreadGetDebugId(e.Remote)] = true TextLabel.Text = "บล็อกไม่ให้ส่งแล้ว" end
end)
filter("ล้างตัวกรอง", function()
    clear(blacklist)
    clear(blocklist)
    TextLabel.Text = "ยกเลิกการซ่อนและบล็อกทั้งหมดแล้ว"
end)

local settings = addPage("ตั้งค่า")
local function option(text, key)
    local function title() return text .. (configs[key] and ": เปิด" or ": ปิด") end
    local b = settings(title(), function(b)
        configs[key] = not configs[key]
        b.Text = title()
    end)
    b.TextSize = 11
end
option("ไม่เก็บสแปม", "autoblock")
option("เก็บข้อมูลฟังก์ชัน", "funcEnabled")
option("ข้อมูลละเอียด", "advancedinfo")
option("ดักของ executor", "logcheckcaller")
showPage("ใช้งาน")

---------------------------------------------------------------- แถบบน
local spyButton = button(TopBar, "", {Position = UDim2.new(1, -250, 0, 8), Size = UDim2.fromOffset(96, 24)})
local function paintSpy()
    spyButton.Text = toggle and "● กำลังดัก" or "หยุดอยู่"
    spyButton.TextColor3 = toggle and T.good or T.bad
end
spyButton.MouseButton1Click:Connect(function() toggleSpyMethod() paintSpy() end)
button(TopBar, "ล้าง", {Position = UDim2.new(1, -148, 0, 8), Size = UDim2.fromOffset(60, 24)}, function()
    for _, e in next, entries do e.Log:Destroy() end
    clear(entries)
    entryCount, selected = 0, nil
    codebox:setRaw("")
    refreshList()
    TextLabel.Text = "ล้างรายการแล้ว"
end)
local minimized = false
button(TopBar, "–", {Position = UDim2.new(1, -68, 0, 8), Size = UDim2.fromOffset(26, 24)}, function()
    minimized = not minimized
    TweenService:Create(Background, TweenInfo.new(0.2), {Size = UDim2.fromOffset(W, minimized and BAR or H)}):Play()
end)
local closeButton = button(TopBar, "X", {Position = UDim2.new(1, -36, 0, 8), Size = UDim2.fromOffset(26, 24)})

-- ลากหน้าต่าง (เมาส์และจอสัมผัส), ย่อให้พอดีจอ, RightShift ซ่อน/แสดง
local dragInput, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragInput, dragStart, startPos = input, input.Position, Background.Position
    end
end)
local function connectUI()
    table.insert(connections, UserInputService.InputChanged:Connect(function(input)
        if dragInput and (input == dragInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local d = input.Position - dragStart
            Background.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end))
    table.insert(connections, UserInputService.InputEnded:Connect(function(input)
        if input == dragInput or input.UserInputType == Enum.UserInputType.MouseButton1 then dragInput = nil end
    end))
    table.insert(connections, UserInputService.InputBegan:Connect(function(input, processed)
        if not processed and input.KeyCode == Enum.KeyCode.RightShift then SimpleSpy3.Enabled = not SimpleSpy3.Enabled end
    end))
    local view = workspace.CurrentCamera.ViewportSize
    Scale.Scale = math.min(1, (view.X - 16) / W, (view.Y - 60) / H)
    Background.Position = UDim2.fromOffset(math.max(8, (view.X - W * Scale.Scale) / 2), math.max(8, (view.Y - H * Scale.Scale) / 2 - 20))
end

--- Generates a script from the provided arguments (first has to be remote path)
function genScript(remote, args)
    prevTables = {}
    local gen = ""
    if #args > 0 then
        xpcall(function()
            gen = "local args = "..LazyFix.Convert(args, true) .. "\n"
        end,function(err)
            gen ..= "-- An error has occured:\n--"..err.."\n-- TableToString failure! Reverting to legacy functionality (results may vary)\nlocal args = {"
            xpcall(function()
                for i, v in next, args do
                    if type(i) ~= "Instance" and type(i) ~= "userdata" then
                        gen = gen .. "\n    [object] = "
                    elseif type(i) == "string" then
                        gen = gen .. '\n    ["' .. i .. '"] = '
                    elseif type(i) == "userdata" and typeof(i) ~= "Instance" then
                        gen = gen .. "\n    [" .. string.format("nil --[[%s]]", typeof(v)) .. ")] = "
                    elseif type(i) == "userdata" then
                         gen = gen .. "\n    [game." .. i:GetFullName() .. ")] = "
                    end
                    if type(v) ~= "Instance" and type(v) ~= "userdata" then
                        gen = gen .. "object"
                    elseif type(v) == "string" then
                        gen = gen .. '"' .. v .. '"'
                    elseif type(v) == "userdata" and typeof(v) ~= "Instance" then
                        gen = gen .. string.format("nil --[[%s]]", typeof(v))
                    elseif type(v) == "userdata" then
                        gen = gen .. "game." .. v:GetFullName()
                    end
                end
                gen ..= "\n}\n\n"
            end,function()
                gen ..= "}\n-- Legacy tableToString failure! Unable to decompile."
            end)
        end)
        if not remote:IsDescendantOf(game) and not getnilrequired then
            gen = "function getNil(name,class) for _,v in next, getnilinstances()do if v.ClassName==class and v.Name==name then return v;end end end\n\n" .. gen
        end
        if remote:IsA("RemoteEvent") or remote:IsA("UnreliableRemoteEvent") then
            gen ..= LazyFix.ConvertKnown("Instance", remote) .. ":FireServer(unpack(args))"
        elseif remote:IsA("RemoteFunction") then
            gen = gen .. LazyFix.ConvertKnown("Instance", remote) .. ":InvokeServer(unpack(args))"
        end
    else
        if remote:IsA("RemoteEvent") or remote:IsA("UnreliableRemoteEvent") then
            gen ..= LazyFix.ConvertKnown("Instance", remote) .. ":FireServer()"
        elseif remote:IsA("RemoteFunction") then
            gen ..= LazyFix.ConvertKnown("Instance", remote) .. ":InvokeServer()"
        end
    end
    prevTables = {}
    return gen
end

--- value-to-string: value, string (out), level (indentation), parent table, var name, is from tovar
local CustomGeneration = {
    Vector3 = (function()
        local temp = {}
        for i,v in Vector3 do
            if type(v) == "vector" then
                temp[v] = `Vector3.{i}`
            end
        end
        return temp
    end)(),
    Vector2 = (function()
        local temp = {}
        for i,v in Vector2 do
            if type(v) == "userdata" then
                temp[v] = `Vector2.{i}`
            end
        end
        return temp
    end)(),
    CFrame = {
        [CFrame.identity] = "CFrame.identity"
    }
}

local number_table = {
    ["inf"] = "math.huge",
    ["-inf"] = "-math.huge",
    ["nan"] = "0/0"
}

local ufunctions
ufunctions = {
    TweenInfo = function(u)
        return `TweenInfo.new({u.Time}, {u.EasingStyle}, {u.EasingDirection}, {u.RepeatCount}, {u.Reverses}, {u.DelayTime})`
    end,
    Ray = function(u)
        local Vector3tostring = ufunctions["Vector3"]

        return `Ray.new({Vector3tostring(u.Origin)}, {Vector3tostring(u.Direction)})`
    end,
    BrickColor = function(u)
        return `BrickColor.new({u.Number})`
    end,
    NumberRange = function(u)
        return `NumberRange.new({u.Min}, {u.Max})`
    end,
    Region3 = function(u)
        local center = u.CFrame.Position
        local centersize = u.Size/2
        local Vector3tostring = ufunctions["Vector3"]

        return `Region3.new({Vector3tostring(center-centersize)}, {Vector3tostring(center+centersize)})`
    end,
    Faces = function(u)
        local faces = {}
        if u.Top then
            table.insert(faces, "Top")
        end
        if u.Bottom then
            table.insert(faces, "Enum.NormalId.Bottom")
        end
        if u.Left then
            table.insert(faces, "Enum.NormalId.Left")
        end
        if u.Right then
            table.insert(faces, "Enum.NormalId.Right")
        end
        if u.Back then
            table.insert(faces, "Enum.NormalId.Back")
        end
        if u.Front then
            table.insert(faces, "Enum.NormalId.Front")
        end
        return `Faces.new({table.concat(faces, ", ")})`
    end,
    EnumItem = function(u)
        return tostring(u)
    end,
    Enums = function(u)
        return "Enum"
    end,
    Enum = function(u)
        return `Enum.{u}`
    end,
    Vector3 = function(u)
        return CustomGeneration.Vector3[u] or `Vector3.new({u})`
    end,
    Vector2 = function(u)
        return CustomGeneration.Vector2[u] or `Vector2.new({u})`
    end,
    CFrame = function(u)
        return CustomGeneration.CFrame[u] or `CFrame.new({table.concat({u:GetComponents()},", ")})`
    end,
    PathWaypoint = function(u)
        return `PathWaypoint.new({ufunctions["Vector3"](u.Position)}, {u.Action}, "{u.Label}")`
    end,
    UDim = function(u)
        return `UDim.new({u})`
    end,
    UDim2 = function(u)
        return `UDim2.new({u})`
    end,
    Rect = function(u)
        local Vector2tostring = ufunctions["Vector2"]
        return `Rect.new({Vector2tostring(u.Min)}, {Vector2tostring(u.Max)})`
    end,
    Color3 = function(u)
        return `Color3.new({u.R}, {u.G}, {u.B})`
    end,
    RBXScriptSignal = function(u) -- The server doesnt recive this
        return "RBXScriptSignal --[[RBXScriptSignal's are not supported]]"
    end,
    RBXScriptConnection = function(u) -- The server doesnt recive this
        return "RBXScriptConnection --[[RBXScriptConnection's are not supported]]"
    end,
}

local typeofv2sfunctions = {
    number = function(v)
        local number = tostring(v)
        return number_table[number] or number
    end,
    boolean = function(v)
        return tostring(v)
    end,
    string = function(v,l)
        return formatstr(v, l)
    end,
    ["function"] = function(v) -- The server doesnt recive this
        return f2s(v)
    end,
    table = function(v, l, p, n, vtv, i, pt, path, tables, tI)
        return t2s(v, l, p, n, vtv, i, pt, path, tables, tI)
    end,
    Instance = function(v)
        local DebugId = OldDebugId(v)
        return i2p(v,generation[DebugId])
    end,
    userdata = function(v) -- The server doesnt recive this
        if configs.advancedinfo then
            if getrawmetatable(v) then
                return "newproxy(true)"
            end
            return "newproxy(false)"
        end
        return "newproxy(true)"
    end
}

local typev2sfunctions = {
    userdata = function(v,vtypeof)
        if ufunctions[vtypeof] then
            return ufunctions[vtypeof](v)
        end
        return `{vtypeof}({rawtostring(v)}) --[[Generation Failure]]`
    end,
    vector = ufunctions["Vector3"]
}


function v2s(v, l, p, n, vtv, i, pt, path, tables, tI)
    local vtypeof = typeof(v)
    local vtypeoffunc = typeofv2sfunctions[vtypeof]
    local vtypefunc = typev2sfunctions[type(v)]
    local vtype = type(v)
    if not tI then
        tI = {0}
    else
        tI[1] += 1
    end

    if vtypeoffunc then
        return vtypeoffunc(v, l, p, n, vtv, i, pt, path, tables, tI)
    elseif vtypefunc then
        return vtypefunc(v,vtypeof)
    end
    return `{vtypeof}({rawtostring(v)}) --[[Generation Failure]]`
end

--- value-to-variable
--- @param t any
function v2v(t)
    topstr = ""
    bottomstr = ""
    getnilrequired = false
    local ret = ""
    local count = 1
    for i, v in next, t do
        if type(i) == "string" and i:match("^[%a_]+[%w_]*$") then
            ret = ret .. "local " .. i .. " = " .. v2s(v, nil, nil, i, true) .. "\n"
        elseif rawtostring(i):match("^[%a_]+[%w_]*$") then
            ret = ret .. "local " .. lower(rawtostring(i)) .. "_" .. rawtostring(count) .. " = " .. v2s(v, nil, nil, lower(rawtostring(i)) .. "_" .. rawtostring(count), true) .. "\n"
        else
            ret = ret .. "local " .. type(v) .. "_" .. rawtostring(count) .. " = " .. v2s(v, nil, nil, type(v) .. "_" .. rawtostring(count), true) .. "\n"
        end
        count = count + 1
    end
    if getnilrequired then
        topstr = "function getNil(name,class) for _,v in next, getnilinstances() do if v.ClassName==class and v.Name==name then return v;end end end\n" .. topstr
    end
    if #topstr > 0 then
        ret = topstr .. "\n" .. ret
    end
    if #bottomstr > 0 then
        ret = ret .. bottomstr
    end
    return ret
end

function tabletostring(tbl: table,format: boolean)
    
end

--- table-to-string
--- @param t table
--- @param l number
--- @param p table
--- @param n string
--- @param vtv boolean
--- @param i any
--- @param pt table
--- @param path string
--- @param tables table
--- @param tI table
function t2s(t, l, p, n, vtv, i, pt, path, tables, tI)
    local globalIndex = table.find(getgenv(), t) -- checks if table is a global
    if type(globalIndex) == "string" then
        return globalIndex
    end
    if not tI then
        tI = {0}
    end
    if not path then -- sets path to empty string (so it doesn't have to manually provided every time)
        path = ""
    end
    if not l then -- sets the level to 0 (for indentation) and tables for logging tables it already serialized
        l = 0
        tables = {}
    end
    if not p then -- p is the previous table but doesn't really matter if it's the first
        p = t
    end
    for _, v in next, tables do -- checks if the current table has been serialized before
        if n and rawequal(v, t) then
            bottomstr = bottomstr .. "\n" .. rawtostring(n) .. rawtostring(path) .. " = " .. rawtostring(n) .. rawtostring(({v2p(v, p)})[2])
            return "{} --[[DUPLICATE]]"
        end
    end
    table.insert(tables, t) -- logs table to past tables
    local s =  "{" -- start of serialization
    local size = 0
    l += indent -- set indentation level
    for k, v in next, t do -- iterates over table
        size = size + 1 -- changes size for max limit
        if size > (getgenv().SimpleSpyMaxTableSize or 1000) then
            s = s .. "\n" .. string.rep(" ", l) .. "-- MAXIMUM TABLE SIZE REACHED, CHANGE 'getgenv().SimpleSpyMaxTableSize' TO ADJUST MAXIMUM SIZE "
            break
        end
        if rawequal(k, t) then -- checks if the table being iterated over is being used as an index within itself (yay, lua)
            bottomstr ..= `\n{n}{path}[{n}{path}] = {(rawequal(v,k) and `{n}{path}` or v2s(v, l, p, n, vtv, k, t, `{path}[{n}{path}]`, tables))}`
            --bottomstr = bottomstr .. "\n" .. rawtostring(n) .. rawtostring(path) .. "[" .. rawtostring(n) .. rawtostring(path) .. "]" .. " = " .. (rawequal(v, k) and rawtostring(n) .. rawtostring(path) or v2s(v, l, p, n, vtv, k, t, path .. "[" .. rawtostring(n) .. rawtostring(path) .. "]", tables))
            size -= 1
            continue
        end
        local currentPath = "" -- initializes the path of 'v' within 't'
        if type(k) == "string" and k:match("^[%a_]+[%w_]*$") then -- cleanly handles table path generation (for the first half)
            currentPath = "." .. k
        else
            currentPath = "[" .. v2s(k, l, p, n, vtv, k, t, path .. currentPath, tables, tI) .. "]"
        end
        if size % 100 == 0 then
            scheduleWait()
        end
        -- actually serializes the member of the table
        s = s .. "\n" .. string.rep(" ", l) .. "[" .. v2s(k, l, p, n, vtv, k, t, path .. currentPath, tables, tI) .. "] = " .. v2s(v, l, p, n, vtv, k, t, path .. currentPath, tables, tI) .. ","
    end
    if #s > 1 then -- removes the last comma because it looks nicer (no way to tell if it's done 'till it's done so...)
        s = s:sub(1, #s - 1)
    end
    if size > 0 then -- cleanly indents the last curly bracket
        s = s .. "\n" .. string.rep(" ", l - indent)
    end
    return s .. "}"
end

--- function-to-string
function f2s(f)
    for k, x in next, getgenv() do
        local isgucci, gpath
        if rawequal(x, f) then
            isgucci, gpath = true, ""
        elseif type(x) == "table" then
            isgucci, gpath = v2p(f, x)
        end
        if isgucci and type(k) ~= "function" then
            if type(k) == "string" and k:match("^[%a_]+[%w_]*$") then
                return k .. gpath
            else
                return "getgenv()[" .. v2s(k) .. "]" .. gpath
            end
        end
    end
    
    if configs.funcEnabled then
        local funcname = info(f,"n")
        
        if funcname and funcname:match("^[%a_]+[%w_]*$") then
            return `function {funcname}() end -- Function Called: {funcname}`
        end
    end
    return tostring(f)
end

--- instance-to-path
--- @param i userdata
function i2p(i,customgen)
    if customgen then
        return customgen
    end
    local player = getplayer(i)
    local parent = i
    local out = ""
    if parent == nil then
        return "nil"
    elseif player then
        while true do
            if parent and parent == player.Character then
                if player == Players.LocalPlayer then
                    return 'game:GetService("Players").LocalPlayer.Character' .. out
                else
                    return i2p(player) .. ".Character" .. out
                end
            else
                if parent.Name:match("[%a_]+[%w+]*") ~= parent.Name then
                    out = ':FindFirstChild(' .. formatstr(parent.Name) .. ')' .. out
                else
                    out = "." .. parent.Name .. out
                end
            end
            task.wait()
            parent = parent.Parent
        end
    elseif parent ~= game then
        while true do
            if parent and parent.Parent == game then
                if SafeGetService(parent.ClassName) then
                    if lower(parent.ClassName) == "workspace" then
                        return `workspace{out}`
                    else
                        return 'game:GetService("' .. parent.ClassName .. '")' .. out
                    end
                else
                    if parent.Name:match("[%a_]+[%w_]*") then
                        return "game." .. parent.Name .. out
                    else
                        return 'game:FindFirstChild(' .. formatstr(parent.Name) .. ')' .. out
                    end
                end
            elseif not parent.Parent then
                getnilrequired = true
                return 'getNil(' .. formatstr(parent.Name) .. ', "' .. parent.ClassName .. '")' .. out
            else
                if parent.Name:match("[%a_]+[%w_]*") ~= parent.Name then
                    out = ':WaitForChild(' .. formatstr(parent.Name) .. ')' .. out
                else
                    out = ':WaitForChild("' .. parent.Name .. '")'..out
                end
            end
            if i:IsDescendantOf(Players.LocalPlayer) then
                return 'game:GetService("Players").LocalPlayer'..out
            end
            parent = parent.Parent
            task.wait()
        end
    else
        return "game"
    end
end

--- Gets the player an instance is descended from
function getplayer(instance)
    for _, v in next, Players:GetPlayers() do
        if v.Character and (instance:IsDescendantOf(v.Character) or instance == v.Character) then
            return v
        end
    end
end

--- value-to-path (in table)
function v2p(x, t, path, prev)
    if not path then
        path = ""
    end
    if not prev then
        prev = {}
    end
    if rawequal(x, t) then
        return true, ""
    end
    for i, v in next, t do
        if rawequal(v, x) then
            if type(i) == "string" and i:match("^[%a_]+[%w_]*$") then
                return true, (path .. "." .. i)
            else
                return true, (path .. "[" .. v2s(i) .. "]")
            end
        end
        if type(v) == "table" then
            local duplicate = false
            for _, y in next, prev do
                if rawequal(y, v) then
                    duplicate = true
                end
            end
            if not duplicate then
                table.insert(prev, t)
                local found
                found, p = v2p(x, v, path, prev)
                if found then
                    if type(i) == "string" and i:match("^[%a_]+[%w_]*$") then
                        return true, "." .. i .. p
                    else
                        return true, "[" .. v2s(i) .. "]" .. p
                    end
                end
            end
        end
    end
    return false, ""
end

--- format s: string, byte encrypt (for weird symbols)
function formatstr(s, indentation)
    if not indentation then
        indentation = 0
    end
    local handled, reachedMax = handlespecials(s, indentation)
    return '"' .. handled .. '"' .. (reachedMax and " --[[ MAXIMUM STRING SIZE REACHED, CHANGE 'getgenv().SimpleSpyMaxStringSize' TO ADJUST MAXIMUM SIZE ]]" or "")
end

--- Adds \'s to the text as a replacement to whitespace chars and other things because string.format can't yayeet

local function isFinished(coroutines: table)
    for _, v in next, coroutines do
        if status(v) == "running" then
            return false
        end
    end
    return true
end

local specialstrings = {
    ["\n"] = function(thread,index)
        resume(thread,index,"\\n")
    end,
    ["\t"] = function(thread,index)
        resume(thread,index,"\\t")
    end,
    ["\\"] = function(thread,index)
        resume(thread,index,"\\\\")
    end,
    ['"'] = function(thread,index)
        resume(thread,index,"\\\"")
    end
}

function handlespecials(s, indentation)
    local i = 0
    local n = 1
    local coroutines = {}
    local coroutineFunc = function(i, r)
        s = s:sub(0, i - 1) .. r .. s:sub(i + 1, -1)
    end
    local timeout = 0
    repeat
        i += 1
        if timeout >= 10 then
            task.wait()
            timeout = 0
        end
        local char = s:sub(i, i)

        if byte(char) then
            timeout += 1
            local c = create(coroutineFunc)
            table.insert(coroutines, c)
            local specialfunc = specialstrings[char]

            if specialfunc then
                specialfunc(c,i)
                i += 1
            elseif byte(char) > 126 or byte(char) < 32 then
                resume(c, i, "\\" .. byte(char))
                -- s = s:sub(0, i - 1) .. "\\" .. byte(char) .. s:sub(i + 1, -1)
                i += #rawtostring(byte(char))
            end
            if i >= n * 100 then
                local extra = string.format('" ..\n%s"', string.rep(" ", indentation + indent))
                s = s:sub(0, i) .. extra .. s:sub(i + 1, -1)
                i += #extra
                n += 1
            end
        end
    until char == "" or i > (getgenv().SimpleSpyMaxStringSize or 10000)
    while not isFinished(coroutines) do
        RunService.Heartbeat:Wait()
    end
    clear(coroutines)
    if i > (getgenv().SimpleSpyMaxStringSize or 10000) then
        s = string.sub(s, 0, getgenv().SimpleSpyMaxStringSize or 10000)
        return s, true
    end
    return s, false
end

--- finds script from 'src' from getinfo, returns nil if not found
--- @param src string
function getScriptFromSrc(src)
    local realPath
    local runningTest
    --- @type number
    local s, e
    local match = false
    if src:sub(1, 1) == "=" then
        realPath = game
        s = 2
    else
        runningTest = src:sub(2, e and e - 1 or -1)
        for _, v in next, getnilinstances() do
            if v.Name == runningTest then
                realPath = v
                break
            end
        end
        s = #runningTest + 1
    end
    if realPath then
        e = src:sub(s, -1):find("%.")
        local i = 0
        repeat
            i += 1
            if not e then
                runningTest = src:sub(s, -1)
                local test = realPath.FindFirstChild(realPath, runningTest)
                if test then
                    realPath = test
                end
                match = true
            else
                runningTest = src:sub(s, e)
                local test = realPath.FindFirstChild(realPath, runningTest)
                local yeOld = e
                if test then
                    realPath = test
                    s = e + 2
                    e = src:sub(e + 2, -1):find("%.")
                    e = e and e + yeOld or e
                else
                    e = src:sub(e + 2, -1):find("%.")
                    e = e and e + yeOld or e
                end
            end
        until match or i >= 50
    end
    return realPath
end

--- schedules the provided function (and calls it with any args after)

function schedule(f, ...)
    table.insert(scheduled, {f, ...})
end

--- yields the current thread until the scheduler gives the ok
function scheduleWait()
    local thread = running()
    schedule(function()
        resume(thread)
    end)
    yield()
end

--- the big (well tbh small now) boi task scheduler himself, handles p much anything as quicc as possible
local function taskscheduler()
    if not toggle then
        scheduled = {}
        return
    end
    if #scheduled > SIMPLESPYCONFIG_MaxRemotes + 100 then
        table.remove(scheduled, #scheduled)
    end
    for _ = 1, math.min(#scheduled, 20) do
        local currentf = scheduled[1]
        table.remove(scheduled, 1)
        if type(currentf) == "table" and type(currentf[1]) == "function" then
            pcall(unpack(currentf))
        end
    end
end

local function tablecheck(tabletocheck,instance,id)
    return tabletocheck[id] or tabletocheck[instance.Name]
end

local newindex = function(method,originalfunction,...)
    if typeof(...) == 'Instance' then
        local remote = cloneref(...)

        if remote:IsA("RemoteEvent") or remote:IsA("RemoteFunction") or remote:IsA("UnreliableRemoteEvent") then
            if not configs.logcheckcaller and checkcaller() then return originalfunction(...) end
            local id = ThreadGetDebugId(remote)
            local blockcheck = tablecheck(blocklist,remote,id)
            local args = {select(2,...)}

            if not tablecheck(blacklist,remote,id) and not IsCyclicTable(args) then
                local data = {
                    method = method,
                    remote = remote,
                    args = deepclone(args),
                    infofunc = infofunc,
                    callingscript = callingscript,
                    metamethod = "__index",
                    blockcheck = blockcheck,
                    id = id,
                    returnvalue = {}
                }
                args = nil

                if configs.funcEnabled then
                    data.infofunc = info(2,"f")
                    local calling = getcallingscript()
                    data.callingscript = calling and cloneref(calling) or nil
                end

                schedule(remoteHandler,data)

                --[[if configs.logreturnvalues and remote:IsA("RemoteFunction") then
                    local thread = running()
                    local returnargs = {...}
                    local returndata

                    spawn(function()
                        setnamecallmethod(method)
                        returndata = originalnamecall(unpack(returnargs))
                        data.returnvalue.data = returndata
                        if ThreadIsNotDead(thread) then
                            resume(thread)
                        end
                     end)
                    yield()
                    if not blockcheck then
                        return returndata
                    end
                end]]
                end
            if blockcheck then return end
        end
    end
    return originalfunction(...)
end

local newnamecall = newcclosure(function(...)
    local method = getnamecallmethod()

    if method and (method == "FireServer" or method == "fireServer" or method == "InvokeServer" or method == "invokeServer") then
        if typeof(...) == 'Instance' then
            local remote = cloneref(...)

            if IsA(remote,"RemoteEvent") or IsA(remote,"RemoteFunction") or IsA(remote,"UnreliableRemoteEvent") then    
                if not configs.logcheckcaller and checkcaller() then return originalnamecall(...) end
                local id = ThreadGetDebugId(remote)
                local blockcheck = tablecheck(blocklist,remote,id)
                local args = {select(2,...)}

                if not tablecheck(blacklist,remote,id) and not IsCyclicTable(args) then
                    local data = {
                        method = method,
                        remote = remote,
                        args = deepclone(args),
                        infofunc = infofunc,
                        callingscript = callingscript,
                        metamethod = "__namecall",
                        blockcheck = blockcheck,
                        id = id,
                        returnvalue = {}
                    }
                    args = nil

                    if configs.funcEnabled then
                        data.infofunc = info(2,"f")
                        local calling = getcallingscript()
                        data.callingscript = calling and cloneref(calling) or nil
                    end

                    schedule(remoteHandler,data)
                    
                    --[[if configs.logreturnvalues and remote.IsA(remote,"RemoteFunction") then
                        local thread = running()
                        local returnargs = {...}
                        local returndata

                        spawn(function()
                            setnamecallmethod(method)
                            returndata = originalnamecall(unpack(returnargs))
                            data.returnvalue.data = returndata
                            if ThreadIsNotDead(thread) then
                                resume(thread)
                            end
                        end)
                        yield()
                        if not blockcheck then
                            return returndata
                        end
                    end]]
                end
                if blockcheck then return end
            end
        end
    end
    return originalnamecall(...)
end)

local newFireServer = newcclosure(function(...)
    return newindex("FireServer",originalEvent,...)
end)

local newUnreliableFireServer = newcclosure(function(...)
    return newindex("FireServer",originalUnreliableEvent,...)
end)

local newInvokeServer = newcclosure(function(...)
    return newindex("InvokeServer",originalFunction,...)
end)

local function disablehooks()
    if synv3 then
        unhook(getrawmetatable(game).__namecall,originalnamecall)
        unhook(Instance.new("RemoteEvent").FireServer, originalEvent)
        unhook(Instance.new("RemoteFunction").InvokeServer, originalFunction)
        unhook(Instance.new("UnreliableRemoteEvent").FireServer, originalUnreliableEvent)
        restorefunction(originalnamecall)
        restorefunction(originalEvent)
        restorefunction(originalFunction)
    else
        if hookmetamethod then
            hookmetamethod(game,"__namecall",originalnamecall)
        else
            hookfunction(getrawmetatable(game).__namecall,originalnamecall)
        end
        hookfunction(Instance.new("RemoteEvent").FireServer, originalEvent)
        hookfunction(Instance.new("RemoteFunction").InvokeServer, originalFunction)
        hookfunction(Instance.new("UnreliableRemoteEvent").FireServer, originalUnreliableEvent)
    end
end

--- Toggles on and off the remote spy
function toggleSpy()
    if not toggle then
        local oldnamecall
        if synv3 then
            oldnamecall = hook(getrawmetatable(game).__namecall,clonefunction(newnamecall))
            originalEvent = hook(Instance.new("RemoteEvent").FireServer, clonefunction(newFireServer))
            originalFunction = hook(Instance.new("RemoteFunction").InvokeServer, clonefunction(newInvokeServer))
            originalUnreliableEvent = hook(Instance.new("UnreliableRemoteEvent").FireServer, clonefunction(newUnreliableFireServer))
        else
            if hookmetamethod then
                oldnamecall = hookmetamethod(game, "__namecall", clonefunction(newnamecall))
            else
                oldnamecall = hookfunction(getrawmetatable(game).__namecall,clonefunction(newnamecall))
            end
            originalEvent = hookfunction(Instance.new("RemoteEvent").FireServer, clonefunction(newFireServer))
            originalFunction = hookfunction(Instance.new("RemoteFunction").InvokeServer, clonefunction(newInvokeServer))
            originalUnreliableEvent = hookfunction(Instance.new("UnreliableRemoteEvent").FireServer, clonefunction(newUnreliableFireServer))
        end
        originalnamecall = originalnamecall or function(...)
            return oldnamecall(...)
        end
    else
        disablehooks()
    end
end

--- Toggles between the two remotespy methods (hookfunction currently = disabled)
function toggleSpyMethod()
    toggleSpy()
    toggle = not toggle
end

--- ปิดโปรแกรม
local function shutdown()
    if schedulerconnect then schedulerconnect:Disconnect() end
    for _, connection in next, connections do connection:Disconnect() end
    for _, thread in next, running_threads do
        if thread ~= running() and status(thread) == "suspended" then close(thread) end
    end
    clear(running_threads)
    clear(connections)
    if toggle then disablehooks() toggle = false end
    SimpleSpy3:Destroy()
    Storage:Destroy()
    getgenv().CrystalSpyExecuted = false
end
closeButton.MouseButton1Click:Connect(shutdown)

if getgenv().CrystalSpyExecuted then
    SimpleSpy3:Destroy()
    return
end

local succeeded, err = pcall(function()
    if not RunService:IsClient() then error("Crystal Spy ต้องรันฝั่ง client") end
    getgenv().CrystalSpyShutdown = shutdown
    codebox = Highlight.new(CodeBox)
    -- กันกล่องโค้ดหดผิดสัดส่วนเมื่อ UI ถูกย่อบนจอเล็ก
    local view = CodeBox:FindFirstChildWhichIsA("ScrollingFrame")
    if view then
        local full = UDim2.fromScale(1, 1)
        local function fit() if view.Size ~= full then view.Size = full end end
        view:GetPropertyChangedSignal("Size"):Connect(fit)
        fit()
    end
    codebox:setRaw("-- Crystal Spy\n-- รีโมทตัวเดียวกันจะรวมเป็นแถวเดียว\n-- ตัวที่ยิงถี่จะย้ายไปหมวด \"สแปม\"")
    getgenv().getNil = function(name, class)
        for _, v in next, getnilinstances() do
            if v.ClassName == class and v.Name == name then return v end
        end
    end
    connectUI()
    schedulerconnect = RunService.Heartbeat:Connect(taskscheduler)
    SimpleSpy3.Parent = (gethui and gethui()) or (syn and syn.protect_gui and syn.protect_gui(SimpleSpy3)) or CoreGui
    logthread(spawn(function()
        local lp = Players.LocalPlayer or Players:GetPropertyChangedSignal("LocalPlayer"):Wait() or Players.LocalPlayer
        generation = {
            [OldDebugId(lp)] = 'game:GetService("Players").LocalPlayer',
            [OldDebugId(lp:GetMouse())] = 'game:GetService("Players").LocalPlayer:GetMouse',
            [OldDebugId(game)] = "game",
            [OldDebugId(workspace)] = "workspace"
        }
    end))
    toggleSpyMethod()
    paintSpy()
    refreshList()
end)
if succeeded then
    getgenv().CrystalSpyExecuted = true
else
    shutdown()
    ErrorPrompt("เกิดข้อผิดพลาด:\n" .. rawtostring(err))
end
