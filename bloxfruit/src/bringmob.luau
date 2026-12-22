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
HoldCF = nil
end
lastSimRadiusAt = 0
function ownsMob(mob)
if sethiddenproperty and os.clock() - lastSimRadiusAt >= 0 then
lastSimRadiusAt = os.clock()
pcall(sethiddenproperty, LocalPlayer, "SimulationRadius", math.huge)
end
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
if first and isEnemyMob(first) and getHitPart(first) then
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
local hrp = first:FindFirstChild("HumanoidRootPart")
if hrp then
OrigCF[first] = OrigCF[first] or hrp.CFrame
if HoldCF then hrp.CFrame = HoldCF else HoldCF = hrp.CFrame end
setAnchorRoot(hrp)
end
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
if FirstMob and Gathered[FirstMob] and isEnemyMob(FirstMob) then
setAnchorRoot(FirstMob:FindFirstChild("HumanoidRootPart"))
end
for mob in pairs(Gathered) do
if mob ~= FirstMob and isEnemyMob(mob) and sameMobName(mob.Name, NameM) then
if not canPull(mob) then
if os.clock() - Gathered[mob] > 5 then Gathered[mob] = nil end
continue
end
local hrp = mob:FindFirstChild("HumanoidRootPart")
if hrp and FirstMobPos and (hrp.Position - FirstMobPos).Magnitude <= BringRange then
hrp.CanCollide = false
OrigCF[mob] = OrigCF[mob] or hrp.CFrame
hrp.CFrame = Pos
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
clearPullState()
end
end
