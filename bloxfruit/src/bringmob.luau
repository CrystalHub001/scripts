local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Enemies = workspace:FindFirstChild("Enemies")
local env = getgenv()

local _setHidden = type(sethiddenproperty) == "function" and sethiddenproperty or nil
local _setSim = type(setsimulationradius) == "function" and setsimulationradius or nil
local _isOwner = type(isnetworkowner) == "function" and isnetworkowner or nil
local _claimFn = type(env.CrystalClaimSimRadius) == "function" and env.CrystalClaimSimRadius or nil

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

local function getEnemies()
	if not Enemies or not Enemies.Parent then
		Enemies = workspace:FindFirstChild("Enemies")
	end
	return Enemies
end

function isEnemyMob(model)
	if not model or not model:IsA("Model") then return false end
	local enemies = getEnemies()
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
	LockCF = nil
	LockMissSince = nil
	DropCF = nil
end

function ownsMob(mob)
	local hrp = mob and mob:FindFirstChild("HumanoidRootPart")
	if not hrp or not _isOwner then return nil end
	local ok, owned = pcall(_isOwner, hrp)
	return ok and owned or nil
end

local function isOwnedStrict(mob)
	if not _isOwner then return true end -- ตัวรันเช็กไม่ได้ให้ผ่านต่อ
	return ownsMob(mob) == true
end

function canPull(mob)
	return isOwnedStrict(mob)
end

function getAliveMobs(mobName)
	local list = {}
	local enemies = getEnemies()
	if not enemies then return list end
	local now = os.clock()
	for _, mob in ipairs(enemies:GetChildren()) do
		if isEnemyMob(mob) and sameMobName(mob.Name, mobName) and getHitPart(mob)
			and not (Blacklist[mob] and Blacklist[mob] > now) then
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
	local now = os.clock()
	Gathered[first] = Gathered[first] or now
	for _, mob in ipairs(mobs) do
		if mob ~= first then
			if isOwnedStrict(mob) then
				Gathered[mob] = Gathered[mob] or now
			else
				Gathered[mob] = nil
			end
		end
	end
	return first, false
end

local function blastWake(firstMob, gatheredMap, mobName)
	if _claimFn then
		_claimFn()
	else
		if _setSim then pcall(_setSim, math.huge, math.huge) end
		if _setHidden then
			pcall(_setHidden, LocalPlayer, "SimulationRadius", math.huge)
			pcall(_setHidden, LocalPlayer, "MaxSimulationRadius", math.huge)
			pcall(_setHidden, LocalPlayer, "MaximumSimulationRadius", math.huge)
		end
	end
	if not _setHidden then return end

	local hrp0 = firstMob and firstMob:FindFirstChild("HumanoidRootPart")
	if hrp0 then pcall(_setHidden, hrp0, "NetworkIsSleeping", false) end

	if gatheredMap then
		for mob in pairs(gatheredMap) do
			local hrp = mob and mob:FindFirstChild("HumanoidRootPart")
			if hrp then pcall(_setHidden, hrp, "NetworkIsSleeping", false) end
		end
	end

	local enemies = getEnemies()
	if enemies and mobName then
		for _, mob in ipairs(enemies:GetChildren()) do
			if sameMobName(mob.Name, mobName) then
				local hrp = mob:FindFirstChild("HumanoidRootPart")
				if hrp then pcall(_setHidden, hrp, "NetworkIsSleeping", false) end
			end
		end
	end
end

function BringMob(Pos)
	if not Pos or not NameM then return end
	local first = FirstMob
	blastWake(first, Gathered, NameM)
	local now = os.clock()
	if first and isEnemyMob(first) then
		Gathered[first] = Gathered[first] or now
	end
	local maxDist = BringRange
	local origin = FirstMobPos
	for mob, t0 in pairs(Gathered) do
		if isEnemyMob(mob) and sameMobName(mob.Name, NameM) then
			if mob ~= first and not isOwnedStrict(mob) then
				if (now - t0) > 5 then Gathered[mob] = nil end
				continue
			end
			local hrp = mob:FindFirstChild("HumanoidRootPart")
			if hrp and origin and (hrp.Position - origin).Magnitude <= maxDist then
				if mob == first and _isOwner and not isOwnedStrict(mob) then
					continue -- ตัวแรกยังไม่ตกเป็นของเราก็รอสิทธิ์ก่อน ไม่ฝืนดึง
				end
				hrp.CanCollide = false
				if not OrigCF[mob] then OrigCF[mob] = hrp.CFrame end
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
		FirstMob = nil
	end
end

if not _isOwner and not _setHidden and not _setSim then
	task.spawn(warn, "[Crystal] ตัวรันนี้ไม่มี API ขอสิทธิ์คุมมอน")
end
