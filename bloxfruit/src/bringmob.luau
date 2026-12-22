local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Enemies = workspace:FindFirstChild("Enemies")
local env = getgenv()

local _setHidden = type(sethiddenproperty) == "function" and sethiddenproperty or nil
local _setSim = type(setsimulationradius) == "function" and setsimulationradius or nil
local _isOwner = type(isnetworkowner) == "function" and isnetworkowner or nil
local _claimFn = type(env.CrystalClaimSimRadius) == "function" and env.CrystalClaimSimRadius or nil
local _claimBatchFn = type(env.CrystalClaimMobBatch) == "function" and env.CrystalClaimMobBatch or nil

local PosMon = nil
local NameM = nil
local lastBringErr = 0
local BringRange = math.huge
local CLAIM_UNLIMITED_RANGE = true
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

local OwnerFrameCache = setmetatable({}, { __mode = "k" })
local OwnerFrameStamp = 0

local function checkOwnerCached(hrp, stamp)
	if not hrp then return false end
	if not _isOwner then return true end
	if OwnerFrameStamp ~= stamp then
		table.clear(OwnerFrameCache)
		OwnerFrameStamp = stamp
	end
	local cached = OwnerFrameCache[hrp]
	if cached ~= nil then return cached end
	local ok, owned = pcall(_isOwner, hrp)
	local res = ok and (owned == true)
	OwnerFrameCache[hrp] = res
	return res
end

function ownsMob(mob)
	local hrp = mob and mob:FindFirstChild("HumanoidRootPart")
	if not hrp or not _isOwner then return nil end
	return checkOwnerCached(hrp, os.clock())
end

local function isOwnedStrict(mob, stamp)
	if not _isOwner then return true end
	local hrp = mob and mob:FindFirstChild("HumanoidRootPart")
	if not hrp then return false end
	return checkOwnerCached(hrp, stamp or os.clock())
end

function canPull(mob)
	return isOwnedStrict(mob)
end

local function claimMobsBatch(mobs)
	if _claimBatchFn then
		_claimBatchFn(mobs)
		return
	end
	if _claimFn then
		_claimFn()
	elseif _setSim or _setHidden then
		if _setSim then pcall(_setSim, math.huge, math.huge) end
		if _setHidden then pcall(_setHidden, LocalPlayer, "SimulationRadius", math.huge) end
	end
	if not _setHidden or not mobs then return end
	for i = 1, #mobs do
		local hrp = mobs[i] and mobs[i]:FindFirstChild("HumanoidRootPart")
		if hrp then
			pcall(_setHidden, hrp, "NetworkIsSleeping", false)
		end
	end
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
	if CLAIM_UNLIMITED_RANGE and #mobs > 0 then
		claimMobsBatch(mobs)
	end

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
			if isOwnedStrict(mob, now) then
				Gathered[mob] = Gathered[mob] or now
			else
				Gathered[mob] = nil
			end
		end
	end
	return first, false
end

function BringMob(Pos)
	if not Pos or not NameM then return end
	local candidates = getAliveMobs(NameM)
	if CLAIM_UNLIMITED_RANGE and #candidates > 0 then
		claimMobsBatch(candidates)
	end

	local first = FirstMob
	local now = os.clock()
	if first and isEnemyMob(first) then
		Gathered[first] = Gathered[first] or now
	end

	local maxDist = BringRange -- math.huge (ไม่จำกัดระยะ)
	for mob, t0 in pairs(Gathered) do
		if isEnemyMob(mob) and sameMobName(mob.Name, NameM) then
			local hrp = mob:FindFirstChild("HumanoidRootPart")
			if not hrp then continue end

			local owned = isOwnedStrict(mob, now)
			if not owned then
				if mob ~= first and (now - t0) > 5 then Gathered[mob] = nil end
				continue
			end

			local origin = FirstMobPos or hrp.Position
			if (hrp.Position - origin).Magnitude <= maxDist then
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
end[span_1](start_span)[span_1](end_span)
