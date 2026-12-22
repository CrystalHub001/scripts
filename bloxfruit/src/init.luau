if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local env = getgenv()

do
	local t = LocalPlayer.Team
	local function isValidTeam(team)
		return team ~= nil and (team.Name == "Pirates" or team.Name == "Marines")
	end
	if not isValidTeam(t) then
		local waited = os.clock()
		repeat
			task.wait(0.05)
			t = LocalPlayer.Team
		until isValidTeam(t) or (os.clock() - waited >= 2)
		if not isValidTeam(t) then
			local rem = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_")
			pcall(rem.InvokeServer, rem, "SetTeam2", "Pirates")
		end
	end
end

local function stopSimLoop()
	env.CrystalOwnLoop = (env.CrystalOwnLoop or 0) + 1
	local old = env.CrystalSimConns
	env.CrystalSimConns = nil
	if old then
		for _, c in ipairs(old) do pcall(c.Disconnect, c) end
	end
	local c1 = env.CrystalSimConn
	env.CrystalSimConn = nil
	if c1 then c1:Disconnect() end
end

if type(env.CrystalHubCleanup) == "function" then
	pcall(env.CrystalHubCleanup)
	env.CrystalHubCleanup = nil
end
stopSimLoop()

local SIM_RADIUS = math.huge
local _setSim = type(setsimulationradius) == "function" and setsimulationradius or nil
local _setHidden = type(sethiddenproperty) == "function" and sethiddenproperty or nil
local _hasOwner = type(isnetworkowner) == "function"

local function rawClaim()
	if _setSim then pcall(_setSim, SIM_RADIUS, SIM_RADIUS) end
	if _setHidden then
		pcall(_setHidden, LocalPlayer, "SimulationRadius", SIM_RADIUS)
	end
end

local function claimMobBatch(mobs)
	rawClaim()
	if not _setHidden or not mobs then return end
	for i = 1, #mobs do
		local mob = mobs[i]
		local hrp = mob and mob:FindFirstChild("HumanoidRootPart")
		if hrp then
			pcall(_setHidden, hrp, "NetworkIsSleeping", false)
		end
	end
end

env.CrystalClaimSimRadius = rawClaim
env.CrystalClaimMobBatch = claimMobBatch
env.CrystalStopSimLoop = stopSimLoop

if _setSim or _setHidden then
	if _setHidden then
		pcall(_setHidden, LocalPlayer, "MaxSimulationRadius", SIM_RADIUS)
		pcall(_setHidden, LocalPlayer, "MaximumSimulationRadius", SIM_RADIUS)
	end
	rawClaim()

	local loopId = env.CrystalOwnLoop
	-- ขอรัศมีทุกจังหวะของเฟรม: ก่อนฟิสิกส์, หลังฟิสิกส์ และก่อนเรนเดอร์
	local conns = {}
	local function tick()
		if env.CrystalOwnLoop ~= loopId then return stopSimLoop() end
		rawClaim()
	end
	for _, name in ipairs({ "PreSimulation", "PostSimulation", "Heartbeat", "Stepped", "PreAnimation", "PreRender" }) do
		local sig = select(2, pcall(function() return RunService[name] end))
		if typeof(sig) == "RBXScriptSignal" then conns[#conns + 1] = sig:Connect(tick) end
	end
	env.CrystalSimConns = conns
elseif not _hasOwner then
	warn("[Crystal] ตัวรันนี้ไม่มี API ขยาย SimulationRadius")
end

function guiParents()
	local list = {}
	pcall(function() if gethui then list[#list + 1] = gethui() end end)
	pcall(function() list[#list + 1] = game:GetService("CoreGui") end)
	pcall(function() list[#list + 1] = LocalPlayer:WaitForChild("PlayerGui") end)
	return list
end

local GuiBefore = {}
for _, parent in ipairs(guiParents()) do
	pcall(function()
		for _, g in ipairs(parent:GetChildren()) do GuiBefore[g] = true end
	end)
end
