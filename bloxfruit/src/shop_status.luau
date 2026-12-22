local function notify(text, kind)
pcall(function()
CrystalUI:Notify({ Title = title, Content = text, Duration = 5, Type = kind or "info" })
end)
end
if BuyingStyle then return notify("กำลังซื้ออยู่ รอสักครู่") end
BuyingStyle = true
local ok, err = pcall(function()
local tool, teachers = StyleInfo[title][1], StyleInfo[title][2]
local function owned()
local bag = LocalPlayer:FindFirstChildOfClass("Backpack")
local char = LocalPlayer.Character
return (bag and bag:FindFirstChild(tool)) or (char and char:FindFirstChild(tool))
end
local lastReply = "ไม่มีคำตอบ"
local function tryBuy()
if check then invoke(5, table.unpack(check)) end
local finished, result = invoke(5, table.unpack(buy))
if finished then lastReply = tostring(result) end
local t0 = os.clock()
while not owned() and os.clock() - t0 < 2 do task.wait(0.1) end
return owned() ~= nil
end
if owned() then return notify("มีหมัดนี้อยู่แล้ว") end
local npc, pos
for _, n in ipairs(teachers) do
pos = getNpcPosByName(n)
if pos then npc = n break end
end
if not npc then
return notify("ไม่พบครูสอนในทะเลนี้: " .. table.concat(teachers, " / "), "error")
end
if FarmEnabled or BossFarmEnabled or AutoSecondSeaEnabled then
return notify("ปิดออโต้ฟาร์มก่อน แล้วกดซื้ออีกครั้ง", "error")
end
notify("กำลังบินไปหา " .. npc)
SelectedNpc = npc
Logic.TeleportGo("npc", true)
local run, arrived = TeleportRun, false
local t0 = os.clock()
while TeleportActive and TeleportRun == run and os.clock() - t0 < 180 do
local root = getCharacterRoot()
pos = getNpcPosByName(npc) or pos
if root and (root.Position - pos).Magnitude <= 10 then arrived = true break end
if Zone.lock and Zone.of(pos) == "underwater" then Zone.lock = nil end -- ปล่อยให้บินต่อไปหาครู
task.wait(0.2)
end
if TeleportRun ~= run then return end
local bought = arrived and tryBuy()
Logic.TeleportGo("npc", false)
if bought then
notify("ซื้อสำเร็จ", "success")
elseif not arrived then
notify("บินไปไม่ถึงครูสอน", "error")
else
notify("ซื้อไม่ได้: เช็กเงิน / Frag / Mastery / เควส (เกมตอบ: " .. lastReply .. ")", "error")
end
end)
BuyingStyle = false
if not ok then warn("[Crystal] BuyStyle: " .. tostring(err)) end
end
Logic.BuyHaki = function(title, arg)
task.spawn(function()
local replied = invoke(5, "BuyHaki", arg)
CrystalUI:Notify({
Title = "Shop",
Content = replied and ("ส่งคำสั่งซื้อ " .. title .. " แล้ว") or "เซิร์ฟเวอร์ไม่ตอบกลับ",
Duration = 3,
Type = replied and "success" or "error",
})
end)
end
StatusStart = os.time()
StatusCards = {}
StatusRemote = { Elite = "N/A", Cake = "N/A", PullLever = false }
function makeCard(title)
local obj
for _, kind in ipairs({ "Paragraph", "Label" }) do
local ok, res = pcall(function()
return StatusTab[kind](StatusTab, { Title = title, Desc = "..." })
end)
if ok and res then obj = res break end
end
StatusCards[title] = { obj = obj }
end
function setCard(title, value)
local c = StatusCards[title]
if not c or not c.obj or c.last == value then return end
c.last = value
for _, m in ipairs({ "SetDesc", "SetContent", "Set", "SetText" }) do
local okf, fn = pcall(function() return c.obj[m] end)
if okf and type(fn) == "function" and pcall(fn, c.obj, value) then return end
end
end
StatusTab:Section({ Title = "Server Stats" })
for _, t in ipairs({ "Place Id", "Session Time", "Server Age" }) do makeCard(t) end
StatusTab:Section({ Title = "Local Stats" })
for _, t in ipairs({ "Elite Progress", "Ken Level", "Cake Prince", "Mystic Island", "Moon Status",
"Prehistoric Island", "Spy Status", "Awakened Bosses", "Race Tier", "Pull Lever", "Mob Control" }) do makeCard(t) end
function fmtSession(sec)
return ("%d Minute(s), %d Second(s)"):format(sec // 60, sec % 60)
end
function fmtAge(sec)
return ("%d Hr(s), %d Min(s), %d Sec(s)"):format(sec // 3600, (sec % 3600) // 60, sec % 60)
end
function statusMoon()
local lighting = game:GetService("Lighting")
local sky = lighting:FindFirstChildOfClass("Sky")
local id = sky and tostring(sky.MoonTextureId):match("%d+") or "?"
local phase = (id == "9709149431") and "8/8" or ("?/8 (id " .. id .. ")")
local t = lighting.ClockTime
return ("Phase : %s | Clock %02d:%02d"):format(phase, math.floor(t) % 24, math.floor((t % 1) * 60))
end
function statusRace()
local data = LocalPlayer:FindFirstChild("Data")
local race = data and data:FindFirstChild("Race")
if not race then return "N/A" end
return tostring(race.Value) .. (race:FindFirstChild("Evolved") and " V2+" or " V1")
end
function statusKen()
local v = LocalPlayer:FindFirstChild("VisionRadius")
return v and tostring(v.Value) or "N/A"
end
function statusIsland(names)
if Sea ~= 3 then return "N/A" end
local map = workspace:FindFirstChild("Map")
for _, n in ipairs(names) do
if map and map:FindFirstChild(n) then return "Spawned" end
end
return "Not spawned"
end
function statusMobControl()
if not sethiddenproperty then return "ตัวรันไม่รองรับการขอสิทธิ์" end
if not isnetworkowner then return "ขอสิทธิ์อยู่ (ตัวรันเช็กผลไม่ได้)" end
local enemies = workspace:FindFirstChild("Enemies")
local owned, total = 0, 0
for _, mob in ipairs(enemies and enemies:GetChildren() or {}) do
if isEnemyMob(mob) and mob:FindFirstChild("HumanoidRootPart") then
total += 1
if ownsMob(mob) == true then owned += 1 end
end
end
return ("คุมได้ %d / %d ตัว"):format(owned, total)
end
function pollStatusRemotes()
if Sea ~= 3 then
StatusRemote.Elite, StatusRemote.Cake, StatusRemote.PullLever = "N/A", "N/A", false
return
end
local ok, res = invoke(3, "EliteHunter", "Progress")
if ok and res ~= nil then StatusRemote.Elite = tostring(res) end
ok, res = invoke(3, "CakePrinceSpawner")
if ok and res ~= nil then StatusRemote.Cake = tostring(res) end
ok, res = invoke(3, "CheckTempleDoor")
if ok then StatusRemote.PullLever = res == true end
end
local statusLoopId = (env.CrystalStatusLoop or 0) + 1
env.CrystalStatusLoop = statusLoopId
task.spawn(function()
local lastPoll = -math.huge
while env.CrystalStatusLoop == statusLoopId do
pcall(function()
if os.clock() - lastPoll >= 10 then
lastPoll = os.clock()
task.spawn(pcall, pollStatusRemotes)
end
setCard("Place Id", tostring(game.PlaceId))
setCard("Session Time", fmtSession(os.time() - StatusStart))
setCard("Server Age", fmtAge(math.floor(workspace.DistributedGameTime)))
setCard("Elite Progress", StatusRemote.Elite)
setCard("Ken Level", statusKen())
setCard("Cake Prince", StatusRemote.Cake)
setCard("Mystic Island", statusIsland({ "MysticIsland", "Mystic Island" }))
setCard("Moon Status", statusMoon())
setCard("Prehistoric Island", statusIsland({ "PrehistoricIsland", "Prehistoric Island" }))
setCard("Spy Status", "N/A")
setCard("Awakened Bosses", "Not supported")
setCard("Race Tier", statusRace())
setCard("Pull Lever", StatusRemote.PullLever and "✓" or "✗")
setCard("Mob Control", statusMobControl())
end)
task.wait(1)
end
end)
BossSeaId = ({ [2753915549] = 1, [4442272183] = 2, [7449423635] = 3 })[game.PlaceId] or Sea
BossSeaList = {
[1] = {
{ "Gorilla King", "The Gorilla King" }, { "Bobby" }, { "The Saw", "Saw" }, { "Yeti" },
{ "Mob Leader" }, { "Vice Admiral" }, { "Saber Expert" }, { "Warden" }, { "Chief Warden" },
{ "Swan" }, { "Magma General", "Magma Admiral" }, { "Fishman Lord" },
{ "Sky Warlord", "Wysper" }, { "Lightning God", "Thunder God" }, { "Cyborg" },
},
[2] = {
{ "Diamond" }, { "Jeremy" }, { "Fajita" }, { "Don Swan" }, { "Smoke Admiral" },
{ "Awakened Ice Admiral", "Ice Admiral" }, { "Tide Keeper" }, { "Cursed Captain" }, { "Darkbeard" },
},
[3] = {
{ "Stone" }, { "Island Empress" }, { "Kilo Admiral" }, { "Captain Elephant" },
{ "Beautiful Pirate" }, { "Cake Queen" }, { "Longma" },
},
}
BossNames = {}
for _, entry in ipairs(BossSeaList[BossSeaId] or {}) do BossNames[#BossNames + 1] = entry[1] end
SelectedBosses = {}
