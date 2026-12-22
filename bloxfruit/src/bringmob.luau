local PosMon = nil
local NameM = nil
local lastBringErr = 0
local BringRange = math.huge
local FirstMobPos = nil
local Gathered = setmetatable({}, { __mode = "k" })
OrigCF = setmetatable({}, { __mode = "k" })
Blacklist = setmetatable({}, { __mode = "k" })
HitWatch = setmetatable({}, { __mode = "k" })
NoHitTimeout = 4
BlacklistTime = 10
function isEnemyMob(model)
if not model or not model:IsA("Model") then return false end
local enemies = workspace:FindFirstChild("Enemies")
if not enemies or model.Parent ~= enemies then return false end
if Players:GetPlayerFromCharacter(model) then return false end
return isAlive(model)
end
local AnchoredRoot = nil
function setAnchorRoot(hrp)
if AnchoredRoot and AnchoredRoot ~= hrp then AnchoredRoot.Anchored = false end
AnchoredRoot = hrp
if hrp then hrp.Anchored = true end
end
function clearPullState()
setAnchorRoot(nil)
table.clear(Gathered)
FirstMob = nil
FirstMobPos = nil
LockCF = nil -- ปลดล็อกตัวเรา
LockMissSince = nil
DropCF = nil -- จุดใต้เท้าเรา
end
function ownsMob(mob)
local hrp = mob:FindFirstChild("HumanoidRootPart")
if not hrp or not isnetworkowner then return nil end -- nil = ตัวรันเช็กไม่ได้
local ok, owned = pcall(isnetworkowner, hrp)
if ok then return owned end
return nil
end
function canPull(mob)
return ownsMob(mob) ~= false
end
function getAliveMobs(mobName)
local list = {}
local enemies = workspace:FindFirstChild("Enemies")
if not enemies then return list end
for _, mob in ipairs(enemies:GetChildren()) do
if isEnemyMob(mob) and sameMobName(mob.Name, mobName) and getHitPart(mob)
and not (Blacklist[mob] and Blacklist[mob] > os.clock()) then
list[#list + 1] = mob
end
end
return list
end
function pickTarget(mobName)
local root = getCharacterRoot()
if not root then return nil, false end
local mobs = getAliveMobs(mobName)
local first = FirstMob
if not LockCF and first and isEnemyMob(first) and getHitPart(first) then
local firstDist = (getHitPart(first).Position - root.Position).Magnitude
local limit = (firstDist <= 100) and (firstDist - 30) or -math.huge
for _, mob in ipairs(mobs) do
if mob ~= first and (getHitPart(mob).Position - root.Position).Magnitude < limit then
clearPullState()
first = nil
break
end
end
end
if not (first and isEnemyMob(first) and sameMobName(first.Name, mobName) and getHitPart(first)) then
setAnchorRoot(nil)
first = nil
local pool = {}
for _, mob in ipairs(mobs) do
if Gathered[mob] then pool[#pool + 1] = mob end
end
if #pool == 0 then
clearPullState()
pool = mobs
end
local nearestDist = math.huge
for _, mob in ipairs(pool) do
local d = (getHitPart(mob).Position - root.Position).Magnitude
if d < nearestDist then
first, nearestDist = mob, d
end
end
if not first then return nil, false end
FirstMob = first
FirstMobPos = FirstMobPos or getHitPart(first).Position
end
Gathered[first] = Gathered[first] or os.clock()
for _, mob in ipairs(mobs) do
if mob ~= first then
if canPull(mob) then
Gathered[mob] = Gathered[mob] or os.clock()
else
Gathered[mob] = nil
end
end
end
return first, false
end
function BringMob(Pos)
if not Pos or not NameM then return end
-- ล็อกตัวเราแล้ว (มี Pos) ให้ดึงตัวแรกด้วยเสมอ ไม่ข้ามเพราะเช็กสิทธิ์
if FirstMob and isEnemyMob(FirstMob) then
Gathered[FirstMob] = Gathered[FirstMob] or os.clock()
end
for mob in pairs(Gathered) do
if isEnemyMob(mob) and sameMobName(mob.Name, NameM) then
if mob ~= FirstMob and not canPull(mob) then
if os.clock() - Gathered[mob] > 5 then Gathered[mob] = nil end
continue
end
local hrp = mob:FindFirstChild("HumanoidRootPart")
if hrp and FirstMobPos and (hrp.Position - FirstMobPos).Magnitude <= BringRange then
hrp.CanCollide = false
OrigCF[mob] = OrigCF[mob] or hrp.CFrame
hrp.CFrame = Pos
hrp.AssemblyLinearVelocity = Vector3.zero
end
end
end
end
function restoreMob(mob)
local hrp = mob:FindFirstChild("HumanoidRootPart")
if hrp then
if hrp == AnchoredRoot then setAnchorRoot(nil) end
hrp.Anchored = false
local cf = OrigCF[mob]
if cf then hrp.CFrame = cf end
end
OrigCF[mob] = nil
HitWatch[mob] = nil
Gathered[mob] = nil
Blacklist[mob] = os.clock() + BlacklistTime
if mob == FirstMob then
FirstMob = nil -- เลือกตัวใหม่โดยยังล็อกตัวอยู่
end
end
-- ดูแลสิทธิ์คุมมอน: Roblox รีเซ็ต SimulationRadius เป็นระยะ จึงตั้งซ้ำทุกเฟรมตอนฟาร์ม
local ownLoopId = (env.CrystalOwnLoop or 0) + 1
env.CrystalOwnLoop = ownLoopId
task.spawn(function()
local lastBlind = 0
while env.CrystalOwnLoop == ownLoopId do
if FarmEnabled and BringMobEnabled then
if sethiddenproperty then
pcall(sethiddenproperty, LocalPlayer, "SimulationRadius", 5000)
pcall(sethiddenproperty, LocalPlayer, "MaximumSimulationRadius", 5000)
pcall(sethiddenproperty, LocalPlayer, "MaxSimulationRadius", 5000)
end
if setsimulationradius then
pcall(setsimulationradius, 5000, 5000)
end
if not isnetworkowner and not sethiddenproperty and os.clock() - lastBlind > 30 then
lastBlind = os.clock()
task.spawn(warn, "[Crystal] ตัวรันนี้ไม่มี isnetworkowner/sethiddenproperty ขอสิทธิ์คุมมอนไม่ได้")
end
RunService.Heartbeat:Wait()
else
task.wait()
end
end
end)
