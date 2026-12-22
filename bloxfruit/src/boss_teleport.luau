function normBossName(n)
return (cleanMobName(n):lower():gsub("^the%s+", ""):gsub("%s*%[.-%]", ""))
end
function bossEntryFor(mobName)
local want = normBossName(mobName)
for _, entry in ipairs(BossSeaList[BossSeaId] or {}) do
if SelectedBosses[entry[1]] then
for _, alias in ipairs(entry) do
if normBossName(alias) == want then return entry end
end
end
end
return nil
end
function findSelectedBoss()
local root = getCharacterRoot()
local enemies = workspace:FindFirstChild("Enemies")
if not root or not enemies then return nil end
local best, bestDist = nil, math.huge
for _, mob in ipairs(enemies:GetChildren()) do
if isEnemyMob(mob) and bossEntryFor(mob.Name) then
local part = getHitPart(mob)
if part then
local d = (part.Position - root.Position).Magnitude
if d < bestDist then best, bestDist = mob, d end
end
end
end
return best
end
function bossLoop(myRun)
local lastNotice = 0
while BossFarmEnabled and myRun == BossRun do
local ok, err = pcall(function()
if FarmEnabled then
if os.clock() - lastNotice > 15 then
lastNotice = os.clock()
warn("[Crystal] Auto Farm Boss รออยู่ เพราะ auto farm (เลเวล) เปิดอยู่")
end
task.wait(0.5)
return
end
local boss = findSelectedBoss()
local root = getCharacterRoot()
local part = boss and getHitPart(boss)
if not (boss and part and root) then
AttackTarget = nil
if root then ensureHoverVelocity(root) end
task.wait(0.3)
return
end
AttackTarget = boss
NameM, PosMon = nil, nil
local hoverPos = part.Position + Vector3.new(FarmOffsetX, FarmHeightOffset, FarmOffsetZ)
local _, yaw, _ = root.CFrame:ToEulerAnglesYXZ()
local hoverCF = CFrame.new(hoverPos) * CFrame.Angles(0, yaw, 0)
if (root.Position - hoverPos).Magnitude > 4 then
travelTo(myRun, hoverCF, function()
return not BossFarmEnabled or myRun ~= BossRun or FarmEnabled or not isAlive(boss)
end)
elseif not IsTweening then
ensureHoverVelocity(root)
root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
root.CFrame = hoverCF
updateHoverPosition(root)
end
end)
if not ok then warn("[Crystal] boss loop error:", err) task.wait(1) end
RunService.Heartbeat:Wait()
end
if myRun == BossRun then
if not FarmEnabled then AttackTarget = nil end
if not FarmEnabled and not AutoSecondSeaEnabled then
setFlyHighlight(false)
stopTween()
end
end
end
Logic.BossFarm = function(v)
BossFarmEnabled = v
BossRun += 1
local myRun = BossRun
if not v then
if not FarmEnabled then AttackTarget = nil end
if not FarmEnabled and not AutoSecondSeaEnabled then
setFlyHighlight(false)
stopTween()
end
return
end
setFlyHighlight(true)
task.spawn(bossLoop, myRun)
end
function setBossSelection(list)
SelectedBosses = {}
for _, name in ipairs(list) do
for _, valid in ipairs(BossNames) do
if valid == name then SelectedBosses[name] = true end
end
end
end
BossDropdown = nil
pcall(function()
Main:Section({ Title = "Boss (Sea " .. tostring(BossSeaId) .. ")" })
BossDropdown = Main:Dropdown({
Title = "Select Boss",
Values = BossNames,
Value = {},
Multi = true,
Flag = "SelectBoss",
Callback = function(v) setBossSelection(normalizeMultiSelection(v)) end,
})
Main:Button({
Title = "Select All",
Callback = function()
setBossSelection(BossNames)
pcall(function() BossDropdown:Set(BossNames) end)
CrystalUI:Notify({ Title = "Boss", Content = "เลือกบอสทั้งหมด " .. #BossNames .. " ตัว", Duration = 2, Type = "success" })
end,
})
Main:Button({
Title = "Unselect All",
Callback = function()
setBossSelection({})
pcall(function() BossDropdown:Set({}) end)
CrystalUI:Notify({ Title = "Boss", Content = "ยกเลิกการเลือกบอสทั้งหมดแล้ว", Duration = 2, Type = "success" })
end,
})
Main:Toggle({
Title = "Auto Farm Boss",
Desc = "ตีบอสที่เลือกตามโลกที่อยู่ (ปิด auto farm เลเวลก่อนใช้)",
Default = false,
Flag = "AutoFarmBoss",
Callback = function(v) Logic.BossFarm(v) end,
})
end)
TeleportActive = false
TeleportRun = 0
TeleportMode = nil
SelectedNpc, SelectedIsland = nil, nil
function listNpcNames()
local seen, list = {}, {}
for _, root in ipairs({ workspace, ReplicatedStorage }) do
local folder = root:FindFirstChild("NPCs")
for _, npc in ipairs(folder and folder:GetChildren() or {}) do
if (npc:IsA("Model") or npc:IsA("BasePart")) and not seen[npc.Name] then
seen[npc.Name] = true
list[#list + 1] = npc.Name
end
end
end
table.sort(list)
return list
end
function listIslandNames()
local seen, list = {}, {}
local origin = workspace:FindFirstChild("_WorldOrigin")
local locations = origin and origin:FindFirstChild("Locations")
for _, loc in ipairs(locations and locations:GetChildren() or {}) do
if loc:IsA("BasePart") and not seen[loc.Name] then
seen[loc.Name] = true
list[#list + 1] = loc.Name
end
end
table.sort(list)
return list
end
function getNpcPosByName(name)
for _, root in ipairs({ workspace, ReplicatedStorage }) do
local folder = root:FindFirstChild("NPCs")
local npc = folder and folder:FindFirstChild(name)
if npc and npc:IsA("Model") then return npc:GetPivot().Position end
if npc and npc:IsA("BasePart") then return npc.Position end
end
return nil
end
function getIslandPosByName(name)
local origin = workspace:FindFirstChild("_WorldOrigin")
local locations = origin and origin:FindFirstChild("Locations")
local loc = locations and locations:FindFirstChild(name)
if loc and loc:IsA("BasePart") then return loc.Position + Vector3.new(0, 60, 0) end
return nil
end
function teleportGoal()
if TeleportMode == "npc" and SelectedNpc then
local pos = getNpcPosByName(SelectedNpc)
if pos then
requestNpcStream(pos)
return pos + Vector3.new(0, 4, 0)
end
elseif TeleportMode == "island" and SelectedIsland then
return getIslandPosByName(SelectedIsland)
end
return nil
end
function teleportLoop(myRun)
local lastWarn = 0
while TeleportActive and myRun == TeleportRun do
pcall(function()
if FarmEnabled or BossFarmEnabled then
if os.clock() - lastWarn > 15 then
lastWarn = os.clock()
warn("[Crystal] Teleport รออยู่ เพราะ auto farm / farm boss เปิดอยู่")
end
task.wait(0.5)
return
end
local goal, root = teleportGoal(), getCharacterRoot()
if not goal or not root then
if os.clock() - lastWarn > 5 then
lastWarn = os.clock()
warn("[Crystal] Teleport: ยังไม่พบจุดหมายที่เลือก")
end
task.wait(0.5)
return
end
if (root.Position - goal).Magnitude > 6 then
travelTo(myRun, CFrame.new(goal), function()
return not TeleportActive or myRun ~= TeleportRun or FarmEnabled or BossFarmEnabled
end)
else
ensureHoverVelocity(root)
end
end)
RunService.Heartbeat:Wait()
end
if myRun == TeleportRun and not (FarmEnabled or BossFarmEnabled or AutoSecondSeaEnabled) then
stopTween()
end
end
Logic.TeleportGo = function(mode, v)
TeleportRun += 1
local myRun = TeleportRun
if not v then
if TeleportMode == mode then
TeleportActive = false
if not (FarmEnabled or BossFarmEnabled or AutoSecondSeaEnabled) then stopTween() end
end
return
end
TeleportMode = mode
TeleportActive = true
task.spawn(teleportLoop, myRun)
end
function notifyTele(text, kind)
pcall(function()
CrystalUI:Notify({ Title = "Teleport", Content = text, Duration = 3, Type = kind or "info" })
end)
end
HopBusy = false
HopBlacklist = {}
HopMaxPlayers = 12
HopDiag = ""
HopTotal = 0
