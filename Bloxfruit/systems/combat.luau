return function(ctx)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

ctx.env = ctx.env or {}
ctx.state = ctx.state or {}
ctx.State = ctx.State or ctx.state
local State = ctx.State
State.Cfg = State.Cfg or {
	SelectedToolTip = "Melee",
	FarmOffsetX = 0,
	FarmHeightOffset = 10,
	FarmOffsetZ = 0,
	AttackRange = 60,
	FastAttack = false,
	AttackPlayers = false,
	DelayMs = 100,
	MultiAttack = { Burst = 1 },
}
State.Flags = State.Flags or {}
State.Target = State.Target or {}
State.Quest = State.Quest or {}
State.isAlive = State.isAlive or function(model)
	local hum = model and model:FindFirstChildOfClass("Humanoid")
	return hum and hum.Health > 0
end
State.getCharacterRoot = State.getCharacterRoot or function()
	local char = LocalPlayer.Character
	return char and char:FindFirstChild("HumanoidRootPart")
end
State.getHitPart = State.getHitPart or function(model)
	return model and (model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Head"))
end

local Remote = ctx.Remote or ctx.core and ctx.core.remote or {
	resolveHitSender = function() return nil end,
	RegisterAttack = { FireServer = function() end },
	RegisterHit = { FireServer = function() end },
	HitToken = nil,
	Net = nil,
}
local Pull = ctx.Pull or { Blacklist = {} }

local Combat = {
	ComboIndex = 0,
	MaxHitsPerCall = math.huge,
	LastEquip = 0,
}

local function cleanMobName(n)
	return (tostring(n):gsub("%s*%[Lv%.?%s*%d+%]", ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function sameMobName(a, b)
	if a == b then return true end
	return cleanMobName(a):lower() == cleanMobName(b):lower()
end

function Combat.equipWeapon(target)
	local activeTarget = target or State.Target.Mob
	if not activeTarget or not activeTarget.Parent or not State.isAlive(activeTarget) then return false end
	local myRoot, targetPart = State.getCharacterRoot(), State.getHitPart(activeTarget)
	if not myRoot or not targetPart then return false end
	local cfg = State.Cfg
	local hoverDist = Vector3.new(cfg.FarmOffsetX, cfg.FarmHeightOffset, cfg.FarmOffsetZ).Magnitude
	if (myRoot.Position - targetPart.Position).Magnitude > hoverDist + 10 then return false end
	local char = LocalPlayer.Character
	local backpack = LocalPlayer:FindFirstChild("Backpack")
	if not char or not backpack then return false end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then return false end
	local wanted = string.lower(tostring(cfg.SelectedToolTip or "Melee"))
	for _, tool in ipairs(char:GetChildren()) do
		if tool:IsA("Tool") and string.lower(tostring(tool.ToolTip)) == wanted then return true end
	end
	local now = os.clock()
	if now - Combat.LastEquip < 0.2 then return false end
	Combat.LastEquip = now
	for _, tool in ipairs(backpack:GetChildren()) do
		if tool:IsA("Tool") and string.lower(tostring(tool.ToolTip)) == wanted then
			hum:EquipTool(tool)
			return true
		end
	end
	return false
end

function Combat.collectTargets(mobName, includeMobs)
	local root = State.getCharacterRoot()
	local enemies = workspace:FindFirstChild("Enemies")
	if not root then return nil end
	local origin = root.Position
	local found = {}
	if enemies and includeMobs ~= false then
		for _, mob in ipairs(enemies:GetChildren()) do
			if mob:IsA("Model") and (not mobName or sameMobName(mob.Name, mobName)) and State.isAlive(mob) then
				local part = State.getHitPart(mob)
				if part then
					local d = (part.Position - origin).Magnitude
					if d <= (State.Cfg.AttackRange or 60) then
						found[#found + 1] = { mob = mob, part = part, dist = d }
					end
				end
			end
		end
	end
	if State.Flags.Farm and State.Cfg.AttackPlayers then
		for _, plr in ipairs(Players:GetPlayers()) do
			local char = plr ~= LocalPlayer and plr.Character
			if char and State.isAlive(char) and not char:FindFirstChildOfClass("ForceField") then
				local part = State.getHitPart(char)
				if part then
					local d = (part.Position - origin).Magnitude
					if d <= (State.Cfg.AttackRange or 60) then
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

function Combat.evenOutTargets(list)
	if not list then return nil end
	local top = 0
	for _, t in ipairs(list) do
		local hum = t.mob:FindFirstChildOfClass("Humanoid")
		if hum and not (Pull.Blacklist[t.mob] and Pull.Blacklist[t.mob] > os.clock()) then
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

function Combat.swing(targets)
	if not targets then return false end
	local valid = {}
	for _, t in ipairs(targets) do
		if t.part and t.part:IsDescendantOf(workspace) and State.isAlive(t.mob) then
			valid[#valid + 1] = t
		end
	end
	if #valid == 0 then return false end
	local sender = type(Remote.resolveHitSender) == "function" and Remote.resolveHitSender() or nil
	Combat.ComboIndex = Combat.ComboIndex % 3 + 1
	local ok = pcall(function()
		if Remote.RegisterAttack and Remote.RegisterAttack.FireServer then
			Remote.RegisterAttack:FireServer(0.5, Combat.ComboIndex)
		end
	end)
	for from = 1, #valid, Combat.MaxHitsPerCall do
		local primary = valid[from].part
		local extra = {}
		for j = from + 1, math.min(from + Combat.MaxHitsPerCall - 1, #valid) do
			extra[#extra + 1] = { valid[j].mob, valid[j].part }
		end
		local sent = pcall(function()
			if not (sender and pcall(sender, primary, extra)) then
				if Remote.RegisterHit and Remote.RegisterHit.FireServer then
					Remote.RegisterHit:FireServer(primary, extra, nil, Remote.HitToken)
				end
			end
		end)
		ok = ok or sent
	end
	return ok
end

function Combat.fastAttack()
	local char = LocalPlayer.Character
	local root = State.getCharacterRoot()
	if not char or not root or not char:FindFirstChildOfClass("Tool") then return false end
	local okNet, enemiesFolder = pcall(function()
		local netMod = ReplicatedStorage:WaitForChild("Modules", 2):WaitForChild("Net", 2)
		if Remote.Net and netMod ~= Remote.Net then return nil end
		return workspace:FindFirstChild("Enemies")
	end)
	if not okNet or not enemiesFolder then return false end
	local t = State.Target.Mob
	local hasTarget = t ~= nil and t.Parent ~= nil and State.isAlive(t)
	local targets = Combat.evenOutTargets(Combat.collectTargets(hasTarget and t.Name or nil, hasTarget))
	if not targets then return false end
	local burst = State.Cfg.FastAttack and (State.Cfg.MultiAttack and State.Cfg.MultiAttack.Burst or 1) or 1
	for _ = 1, burst do Combat.swing(targets) end
	return true
end

local attackLoopId = (ctx.env.CrystalAttackLoop or 0) + 1
ctx.env.CrystalAttackLoop = attackLoopId
task.spawn(function()
	local lastWarn = 0
	while ctx.env.CrystalAttackLoop == attackLoopId do
		local ok, err = pcall(function()
			local F = State.Flags
			local Q = State.Quest
			if F.Farm or F.Boss or (F.SecondSea and not Q.SecondSeaBusyKey) then
				local char = LocalPlayer.Character
				local holdingKey = Q.SecondSeaBusyKey or (char and char:FindFirstChild("Key") ~= nil)
				if not holdingKey then
					local t = State.Target.Mob
					local hasMob = (t and t.Parent and State.isAlive(t))
						or (F.SecondSea and ctx.Quest and ctx.Quest.findIceAdmiral and ctx.Quest.findIceAdmiral())
					local arrived = true
					if (F.Farm or F.Boss) and t and t.Parent then
						local myRoot, part = State.getCharacterRoot(), State.getHitPart(t)
						if myRoot and part then
							local cfg = State.Cfg
							local reach = Vector3.new(cfg.FarmOffsetX, cfg.FarmHeightOffset, cfg.FarmOffsetZ).Magnitude + 10
							arrived = (myRoot.Position - part.Position).Magnitude <= reach
						end
					end
					local questOk = (not F.Farm) or (ctx.Quest and ctx.Quest.hasActiveQuest and ctx.Quest.hasActiveQuest())
					if hasMob and arrived and questOk then
						Combat.equipWeapon(State.Target.Mob)
						Combat.fastAttack()
					end
				end
			end
		end)
		if not ok and os.clock() - lastWarn > 5 then
			lastWarn = os.clock()
			warn("[Crystal] attack loop error:", err)
		end
		task.wait(State.Cfg.FastAttack and ((State.Cfg.DelayMs or 100) / 1000) or 0.5)
	end
end)

function Combat.cleanup()
	ctx.env.CrystalAttackLoop = (ctx.env.CrystalAttackLoop or 0) + 1
end

ctx.Combat = Combat
return Combat
end
