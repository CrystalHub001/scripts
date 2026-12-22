if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local env = getgenv()

do
	local t = LocalPlayer.Team
	if not t or (t.Name ~= "Pirates" and t.Name ~= "Marines") then
		local waited = os.clock()
		repeat
			task.wait(0.05)
			t = LocalPlayer.Team
		until (t and (t.Name == "Pirates" or t.Name == "Marines")) or (os.clock() - waited >= 2)
		if not t or (t.Name ~= "Pirates" and t.Name ~= "Marines") then
			local rem = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_")
			pcall(rem.InvokeServer, rem, "SetTeam2", "Pirates")
		end
	end
end

local function stopSimLoop()
	env.CrystalOwnLoop = (env.CrystalOwnLoop or 0) + 1
	local c1, c2, c3 = env.CrystalSimConn, env.CrystalSimConn2, env.CrystalSimConn3
	env.CrystalSimConn, env.CrystalSimConn2, env.CrystalSimConn3 = nil, nil, nil
	if c1 then c1:Disconnect() end
	if c2 then c2:Disconnect() end
	if c3 then c3:Disconnect() end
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

local function blastRadius()
	if _setSim then pcall(_setSim, SIM_RADIUS, SIM_RADIUS) end
	if _setHidden then
		pcall(_setHidden, LocalPlayer, "SimulationRadius", SIM_RADIUS)
		pcall(_setHidden, LocalPlayer, "MaxSimulationRadius", SIM_RADIUS)
		pcall(_setHidden, LocalPlayer, "MaximumSimulationRadius", SIM_RADIUS)
	end
end

env.CrystalClaimSimRadius = blastRadius
env.CrystalStopSimLoop = stopSimLoop

if _setSim or _setHidden then
	blastRadius()
	local loopId = env.CrystalOwnLoop
	local function tick()
		if env.CrystalOwnLoop ~= loopId then return stopSimLoop() end
		blastRadius()
	end
	env.CrystalSimConn = RunService.PreSimulation:Connect(tick)
	env.CrystalSimConn2 = RunService.Heartbeat:Connect(tick)
	env.CrystalSimConn3 = RunService.Stepped:Connect(tick)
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
