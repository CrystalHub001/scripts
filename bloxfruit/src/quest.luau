function resolveSeaFromPlaceId()
local mapped = SeaByPlace[game.PlaceId]
if mapped then
return mapped, false
end
local lv = getPlayerLevel()
local guessed = lv >= 1500 and 3 or (lv >= 700 and 2 or 1)
warn(("[Crystal] PlaceId %s ยังไม่ถูกแมป ใช้ค่าเดาจากเลเวล -> Sea %d"):format(tostring(game.PlaceId), guessed))
return guessed, true
end
local Sea, SeaIsFallback = resolveSeaFromPlaceId()
function getExpectedSeaForLevel(lv)
lv = tonumber(lv) or getPlayerLevel()
if lv >= 1500 then return 3 end
if lv >= 700 then return 2 end
return 1
end
function getQuestTableForSea(seaNum)
return QuestBySea[seaNum] or Sea1Quests
end
function getQuestEntry(questName)
local tbl = getQuestTableForSea(Sea)
return tbl and tbl[questName] or nil
end
function cleanMobName(n)
return (tostring(n):gsub("%s*%[Lv%.?%s*%d+%]", ""):gsub("^%s+", ""):gsub("%s+$", ""))
end
function sameMobName(a, b)
if a == b then return true end
return cleanMobName(a):lower() == cleanMobName(b):lower()
end
function buildQuestList()
local list = {}
local ok, mod = pcall(function()
return require(ReplicatedStorage:WaitForChild("Quests", 10))
end)
if not ok or type(mod) ~= "table" then
warn("[Crystal] อ่าน module Quests ไม่ได้:", mod)
return list
end
local seaQuests = getQuestTableForSea(Sea)
local lo, hi = SeaLevelRange[Sea][1], SeaLevelRange[Sea][2]
for questName, tiers in pairs(mod) do
local known = seaQuests[questName] ~= nil
local unlisted = not (Sea1Quests[questName] or Sea2Quests[questName] or Sea3Quests[questName])
if (known or (unlisted and not SeaIsFallback)) and type(tiers) == "table" then
for questId, q in pairs(tiers) do
if type(q) == "table" and type(q.Task) == "table" and tonumber(q.LevelReq) then
local mob, count = next(q.Task)
local lv = tonumber(q.LevelReq)
local inRange = (known and SeaIsFallback) or (lv >= lo and lv <= hi)
if mob and (tonumber(count) or 0) >= 1 and inRange then
table.insert(list, {
QuestName = questName,
QuestId = questId,
MinLevel = lv,
MobName = cleanMobName(mob),
Name = q.Name,
Count = count,
})
end
end
end
end
end
table.sort(list, function(a, b)
if a.MinLevel ~= b.MinLevel then return a.MinLevel < b.MinLevel end
return tostring(a.QuestName) < tostring(b.QuestName)
end)
return list
end
local QuestList = buildQuestList()
local SpawnCache = {}
function getSpawnPos(mobName)
if not mobName then return nil end
local cached = SpawnCache[mobName]
if cached and os.clock() - cached.t < 5 then return cached.pos end
local origin = workspace:FindFirstChild("_WorldOrigin")
local spawns = origin and origin:FindFirstChild("EnemySpawns")
if not spawns then return nil end
local points = {}
for _, s in ipairs(spawns:GetChildren()) do
if s:IsA("BasePart") and string.find(s.Name, mobName, 1, true) then
points[#points + 1] = s.Position
end
end
if #points == 0 then return nil end
local anchor = points[1]
local root = getCharacterRoot()
if root then
local best = math.huge
for _, p in ipairs(points) do
local d = (p - root.Position).Magnitude
if d < best then best, anchor = d, p end
end
end
local sum, n = Vector3.zero, 0
for _, p in ipairs(points) do
if (p - anchor).Magnitude <= 200 then
sum += p
n += 1
end
end
local pos = sum / n + Vector3.new(0, 20, 0)
SpawnCache[mobName] = { pos = pos, t = os.clock() }
return pos
end
local LastNpcStream = {}
function requestNpcStream(pos)
if not pos then return end
local key = string.format("%.0f,%.0f", pos.X, pos.Z)
local now = os.clock()
if LastNpcStream[key] and now - LastNpcStream[key] < 3 then return end
LastNpcStream[key] = now
task.spawn(function()
pcall(function()
LocalPlayer:RequestStreamAroundAsync(pos, 2)
end)
end)
end
function findNpcPos(info)
if not info then return nil end
local names = { info.Npc }
for _, alt in ipairs(info.Alt or {}) do names[#names + 1] = alt end
for _, root in ipairs({ workspace, ReplicatedStorage }) do
local folder = root:FindFirstChild("NPCs")
for _, name in ipairs(names) do
local npc = folder and folder:FindFirstChild(name)
if npc and npc:IsA("Model") then return npc:GetPivot().Position end
end
end
return nil
end
function isBossAvailable(mobName)
for _, root in ipairs({ workspace:FindFirstChild("Enemies"), ReplicatedStorage }) do
for _, m in ipairs(root and root:GetChildren() or {}) do
if m:IsA("Model") and sameMobName(m.Name, mobName) and isAlive(m) then return true end
end
end
return false
end
function getQuestNpcDirectGoal(quest)
local info = getQuestEntry(quest.QuestName)
local base = (info and info.Pos) or findNpcPos(info) or getSpawnPos(quest.MobName)
if base then
local pos = base + Vector3.new(0, 4, 0)
requestNpcStream(pos)
return pos, true
end
return nil, false
end
function getWaitPos(quest)
local info = getQuestEntry(quest.QuestName)
if info and info.WaitPos then
return info.WaitPos
end
return getSpawnPos(quest.MobName)
end
local QuestChoiceLevel, QuestChoice, QuestChoiceMode = nil, nil, nil
local QuestChoiceAt = 0
local LastQuestListTry = 0
local LastModeWarn = 0
local FarmModeMobs = {
Bone = {
["Reborn Skeleton"] = true, ["Living Zombie"] = true,
["Demonic Soul"] = true, ["Posessed Mummy"] = true,
},
["Cake Mobs"] = {
["Cookie Crafter"] = true, ["Cake Guard"] = true,
["Baking Staff"] = true, ["Head Baker"] = true,
},
}
function getQuestForLevel()
if #QuestList == 0 and os.clock() - LastQuestListTry > 5 then
LastQuestListTry = os.clock()
QuestList = buildQuestList()
QuestChoice = nil
end
local lv = getPlayerLevel()
local mode = FarmCfg.Mode
if QuestChoice and QuestChoiceLevel == lv and QuestChoiceMode == mode and os.clock() - QuestChoiceAt < 3 then return QuestChoice end
local chosen
local modeMobs = FarmModeMobs[mode]
if modeMobs then
for _, q in ipairs(QuestList) do
if modeMobs[q.MobName] and lv >= q.MinLevel then chosen = q end
end
if not chosen and os.clock() - LastModeWarn > 10 then
LastModeWarn = os.clock()
warn(("[Crystal] Farm mode '%s' is not available here (needs Sea 3 and a high enough level), using Level mode"):format(mode))
end
end
if not chosen then
for _, q in ipairs(QuestList) do
local info = getQuestEntry(q.QuestName)
local r = info and info.lvl
if type(r) == "table" and lv >= (r[1] or 0) and lv <= (r[2] or math.huge) and lv >= q.MinLevel then
local isBoss = (tonumber(q.Count) or 0) == 1
if not isBoss or isBossAvailable(q.MobName) then
if not chosen or q.MinLevel > chosen.MinLevel then chosen = q end
end
end
end
end
if not chosen then
for _, q in ipairs(QuestList) do
local isBoss = (tonumber(q.Count) or 0) == 1
if not isBoss or isBossAvailable(q.MobName) then
if not chosen or lv >= q.MinLevel then chosen = q end
end
end
end
if not chosen then return nil end
local info = getQuestEntry(chosen.QuestName)
chosen.NpcName = info and info.Npc or nil
QuestChoiceLevel, QuestChoice, QuestChoiceMode = lv, chosen, mode
QuestChoiceAt = os.clock()
return chosen
end
function DumpNpcs()
local out = {}
local npcs = workspace:FindFirstChild("NPCs")
if npcs then
for _, npc in ipairs(npcs:GetChildren()) do
local p = npc:IsA("Model") and npc:GetPivot().Position or (npc:IsA("BasePart") and npc.Position)
if p then
table.insert(out, string.format('{ Npc = "%s", Pos = Vector3.new(%.2f, %.2f, %.2f) },', npc.Name, p.X, p.Y, p.Z))
end
end
end
local text = table.concat(out, "\n")
print(text)
if setclipboard then setclipboard(text) end
return text
end
pcall(function() env.DumpNpcs = DumpNpcs end)
print(("[Crystal] Sea %d (PlaceId %d) | โหลดเควส %d รายการ"):format(Sea, game.PlaceId, #QuestList))
local QuestWindowPaths = {
{ "HUDRoot", "Root", "HUD", "CoreSafeArea", "QuestWindow" },
{ "Main", "Quest" },
}
function findPath(root, path)
local cur = root
for _, name in ipairs(path) do
cur = cur and cur:FindFirstChild(name)
if not cur then return nil end
end
return cur
end
function isGuiChainVisible(obj)
local pg = LocalPlayer:FindFirstChild("PlayerGui")
local curr = obj
while curr and curr ~= pg do
if curr:IsA("GuiObject") and not curr.Visible then
return false
end
if curr:IsA("ScreenGui") and not curr.Enabled then
return false
end
curr = curr.Parent
end
return true
end
function readQuestWindow()
local pg = LocalPlayer:FindFirstChild("PlayerGui")
if not pg then return nil end
for _, path in ipairs(QuestWindowPaths) do
local parentPath = table.move(path, 1, #path - 1, 1, {})
local container = findPath(pg, parentPath)
if container then
local w = container:FindFirstChild(path[#path])
if w then
return isGuiChainVisible(w)
end
return false
end
end
return false
end
local ActiveQuestCache = { value = false, t = 0 }
function invalidateQuestCache()
ActiveQuestCache.t = 0
end
function readQuestWindowText()
local pg = LocalPlayer:FindFirstChild("PlayerGui")
if not pg then return nil end
for _, path in ipairs(QuestWindowPaths) do
local w = findPath(pg, path)
if w then
local parts = {}
for _, d in ipairs(w:GetDescendants()) do
if (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Text ~= "" then
parts[#parts + 1] = d.Text
end
end
if #parts == 0 then return nil end
return string.lower(table.concat(parts, " "))
end
end
return nil
end
local GuideDataRef, GuideDataTriedAt = nil, -math.huge
function getQuestData()
if not GuideDataRef and os.clock() - GuideDataTriedAt > 5 then
GuideDataTriedAt = os.clock()
local gm = ReplicatedStorage:FindFirstChild("GuideModule")
local gd = gm and gm:FindFirstChild("GuideData")
local mod = gd and needModule(gd)
if type(mod) == "table" and type(mod.Data) == "table" then
GuideDataRef = mod.Data
end
end
if not GuideDataRef then return nil, false end
return GuideDataRef.QuestData, true
end
function getQuestDataLevel(qd)
if type(qd) ~= "table" then return nil end
local keys = { "LevelReq", "Level", "QuestLevel", "MinLevel" }
for _, k in ipairs(keys) do
local v = tonumber(qd[k])
if v then return v end
end
local info = qd.Info
if type(info) == "table" then
for _, k in ipairs(keys) do
local v = tonumber(info[k])
if v then return v end
end
end
return nil
end
function questTextMatches(quest)
local qd, available = getQuestData()
if available and type(qd) == "table" then
if qd.InternalQuestName ~= quest.QuestName then return false end
local qdLevel = getQuestDataLevel(qd)
if qdLevel and quest.MinLevel and qdLevel ~= quest.MinLevel then return false end
local info = qd.Info
if quest.Name and type(info) == "table" and info.Name ~= nil then
return info.Name == quest.Name
end
return true
end
local text = readQuestWindowText()
if not text then return true end
return string.find(text, string.lower(quest.MobName), 1, true) ~= nil
end
function hasActiveQuest(force)
local now = os.clock()
if not force and now - ActiveQuestCache.t < 0 then
return ActiveQuestCache.value
end
local qd, available = getQuestData()
if available then
QuestStartFails = 0
QuestDetectBroken = false
local v = qd ~= nil
if not v and ActiveQuestKey and now - LastQuestAttempt < QuestGrace then
v = true
end
ActiveQuestCache.value = v
ActiveQuestCache.t = now
return v
end
local seen = readQuestWindow()
if seen then
QuestStartFails = 0
QuestDetectBroken = false
end
local value
if QuestDetectBroken and not seen then
value = ActiveQuestKey ~= nil and now - LastQuestAttempt < 90
else
value = seen
end
if not value and ActiveQuestKey and now - LastQuestAttempt < QuestGrace then
value = true
end
ActiveQuestCache.value = value
ActiveQuestCache.t = now
return value
end
local CharParts = setmetatable({}, { __mode = "k" })
local OrigCollide = setmetatable({}, { __mode = "k" })
local NoclipOn = false
local NoclipConn = nil
local PartAddedConn = nil
