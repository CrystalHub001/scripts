function findNearestMob(mobName)
local root = getCharacterRoot()
local enemies = workspace:FindFirstChild("Enemies")
if not root or not enemies then return nil end
local best, bestDist = nil, math.huge
for _, mob in ipairs(enemies:GetChildren()) do
if mob:IsA("Model") and isAlive(mob) and (not mobName or sameMobName(mob.Name, mobName)) then
local part = getHitPart(mob)
if part then
local d = (part.Position - root.Position).Magnitude
if d < bestDist then
bestDist = d
best = mob
end
end
end
end
return best
end
function findIceAdmiral()
local enemies = workspace:FindFirstChild("Enemies")
if enemies then
for _, m in ipairs(enemies:GetChildren()) do
if m:IsA("Model") and string.find(string.lower(m.Name), "ice admiral", 1, true) and isAlive(m) then
return m
end
end
end
return nil
end
function hasValidCombatTarget(target)
return target ~= nil and target.Parent ~= nil and isAlive(target)
end
function equipWeapon(target)
local activeTarget = target or AttackTarget
if not hasValidCombatTarget(activeTarget) then
return false
end
local myRoot, targetPart = getCharacterRoot(), getHitPart(activeTarget)
if not myRoot or not targetPart then return false end
local hoverDist = Vector3.new(FarmOffsetX, FarmHeightOffset, FarmOffsetZ).Magnitude
if (myRoot.Position - targetPart.Position).Magnitude > hoverDist + 10 then return false end
local char = LocalPlayer.Character
local backpack = LocalPlayer:FindFirstChild("Backpack")
if not char or not backpack then return false end
local hum = char:FindFirstChildOfClass("Humanoid")
if not hum then return false end
local wanted = string.lower(SelectedToolTip)
for _, tool in ipairs(char:GetChildren()) do
if tool:IsA("Tool") and string.lower(tostring(tool.ToolTip)) == wanted then
return true
end
end
local now = os.clock()
if now - LastEquip < 0.2 then return false end
LastEquip = now
for _, tool in ipairs(backpack:GetChildren()) do
if tool:IsA("Tool") and string.lower(tostring(tool.ToolTip)) == wanted then
hum:EquipTool(tool)
return true
end
end
return false
end
function checkNoHit()
local root = getCharacterRoot()
if not root or not hasToolEquipped() then return end
local now = os.clock()
local watch = {}
for mob in pairs(Gathered) do watch[mob] = true end
if FirstMob then watch[FirstMob] = true end
if AttackTarget then watch[AttackTarget] = true end
for mob in pairs(watch) do
local hum = isEnemyMob(mob) and mob:FindFirstChildOfClass("Humanoid")
local part = hum and getHitPart(mob)
if not part or (part.Position - root.Position).Magnitude > AttackRange then
HitWatch[mob] = nil
else
local w = HitWatch[mob]
if not w or hum.Health < w.hp then
HitWatch[mob] = { hp = hum.Health, since = now }
elseif now - w.since > NoHitTimeout then
restoreMob(mob)
end
end
end
end
local CharAddedConn = LocalPlayer.CharacterAdded:Connect(function(char)
HoverBV = nil
IsTweening = false
if ActiveTween then
pcall(function() ActiveTween:Cancel() end)
ActiveTween = nil
end
AttackTarget = nil
NameM = nil
PosMon = nil
SecondSeaBusyKey = false
clearPullState()
rebuildCharParts(char)
LastEquip = 0
char:WaitForChild("HumanoidRootPart", 10)
task.wait(0.5)
if FarmEnabled or AutoSecondSeaEnabled or BossFarmEnabled then
setFlyHighlight(true)
end
end)
local bringLoopId = (env.CrystalBringLoop or 0) + 1
env.CrystalBringLoop = bringLoopId
task.spawn(function()
while env.CrystalBringLoop == bringLoopId do
if FarmEnabled and BringMobEnabled and NameM then
local now = os.clock()
if now - (LastGatherAt or 0) >= 0 then
LastGatherAt = now
pcall(function()
pickTarget(NameM)
local holder = FirstMob and Gathered[FirstMob] and isEnemyMob(FirstMob)
and FirstMob:FindFirstChild("HumanoidRootPart")
PosMon = holder and holder.CFrame or nil
end)
end
pcall(checkNoHit)
local okBring, errBring = pcall(BringMob, PosMon)
if not okBring and os.clock() - lastBringErr > 8 then
lastBringErr = os.clock()
task.spawn(warn, "[Crystal] BringMob error: " .. tostring(errBring))
end
RunService.Heartbeat:Wait()
else
task.wait(0.1)
end
end
end)
function hasToolEquipped()
local char = LocalPlayer.Character
return char ~= nil and char:FindFirstChildOfClass("Tool") ~= nil
end
function collectTargets(mobName, includeMobs)
local root = getCharacterRoot()
local enemies = workspace:FindFirstChild("Enemies")
if not root then return nil end
local origin = root.Position
local found = {}
if enemies and includeMobs ~= false then
for _, mob in ipairs(enemies:GetChildren()) do
if mob:IsA("Model") and (not mobName or sameMobName(mob.Name, mobName)) and isAlive(mob) then
local part = getHitPart(mob)
if part then
local d = (part.Position - origin).Magnitude
if d <= AttackRange then
found[#found + 1] = { mob = mob, part = part, dist = d }
end
end
end
end
end
if FarmEnabled and AttackCfg.Players then
for _, plr in ipairs(Players:GetPlayers()) do
local char = plr ~= LocalPlayer and plr.Character
if char and isAlive(char) and not char:FindFirstChildOfClass("ForceField") then
local part = getHitPart(char)
if part then
local d = (part.Position - origin).Magnitude
if d <= AttackRange then
found[#found + 1] = { mob = char, part = part, dist = d }
end
end
end
end
end
if #found == 0 then return nil end
table.sort(found, function(a, b) return a.dist < b.dist end)
return found
end
local ComboIndex = 0
MaxHitsPerCall = math.huge
function swing(targets)
if not targets then return false end
local valid = {}
for _, t in ipairs(targets) do
if t.part and t.part:IsDescendantOf(workspace) and isAlive(t.mob) then
valid[#valid + 1] = t
end
end
if #valid == 0 then return false end
local sender = resolveHitSender()
ComboIndex = ComboIndex % 3 + 1
local ok = pcall(function() RegisterAttack:FireServer(0.5, ComboIndex) end)
for from = 1, #valid, MaxHitsPerCall do
local primary = valid[from].part
local extra = {}
for j = from + 1, math.min(from + MaxHitsPerCall - 1, #valid) do
extra[#extra + 1] = { valid[j].mob, valid[j].part }
end
local sent = pcall(function()
if not (sender and pcall(sender, primary, extra)) then
RegisterHit:FireServer(primary, extra, nil, HitToken)
end
end)
ok = ok or sent
end
return ok
end
-- ตีเฉพาะตัวที่เลือดเยอะก่อน ให้เลือดเท่ากันแล้วตายพร้อมกัน
function evenOutTargets(list)
if not list then return nil end
local top = 0
for _, t in ipairs(list) do
local hum = t.mob:FindFirstChildOfClass("Humanoid")
if hum and not (Blacklist[t.mob] and Blacklist[t.mob] > os.clock()) then
top = math.max(top, hum.Health / hum.MaxHealth)
end
end
local out = {}
for _, t in ipairs(list) do
local hum = t.mob:FindFirstChildOfClass("Humanoid")
if hum and hum.Health / hum.MaxHealth >= top - 0.005 then out[#out + 1] = t end
end
return out
end
function FastAttack()
local char = LocalPlayer.Character
local root = getCharacterRoot()
if not char or not root then return false end
if not char:FindFirstChildOfClass("Tool") then return false end
local okNet, enemiesFolder = pcall(function()
local netMod = ReplicatedStorage:WaitForChild("Modules", 2):WaitForChild("Net", 2)
if netMod ~= Net then return nil end
return workspace:FindFirstChild("Enemies")
end)
if not okNet or not enemiesFolder then return false end
local t = AttackTarget
local hasTarget = t ~= nil and t.Parent ~= nil and isAlive(t)
local targets = evenOutTargets(collectTargets(hasTarget and t.Name or nil, hasTarget))
if not targets then return false end
local burst = AttackCfg.Fast and MultiAttack.Burst or 1
for _ = 1, burst do
swing(targets)
end
return true
end
local attackLoopId = (env.CrystalAttackLoop or 0) + 1
env.CrystalAttackLoop = attackLoopId
task.spawn(function()
local lastWarn = 0
while env.CrystalAttackLoop == attackLoopId do
local ok, err = pcall(function()
if FarmEnabled or BossFarmEnabled or (AutoSecondSeaEnabled and not SecondSeaBusyKey) then
local char = LocalPlayer.Character
local holdingKey = SecondSeaBusyKey or (char and char:FindFirstChild("Key") ~= nil)
if not holdingKey then
local t = AttackTarget
local hasMob = (t and t.Parent and isAlive(t))
or (AutoSecondSeaEnabled and findIceAdmiral())
local arrived = true
if (FarmEnabled or BossFarmEnabled) and t and t.Parent then
local myRoot, part = getCharacterRoot(), getHitPart(t)
if myRoot and part then
local reach = Vector3.new(FarmOffsetX, FarmHeightOffset, FarmOffsetZ).Magnitude + 10
arrived = (myRoot.Position - part.Position).Magnitude <= reach
end
end
if hasMob and arrived and (not FarmEnabled or hasActiveQuest()) then
equipWeapon(AttackTarget)
FastAttack()
end
end
end
end)
if not ok and os.clock() - lastWarn > 5 then
lastWarn = os.clock()
warn("[Crystal] attack loop error:", err)
end
task.wait(AttackCfg.Fast and (AttackCfg.DelayMs / 1000) or 0.5)
end
end)
