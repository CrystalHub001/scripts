local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local CFG = (getgenv and getgenv().CrystalHubConfig) or {}

-- การตั้งค่าไอคอนและชื่อ Hub กึ่งกลางหน้าจอ
local HUB_ICON_ID = "rbxassetid://103653520682670"
local HUB_TITLE = "Crystal Hub"
local HUB_GUI_NAME = "CrystalHubOverlayUI"
local HUB_STATE_ATTR = "CrystalHubRunning"

-- อ่านค่าจาก Config
local SELECTED_TEAM = (type(CFG.Team) == "string" and CFG.Team ~= "") and CFG.Team or "Pirates"
local AUTO_CHOOSE_TEAM = true
local AUTO_ENABLE_POTETO_MODE = (CFG.potetoMode ~= false)

local STAT_CFG = type(CFG.Stats) == "table" and CFG.Stats or {}
local AUTO_ADD_STAT = (STAT_CFG.AutoAdd ~= false)
local MAX_STAT_VALUE = tonumber(STAT_CFG.MaxValue) or 2400
local STAT_ORDER = (type(STAT_CFG.Order) == "table" and #STAT_CFG.Order > 0) and STAT_CFG.Order or { "Melee", "Defense" }

local CANDY_CFG = type(CFG.Candy2xExp) == "table" and CFG.Candy2xExp or {}
local AUTO_BUY_CANDY_2X = (CANDY_CFG.AutoBuy ~= false)
local CANDY_2X_COST = tonumber(CANDY_CFG.Cost) or 50

local COLLECT_CFG = type(CFG.Collect) == "table" and CFG.Collect or {}
local AUTO_PULL_FRUITS = (COLLECT_CFG.PullFruits ~= false)
local AUTO_COLLECT_CHESTS = (COLLECT_CFG.Chests ~= false)

local ATK_CFG = type(CFG.Attack) == "table" and CFG.Attack or {}
local RAW_ATTACK_MODE = string.lower(tostring(ATK_CFG.attackmode or "fast"))
local IS_FAST_ATTACK = (RAW_ATTACK_MODE == "fast")

local IDLE_CHECK_SECONDS = tonumber(CFG.IdleCheck) or 300

-- ค่าคงที่ภายในสคริปต์
local AUTO_BUY_BUSO = true
local BUSO_COST = 25000
local BUSO_ABILITY_NAME = "Buso"
local AUTO_EQUIP_BUSO = true

local AUTO_BUY_BLACK_LEG = true
local BLACK_LEG_COST = 150000
local BLACK_LEG_STYLE = "Black Leg"
local AUTO_BLACK_LEG_V = true
local BLACK_LEG_V_MASTERY = 150
local BLACK_LEG_V_INTERVAL = 5

local PREFERRED_CATEGORY = "Melee"
local FALLBACK_TOOL_NAME = "Combat"
local REMOTE_NAME = "M1Remote"

local ATTACKS_PER_FRAME = IS_FAST_ATTACK and 10 or 1
local EXTRA_RENDER_ATTACKS = IS_FAST_ATTACK and 6 or 0
local TOGGLE_COOLDOWN = IS_FAST_ATTACK and 0.03 or 0.25
local MONKEY_VERTICAL_OFFSET = 7
local DEFAULT_VERTICAL_OFFSET = 9
local MAX_ATTACK_DISTANCE = 20
local MAX_ISLAND_RADIUS = 2500

local UNDERGROUND_IDLE_OFFSET = -80
local CROWD_CHECK_RADIUS = 35
local SKY_OFFSET_Y = 350

local FALLBACK_PRISON_QUEST = {
	MinLevel = 175,
	MaxLevel = 199,
	Table = "SkyQuest",
	Number = 2,
	MobName = "Dark Master",
	IslandPos = Vector3.new(-5220, 395, -2278)
}

local QUEST_DATA = {
	{ MinLevel = 1,   MaxLevel = 9,   Table = "BanditQuest1",    Number = 1, MobName = "Bandit",              IslandPos = Vector3.new(1060, 20, 1547) },
	{ MinLevel = 10,  MaxLevel = 14,  Table = "JungleQuest",     Number = 1, MobName = "Monkey",              IslandPos = Vector3.new(-1601, 40, 153) },
	{ MinLevel = 15,  MaxLevel = 29,  Table = "JungleQuest",     Number = 2, MobName = "Gorilla",             IslandPos = Vector3.new(-1237, 25, -486) },
	{ MinLevel = 30,  MaxLevel = 39,  Table = "BuggyQuest1",     Number = 1, MobName = "Pirate",              IslandPos = Vector3.new(-1140, 15, 3828) },
	{ MinLevel = 40,  MaxLevel = 59,  Table = "BuggyQuest1",     Number = 2, MobName = "Brute",               IslandPos = Vector3.new(-1140, 15, 3828) },
	{ MinLevel = 60,  MaxLevel = 74,  Table = "DesertQuest",     Number = 1, MobName = "Desert Bandit",       IslandPos = Vector3.new(932, 15, 4484) },
	{ MinLevel = 75,  MaxLevel = 89,  Table = "DesertQuest",     Number = 2, MobName = "Desert Officer",      IslandPos = Vector3.new(1572, 15, 4373) },
	{ MinLevel = 90,  MaxLevel = 99,  Table = "SnowQuest",       Number = 1, MobName = "Snow Bandit",         IslandPos = Vector3.new(1386, 90, -1297) },
	{ MinLevel = 100, MaxLevel = 119, Table = "SnowQuest",       Number = 2, MobName = "Snowman",             IslandPos = Vector3.new(1386, 90, -1297) },
	{ MinLevel = 120, MaxLevel = 149, Table = "MarineQuest2",    Number = 1, MobName = "Chief Petty Officer", IslandPos = Vector3.new(-4855, 25, 4262) },
	{ MinLevel = 150, MaxLevel = 174, Table = "SkyQuest",        Number = 1, MobName = "Sky Bandit",          IslandPos = Vector3.new(-4970, 720, -2622) },
	{ MinLevel = 175, MaxLevel = 199, Table = "SkyQuest",        Number = 2, MobName = "Dark Master",         IslandPos = Vector3.new(-5220, 395, -2278) },
	{ MinLevel = 200, MaxLevel = 224, Table = "ImpelQuest",      Number = 1, MobName = "Warden",              IslandPos = Vector3.new(5308, 10, 474), AutoProbe = true, IsBossQuest = true, FallbackQuest = FALLBACK_PRISON_QUEST },
	{ MinLevel = 225, MaxLevel = 249, Table = "ImpelQuest",      Number = 2, MobName = "Chief Warden",        IslandPos = Vector3.new(5308, 10, 474), AutoProbe = true, IsBossQuest = true, FallbackQuest = FALLBACK_PRISON_QUEST },
	{ MinLevel = 250, MaxLevel = 274, Table = "ImpelQuest",      Number = 3, MobName = "Swan",                IslandPos = Vector3.new(5308, 10, 474), AutoProbe = true, IsBossQuest = true, FallbackQuest = FALLBACK_PRISON_QUEST },
	{ MinLevel = 275, MaxLevel = 299, Table = "ColosseumQuest",  Number = 2, MobName = "Gladiator",           IslandPos = Vector3.new(-1388, 15, -3345) },
	{ MinLevel = 300, MaxLevel = 324, Table = "MagmaQuest",      Number = 1, MobName = "Military Soldier",    IslandPos = Vector3.new(-5316, 15, 8515) },
	{ MinLevel = 325, MaxLevel = 374, Table = "MagmaQuest",      Number = 2, MobName = "Military Spy",        IslandPos = Vector3.new(-5784, 80, 8820) },
	{ MinLevel = 375, MaxLevel = 399, Table = "FishmanQuest",    Number = 1, MobName = "Fishman Warrior",     IslandPos = Vector3.new(61122, 25, 1569) },
	{ MinLevel = 400, MaxLevel = 449, Table = "FishmanQuest",    Number = 2, MobName = "Fishman Commando",    IslandPos = Vector3.new(61122, 25, 1569) },
	{ MinLevel = 450, MaxLevel = 474, Table = "SkyExp1Quest",    Number = 1, MobName = "God's Guard",         IslandPos = Vector3.new(-4721, 850, -1950) },
	{ MinLevel = 475, MaxLevel = 524, Table = "SkyExp1Quest",    Number = 2, MobName = "Shanda",              IslandPos = Vector3.new(-7863, 5550, -380) },
	{ MinLevel = 525, MaxLevel = 549, Table = "SkyExp2Quest",    Number = 1, MobName = "Royal Squad",         IslandPos = Vector3.new(-7903, 5640, -1411) },
	{ MinLevel = 550, MaxLevel = 624, Table = "SkyExp2Quest",    Number = 2, MobName = "Royal Soldier",       IslandPos = Vector3.new(-7903, 5640, -1411) },
	{ MinLevel = 625, MaxLevel = 649, Table = "FountainQuest",   Number = 1, MobName = "Galley Pirate",       IslandPos = Vector3.new(5258, 45, 4050) },
	{ MinLevel = 650, MaxLevel = 750, Table = "FountainQuest",   Number = 2, MobName = "Galley Captain",      IslandPos = Vector3.new(5650, 45, 4920) }
}

local savedMobPositions = {}

local function restoreSingleMob(mob, originalCFrame)
	if mob and mob.Parent then
		local root = mob:FindFirstChild("HumanoidRootPart") or mob:FindFirstChild("Head")
		if root and root:IsA("BasePart") then
			root.Anchored = false
			root.AssemblyLinearVelocity = Vector3.zero
			root.AssemblyAngularVelocity = Vector3.zero
			root.CFrame = originalCFrame
		end
	end
end

local function restoreSeparatedMobs(exceptMob)
	for mob, origCFrame in pairs(savedMobPositions) do
		if mob ~= exceptMob then
			restoreSingleMob(mob, origCFrame)
			savedMobPositions[mob] = nil
		end
	end
end

local function separateNearbyMobs(targetRoot)
	if not (targetRoot and targetRoot.Parent) then
		restoreSeparatedMobs(nil)
		return
	end

	local targetModel = targetRoot.Parent
	if savedMobPositions[targetModel] then
		restoreSingleMob(targetModel, savedMobPositions[targetModel])
		savedMobPositions[targetModel] = nil
	end

	local enemiesFolder = workspace:FindFirstChild("Enemies")
	if not enemiesFolder then return end

	for _, mob in ipairs(enemiesFolder:GetChildren()) do
		if mob:IsA("Model") and mob ~= targetModel and mob ~= LocalPlayer.Character then
			local hum = mob:FindFirstChildOfClass("Humanoid")
			local root = mob:FindFirstChild("HumanoidRootPart") or mob:FindFirstChild("Head")

			if hum and hum.Health > 0 and root and root:IsA("BasePart") and not Players:GetPlayerFromCharacter(mob) then
				local savedCFrame = savedMobPositions[mob]
				if savedCFrame then
					local skyPos = savedCFrame.Position + Vector3.new(0, SKY_OFFSET_Y, 0)
					root.Anchored = true
					root.AssemblyLinearVelocity = Vector3.zero
					root.AssemblyAngularVelocity = Vector3.zero
					root.CFrame = CFrame.new(skyPos)
				else
					local distToTarget = (root.Position - targetRoot.Position).Magnitude
					if distToTarget <= CROWD_CHECK_RADIUS then
						savedMobPositions[mob] = root.CFrame
						local skyPos = root.Position + Vector3.new(0, SKY_OFFSET_Y, 0)
						root.Anchored = true
						root.AssemblyLinearVelocity = Vector3.zero
						root.AssemblyAngularVelocity = Vector3.zero
						root.CFrame = CFrame.new(skyPos)
					end
				end
			elseif savedMobPositions[mob] then
				restoreSingleMob(mob, savedMobPositions[mob])
				savedMobPositions[mob] = nil
			end
		end
	end
end

local function getSafeIdlePos(islandPos)
	local destroyHeight = workspace.FallenPartsDestroyHeight
	if destroyHeight ~= destroyHeight or destroyHeight < -50000 then
		destroyHeight = -500
	end
	local minSafeY = destroyHeight + 50
	local targetY = math.max(islandPos.Y + UNDERGROUND_IDLE_OFFSET, minSafeY)
	return Vector3.new(islandPos.X, targetY, islandPos.Z)
end

local function findExistingOverlayGui()
	local gui = CoreGui:FindFirstChild(HUB_GUI_NAME)
	if gui then return gui end
	local pg = LocalPlayer:FindFirstChild("PlayerGui")
	if pg then
		return pg:FindFirstChild(HUB_GUI_NAME)
	end
	return nil
end

local function resetPlayerState()
	restoreSeparatedMobs(nil)
	local character = LocalPlayer.Character
	if character then
		local root = character:FindFirstChild("HumanoidRootPart")
		if root and root:IsA("BasePart") then
			root.Anchored = false
			local rayParams = RaycastParams.new()
			rayParams.FilterDescendantsInstances = { character }
			rayParams.FilterType = Enum.RaycastFilterType.Exclude
			local rayResult = workspace:Raycast(root.Position + Vector3.new(0, 400, 0), Vector3.new(0, -600, 0), rayParams)
			if rayResult then
				root.CFrame = CFrame.new(rayResult.Position + Vector3.new(0, 5, 0))
			end
		end
		for _, part in ipairs(character:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = true
			end
		end
		local hum = character:FindFirstChildOfClass("Humanoid")
		local cam = workspace.CurrentCamera
		if cam and hum then
			cam.CameraSubject = hum
			cam.CameraType = Enum.CameraType.Custom
		end
	end
end

if LocalPlayer:GetAttribute(HUB_STATE_ATTR) == true or findExistingOverlayGui() then
	LocalPlayer:SetAttribute(HUB_STATE_ATTR, false)
	local existing = findExistingOverlayGui()
	if existing then
		existing:Destroy()
	end
	resetPlayerState()
	return
end

LocalPlayer:SetAttribute(HUB_STATE_ATTR, true)

local isDestroyed = false
local boughtBuso = false
local boughtBlackLeg = false
local cachedTarget = nil
local cachedHumanoid = nil
local cachedTool = nil
local cachedRemote = nil
local activeFarmQuest = nil
local lastAcceptedQuestKey = nil
local lastIdleIslandKey = nil
local canAttackNow = false
local probeIndex = 1
local lastScanTime = 0
local lastVKeyTime = 0
local lastAbandonTime = 0
local lastToolToggleTime = 0
local lastBusoAttemptTime = 0
local lastEquipBusoTime = 0
local lastActivityTime = os.clock()

local function tryChooseTeam()
	if not AUTO_CHOOSE_TEAM then return end
	if LocalPlayer.Team and string.lower(LocalPlayer.Team.Name) == string.lower(SELECTED_TEAM) then
		return
	end
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local teamChosen = remotes and remotes:FindFirstChild("TeamChosen")
	if teamChosen and teamChosen:IsA("RemoteEvent") then
		pcall(function()
			teamChosen:FireServer(SELECTED_TEAM)
		end)
	end
end

local function enablePotetoMode()
	if not AUTO_ENABLE_POTETO_MODE then return end

	task.spawn(function()
		local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
		if playerGui then
			for _, obj in ipairs(playerGui:GetDescendants()) do
				if obj:IsA("TextButton") or obj:IsA("ImageButton") then
					local nameMatch = string.find(string.lower(obj.Name), "fast", 1, true)
					local textMatch = obj:IsA("TextButton") and string.find(string.lower(obj.Text), "fast mode", 1, true)
					if nameMatch or textMatch then
						local isOff = obj:IsA("TextButton") and string.find(string.lower(obj.Text), "off", 1, true)
						local isOn = obj:IsA("TextButton") and string.find(string.lower(obj.Text), "on", 1, true)
						if isOff or not isOn then
							pcall(function()
								if type(firesignal) == "function" then
									firesignal(obj.MouseButton1Click)
								else
									for _, conn in ipairs(getconnections(obj.MouseButton1Click)) do
										conn:Fire()
									end
								end
							end)
						end
					end
				end
			end
		end
	end)

	pcall(function()
		Lighting.GlobalShadows = false
		Lighting.FogEnd = 9e9
		for _, v in ipairs(Lighting:GetChildren()) do
			if v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("BloomEffect") or v:IsA("DepthOfFieldEffect") then
				v.Enabled = false
			end
		end
	end)

	pcall(function()
		local terrain = workspace:FindFirstChildOfClass("Terrain")
		if terrain then
			terrain.WaterWaveSize = 0
			terrain.WaterWaveSpeed = 0
			terrain.WaterReflectance = 0
			terrain.WaterTransparency = 0
		end
		settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
	end)

	for _, desc in ipairs(workspace:GetDescendants()) do
		if desc:IsA("ParticleEmitter") or desc:IsA("Trail") or desc:IsA("Smoke") or desc:IsA("Fire") or desc:IsA("Sparkles") then
			desc.Enabled = false
		elseif desc:IsA("BasePart") then
			desc.CastShadow = false
		end
	end
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = HUB_GUI_NAME
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
local ok = pcall(function()
	screenGui.Parent = CoreGui
end)
if not ok then
	screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local centerHolder = Instance.new("Frame")
centerHolder.Size = UDim2.new(0, 180, 0, 118)
centerHolder.Position = UDim2.new(0.5, -90, 0.5, -59)
centerHolder.BackgroundTransparency = 1
centerHolder.Parent = screenGui

local iconImage = Instance.new("ImageLabel")
iconImage.Size = UDim2.new(0, 74, 0, 74)
iconImage.Position = UDim2.new(0.5, -37, 0, 0)
iconImage.BackgroundTransparency = 1
iconImage.Image = HUB_ICON_ID
iconImage.ScaleType = Enum.ScaleType.Fit
iconImage.Parent = centerHolder

local hubLabel = Instance.new("TextLabel")
hubLabel.Size = UDim2.new(1, 0, 0, 36)
hubLabel.Position = UDim2.new(0, 0, 0, 78)
hubLabel.BackgroundTransparency = 1
hubLabel.Text = HUB_TITLE
hubLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
hubLabel.Font = Enum.Font.Arcade
hubLabel.TextScaled = true
hubLabel.Parent = centerHolder

local function isActive()
	return (not isDestroyed) and (LocalPlayer:GetAttribute(HUB_STATE_ATTR) == true)
end

local function stopAll()
	if isDestroyed then return end
	isDestroyed = true
	canAttackNow = false
	LocalPlayer:SetAttribute(HUB_STATE_ATTR, false)
	cachedTarget = nil
	cachedHumanoid = nil
	resetPlayerState()
	if screenGui and screenGui.Parent then
		screenGui:Destroy()
	end
end

screenGui.Destroying:Connect(function()
	isDestroyed = true
	canAttackNow = false
	LocalPlayer:SetAttribute(HUB_STATE_ATTR, false)
	resetPlayerState()
end)

local function lockCameraToPlayer(myHum)
	local cam = workspace.CurrentCamera
	local hum = myHum
	if not hum then
		local character = LocalPlayer.Character
		hum = character and character:FindFirstChildOfClass("Humanoid")
	end
	if cam and hum then
		if cam.CameraSubject ~= hum then
			cam.CameraSubject = hum
		end
		if cam.CameraType ~= Enum.CameraType.Custom then
			cam.CameraType = Enum.CameraType.Custom
		end
	end
end

local function setCharacterNoClip(character, state)
	if not character then return end
	for _, part in ipairs(character:GetDescendants()) do
		if part:IsA("BasePart") then
			part.CanCollide = not state
		end
	end
end

local function hasActive2xExp()
	local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
	local mainGui = playerGui and playerGui:FindFirstChild("Main")
	local levelGui = mainGui and mainGui:FindFirstChild("Level")
	local expObj = levelGui and levelGui:FindFirstChild("Exp")
	if not expObj then
		return false
	end

	if expObj:IsA("TextLabel") or expObj:IsA("TextButton") then
		if expObj.Visible and string.find(string.lower(expObj.Text), "2x", 1, true) then
			return true
		end
	end

	for _, desc in ipairs(expObj:GetDescendants()) do
		if desc:IsA("GuiObject") and desc.Visible then
			local lowerName = string.lower(desc.Name)
			if string.find(lowerName, "2x", 1, true) or string.find(lowerName, "double", 1, true) then
				return true
			end
			if (desc:IsA("TextLabel") or desc:IsA("TextButton")) and string.find(string.lower(desc.Text), "2x", 1, true) then
				return true
			end
		end
	end

	return false
end

local function getPlayerCandy()
	local dataFolder = LocalPlayer:FindFirstChild("Data")
	local candyObj = dataFolder and dataFolder:FindFirstChild("Candy")
	if candyObj and (candyObj:IsA("IntValue") or candyObj:IsA("NumberValue")) then
		return candyObj.Value
	end
	return 0
end

local function tryBuyCandy2xExp()
	if not AUTO_BUY_CANDY_2X then return end
	if hasActive2xExp() then return end
	if getPlayerCandy() < CANDY_2X_COST then return end

	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local testingEvent = remotes and remotes:FindFirstChild("TestingEvent")
	if testingEvent and testingEvent:IsA("RemoteFunction") then
		pcall(function()
			testingEvent:InvokeServer("Candy", "Buy", 1, 1)
		end)
	end
end

local function isDroppedFruitTool(item)
	if not item:IsA("Tool") then return false end
	if item.Parent ~= workspace then return false end
	if LocalPlayer.Character and item:IsDescendantOf(LocalPlayer.Character) then return false end

	local lowerName = string.lower(item.Name)
	if string.find(lowerName, "fruit", 1, true) then
		return true
	end
	local handle = item:FindFirstChild("Handle")
	if handle and handle:IsA("BasePart") then
		return true
	end
	return false
end

local function pullFruitsToPlayer()
	if not AUTO_PULL_FRUITS then return end
	local character = LocalPlayer.Character
	local myRoot = character and character:FindFirstChild("HumanoidRootPart")
	if not myRoot then return end

	for _, obj in ipairs(workspace:GetChildren()) do
		if not isActive() then return end
		if isDroppedFruitTool(obj) then
			pcall(function()
				for _, part in ipairs(obj:GetDescendants()) do
					if part:IsA("BasePart") then
						part.Anchored = false
						part.CanCollide = false
						part.CFrame = myRoot.CFrame
						if type(firetouchinterest) == "function" then
							firetouchinterest(myRoot, part, 0)
							firetouchinterest(myRoot, part, 1)
						end
					end
				end
			end)
		end
	end
end

local function getStyleMastery(styleName)
	local masteryFolder = LocalPlayer:FindFirstChild("MasteryData")
	local styleFolder = masteryFolder and masteryFolder:FindFirstChild(styleName)
	local masteryObj = styleFolder and styleFolder:FindFirstChild("Mastery")
	if masteryObj and (masteryObj:IsA("IntValue") or masteryObj:IsA("NumberValue")) then
		return masteryObj.Value
	end
	return 0
end

local function tryUseBlackLegV()
	if not AUTO_BLACK_LEG_V then return end
	if not canAttackNow then return end

	local now = os.clock()
	if (now - lastVKeyTime) < BLACK_LEG_V_INTERVAL then return end

	if getStyleMastery(BLACK_LEG_STYLE) >= BLACK_LEG_V_MASTERY then
		local character = LocalPlayer.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local backpack = LocalPlayer:FindFirstChild("Backpack")
		local blackLegTool = (character and character:FindFirstChild(BLACK_LEG_STYLE))
			or (backpack and backpack:FindFirstChild(BLACK_LEG_STYLE))

		if humanoid and humanoid.Health > 0 and blackLegTool and blackLegTool:IsA("Tool") then
			lastVKeyTime = now
			humanoid:EquipTool(blackLegTool)
			task.wait(0.05)

			pcall(function()
				VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.V, false, game)
				task.wait(0.05)
				VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.V, false, game)
			end)
		end
	end
end

local function collectChests()
	if not AUTO_COLLECT_CHESTS then return end
	local character = LocalPlayer.Character
	local myRoot = character and character:FindFirstChild("HumanoidRootPart")
	if not myRoot then return end

	local chestsFolder = workspace:FindFirstChild("Chests")
	if not chestsFolder then return end

	for _, desc in ipairs(chestsFolder:GetDescendants()) do
		if not isActive() then return end
		if desc:IsA("TouchTransmitter") and desc.Parent and desc.Parent:IsA("BasePart") then
			local part = desc.Parent
			if type(firetouchinterest) == "function" then
				pcall(function()
					firetouchinterest(myRoot, part, 0)
					firetouchinterest(myRoot, part, 1)
				end)
			elseif not cachedTarget and (myRoot.Position - part.Position).Magnitude <= 150 then
				myRoot.CFrame = part.CFrame
			end
		end
	end
end

local function getPlayerLevel()
	local levelObj = LocalPlayer:FindFirstChild("Level")
	if levelObj and (levelObj:IsA("IntValue") or levelObj:IsA("NumberValue")) then
		return levelObj.Value
	end
	return 1
end

local function getAvailablePoints()
	local ptsObj = LocalPlayer:FindFirstChild("AvailablePoints")
	if ptsObj and (ptsObj:IsA("IntValue") or ptsObj:IsA("NumberValue")) then
		return ptsObj.Value
	end
	return 0
end

local function getStatValue(statName)
	local statObj = LocalPlayer:FindFirstChild(statName)
	if statObj and (statObj:IsA("IntValue") or statObj:IsA("NumberValue")) then
		return statObj.Value
	end
	return 0
end

local function tryAddStat()
	if not AUTO_ADD_STAT then return end

	local pointsLeft = getAvailablePoints()
	if pointsLeft <= 0 then return end

	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local requestAddStat = remotes and remotes:FindFirstChild("RequestAddStat")
	if not (requestAddStat and requestAddStat:IsA("RemoteEvent")) then return end

	for _, statName in ipairs(STAT_ORDER) do
		if pointsLeft <= 0 then break end
		local currentVal = getStatValue(statName)
		if currentVal < MAX_STAT_VALUE then
			local needed = MAX_STAT_VALUE - currentVal
			local addAmount = math.min(pointsLeft, needed)
			if addAmount > 0 then
				pcall(function()
					requestAddStat:FireServer(statName, addAmount)
				end)
				pointsLeft = pointsLeft - addAmount
			end
		end
	end
end

local function getPlayerBeli()
	local sources = {
		LocalPlayer:FindFirstChild("Data"),
		LocalPlayer:FindFirstChild("leaderstats"),
		LocalPlayer
	}
	for _, parentObj in ipairs(sources) do
		if parentObj then
			local beliObj = parentObj:FindFirstChild("Beli")
			if beliObj and (beliObj:IsA("IntValue") or beliObj:IsA("NumberValue")) then
				return beliObj.Value
			end
		end
	end
	return 0
end

local function isBusoCurrentlyActive()
	local busoObj = LocalPlayer:FindFirstChild("Buso")
	if busoObj and busoObj:IsA("BoolValue") then
		return busoObj.Value == true
	end

	local busoVisual = LocalPlayer:FindFirstChild("BusoVisual")
	if busoVisual and (busoVisual:IsA("IntValue") or busoVisual:IsA("NumberValue")) then
		return busoVisual.Value > 0
	end

	return false
end

local function hasBusoUnlocked()
	if isBusoCurrentlyActive() then
		boughtBuso = true
		return true
	end
	if boughtBuso then return true end

	local busoRes = LocalPlayer:FindFirstChild("BusoResistance")
	if busoRes and (busoRes:IsA("IntValue") or busoRes:IsA("NumberValue")) and busoRes.Value > 0 then
		boughtBuso = true
		return true
	end

	for _, folderName in ipairs({ "Abilities", "AbilityData", "MasteryData", "Data", "UnlockedAbilities" }) do
		local folder = LocalPlayer:FindFirstChild(folderName)
		if folder and folder:FindFirstChild(BUSO_ABILITY_NAME) then
			boughtBuso = true
			return true
		end
	end
	return false
end

local function tryBuyAndEquipBuso()
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local now = os.clock()

	if remotes and AUTO_BUY_BUSO and (not hasBusoUnlocked()) and getPlayerBeli() >= BUSO_COST then
		if (now - lastBusoAttemptTime) >= 1.5 then
			lastBusoAttemptTime = now
			local beliBefore = getPlayerBeli()

			local abilityReq = remotes:FindFirstChild("AbilityTeacherRequest")
			if abilityReq then
				if abilityReq:IsA("RemoteFunction") then
					pcall(function() abilityReq:InvokeServer("Buy", "Buso") end)
					if getPlayerBeli() == beliBefore then
						pcall(function() abilityReq:InvokeServer("Buy", "Aura") end)
					end
				elseif abilityReq:IsA("RemoteEvent") then
					pcall(function() abilityReq:FireServer("Buy", "Buso") end)
				end
			end

			if getPlayerBeli() == beliBefore then
				local commF = remotes:FindFirstChild("CommF_")
				if commF and commF:IsA("RemoteFunction") then
					pcall(function() commF:InvokeServer("BuyHaki", "Buso") end)
				end
			end

			if getPlayerBeli() < beliBefore or hasBusoUnlocked() then
				boughtBuso = true
			end
		end
	end

	if AUTO_EQUIP_BUSO then
		local character = LocalPlayer.Character
		local hum = character and character:FindFirstChildOfClass("Humanoid")
		if character and hum and hum.Health > 0 and (not isBusoCurrentlyActive()) then
			if (now - lastEquipBusoTime) >= 1.0 then
				lastEquipBusoTime = now

				if remotes then
					local equipBuso = remotes:FindFirstChild("EquipBuso")
					if equipBuso then
						if equipBuso:IsA("RemoteEvent") then
							pcall(function() equipBuso:FireServer() end)
						elseif equipBuso:IsA("RemoteFunction") then
							pcall(function() equipBuso:InvokeServer() end)
						end
					end

					if not isBusoCurrentlyActive() then
						local commF = remotes:FindFirstChild("CommF_")
						if commF and commF:IsA("RemoteFunction") then
							pcall(function() commF:InvokeServer("Buso") end)
						end
					end
				end

				task.spawn(function()
					task.wait(0.2)
					if isActive() and LocalPlayer.Character and (not isBusoCurrentlyActive()) then
						pcall(function()
							VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.J, false, game)
							task.wait(0.05)
							VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.J, false, game)
						end)
					end
				end)
			end
		end
	end
end

local function hasStyleInInventory(styleName)
	local lowerStyle = string.lower(styleName)
	local containers = {
		LocalPlayer.Character,
		LocalPlayer:FindFirstChild("Backpack")
	}
	for _, container in ipairs(containers) do
		if container then
			for _, item in ipairs(container:GetChildren()) do
				if item:IsA("Tool") and string.lower(item.Name) == lowerStyle then
					return true
				end
			end
		end
	end
	return false
end

local function tryBuyBlackLeg()
	if not AUTO_BUY_BLACK_LEG or boughtBlackLeg then return end
	if hasStyleInInventory(BLACK_LEG_STYLE) then
		boughtBlackLeg = true
		return
	end

	if getPlayerBeli() >= BLACK_LEG_COST then
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		local fightStyleReq = remotes and remotes:FindFirstChild("FightStyleRequest")
		if fightStyleReq and fightStyleReq:IsA("RemoteFunction") then
			pcall(function()
				fightStyleReq:InvokeServer("Buy", BLACK_LEG_STYLE)
			end)
			if hasStyleInInventory(BLACK_LEG_STYLE) then
				boughtBlackLeg = true
				cachedTool = nil
				cachedRemote = nil
			end
		end
	end
end

local function getQuestForLevel(level)
	local selected = QUEST_DATA[1]
	for _, quest in ipairs(QUEST_DATA) do
		if level >= quest.MinLevel and (not quest.MaxLevel or level <= quest.MaxLevel) then
			return quest
		elseif level >= quest.MinLevel then
			selected = quest
		end
	end
	return selected
end

local function getQuestKey(questInfo)
	if not questInfo then return "" end
	return tostring(questInfo.Table) .. "_" .. tostring(questInfo.Number)
end

local function getActiveQuestStatus()
	local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
	if not playerGui then return false, "" end

	local function inspectQuestContainer(container)
		local foundQuestText = false
		local combinedText = ""
		for _, child in ipairs(container:GetDescendants()) do
			if child:IsA("TextLabel") and child.Visible and child.Text ~= "" then
				local txt = string.lower(child.Text)
				combinedText = combinedText .. " " .. txt
				if string.find(txt, "defeat", 1, true) or string.match(txt, "%d+/%d+") then
					foundQuestText = true
				end
			end
		end
		return foundQuestText, combinedText
	end

	local mainGui = playerGui:FindFirstChild("Main")
	local questFrame = mainGui and mainGui:FindFirstChild("Quest")
	if questFrame and questFrame:IsA("GuiObject") then
		if not questFrame.Visible then
			return false, ""
		end
		return inspectQuestContainer(questFrame)
	end

	for _, gui in ipairs(playerGui:GetDescendants()) do
		if gui:IsA("Frame") and string.find(string.lower(gui.Name), "quest", 1, true) and gui.Visible then
			local okQuest, text = inspectQuestContainer(gui)
			if okQuest then
				return true, text
			end
		end
	end

	return false, ""
end

local function hasActiveQuest()
	local active, _ = getActiveQuestStatus()
	return active
end

local function isQuestVerifiedForTarget(questInfo)
	if not questInfo then return false end
	local active, questText = getActiveQuestStatus()
	if not active then
		return false
	end

	local expectedMob = string.lower(questInfo.MobName or "")
	if expectedMob == "" then
		return true
	end

	if expectedMob == "warden" then
		if string.find(questText, "chief warden", 1, true) then
			return false
		end
		return string.find(questText, "warden", 1, true) ~= nil
	end

	return string.find(questText, expectedMob, 1, true) ~= nil
end

local function getQuestRequestRemote()
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local questRequest = remotes and remotes:FindFirstChild("QuestRequest")
	if questRequest and questRequest:IsA("RemoteFunction") then
		return questRequest
	end
	return nil
end

local function invokeStartQuestWithNumber(questRequest, tableName, questNumber)
	pcall(function()
		questRequest:InvokeServer(
			"StartQuest",
			{
				Number = questNumber,
				Table = tableName
			}
		)
	end)
end

local function abandonAndStartQuest(questInfo, shouldAbandon)
	if not questInfo then return end
	local questRequest = getQuestRequestRemote()
	if not questRequest then return end

	local currentKey = getQuestKey(questInfo)
	local now = os.clock()

	if shouldAbandon and (now - lastAbandonTime) >= 1.2 then
		lastAbandonTime = now
		pcall(function()
			questRequest:InvokeServer("AbandonQuest")
		end)
		task.wait(0.25)
	end

	if lastAcceptedQuestKey ~= currentKey then
		probeIndex = 1
	end

	local candidateNumbers = { questInfo.Number, 1, 2, 3, 4, 5, 6 }
	local chosenNumber = candidateNumbers[probeIndex] or questInfo.Number

	invokeStartQuestWithNumber(questRequest, questInfo.Table, chosenNumber)
	lastAcceptedQuestKey = currentKey

	if questInfo.AutoProbe and not hasActiveQuest() then
		probeIndex = (probeIndex % #candidateNumbers) + 1
	end
end

local function refreshToolAndRemote()
	if cachedTool and cachedTool.Parent and cachedRemote and cachedRemote.Parent == cachedTool then
		return cachedTool, cachedRemote
	end

	local containers = {
		LocalPlayer.Character,
		LocalPlayer:FindFirstChild("Backpack")
	}

	local fallbackTool = nil
	for _, container in ipairs(containers) do
		if container then
			for _, item in ipairs(container:GetChildren()) do
				if item:IsA("Tool") then
					local category = item:GetAttribute("ToolCategory")
					if type(category) == "string" and string.lower(category) == string.lower(PREFERRED_CATEGORY) then
						cachedTool = item
						cachedRemote = item:FindFirstChild(REMOTE_NAME)
						return cachedTool, cachedRemote
					end
					if not fallbackTool and item.Name == FALLBACK_TOOL_NAME then
						fallbackTool = item
					end
				end
			end
		end
	end

	if fallbackTool then
		cachedTool = fallbackTool
		cachedRemote = fallbackTool:FindFirstChild(REMOTE_NAME)
	end

	return cachedTool, cachedRemote
end

local function performAttack(character, myHum, attackCount)
	if attackCount <= 0 then return end
	local tool, remote = refreshToolAndRemote()
	if not (tool and remote and remote:IsA("RemoteEvent")) then return end

	local backpack = LocalPlayer:FindFirstChild("Backpack")
	local now = os.clock()

	if IS_FAST_ATTACK then
		if (now - lastToolToggleTime) >= TOGGLE_COOLDOWN then
			lastToolToggleTime = now
			if tool.Parent ~= character then
				myHum:EquipTool(tool)
			elseif backpack then
				tool.Parent = backpack
				myHum:EquipTool(tool)
			end
		elseif tool.Parent ~= character then
			myHum:EquipTool(tool)
		end
	else
		if tool.Parent ~= character then
			myHum:EquipTool(tool)
		end
	end

	for _ = 1, attackCount do
		remote:FireServer(1)
	end

	if IS_FAST_ATTACK and backpack and tool.Parent == character then
		tool.Parent = backpack
	end
end

local function normalizeMobName(rawName)
	local cleaned = string.gsub(rawName, "%s*%[.-%]%s*", "")
	cleaned = string.gsub(cleaned, "^%s+", "")
	cleaned = string.gsub(cleaned, "%s+$", "")
	return string.lower(cleaned)
end

local function getAttackHeightForTarget(targetRoot)
	local mobModel = targetRoot and targetRoot.Parent
	local mobName = mobModel and normalizeMobName(mobModel.Name) or ""
	if mobName == "monkey" or mobName == "gorilla" then
		return MONKEY_VERTICAL_OFFSET
	end
	return DEFAULT_VERTICAL_OFFSET
end

local function isMobAliveAndValid(targetRoot, targetHum, expectedMobName)
	if not (targetRoot and targetRoot.Parent and targetHum and targetHum.Parent) then
		return false
	end
	local enemiesFolder = workspace:FindFirstChild("Enemies")
	if enemiesFolder and not targetRoot:IsDescendantOf(enemiesFolder) then
		return false
	end
	if targetHum.Health <= 0 or targetHum:GetState() == Enum.HumanoidStateType.Dead then
		return false
	end
	if expectedMobName and expectedMobName ~= "" then
		if normalizeMobName(targetRoot.Parent.Name) ~= string.lower(expectedMobName) then
			return false
		end
	end
	return true
end

local function findNearestMob(myRoot, questInfo)
	if not questInfo then return nil, nil end

	local targetMobName = string.lower(questInfo.MobName or "")
	local islandPos = questInfo.IslandPos

	local nearestRoot = nil
	local nearestHum = nil
	local shortestDist = math.huge

	local enemiesFolder = workspace:FindFirstChild("Enemies")
	local candidates = enemiesFolder and enemiesFolder:GetChildren() or {}

	for _, mob in ipairs(candidates) do
		if mob:IsA("Model") and mob ~= LocalPlayer.Character then
			local cleanName = normalizeMobName(mob.Name)
			if cleanName == targetMobName then
				local hum = mob:FindFirstChildOfClass("Humanoid")
				local root = mob:FindFirstChild("HumanoidRootPart") or mob:FindFirstChild("Head")
				if hum and hum.Health > 0 and hum:GetState() ~= Enum.HumanoidStateType.Dead and root and root:IsA("BasePart") and not Players:GetPlayerFromCharacter(mob) then
					local comparePos = savedMobPositions[mob] and savedMobPositions[mob].Position or root.Position
					local inIsland = (not islandPos) or ((comparePos - islandPos).Magnitude <= MAX_ISLAND_RADIUS)
					if inIsland then
						local dist = (myRoot.Position - comparePos).Magnitude
						if dist < shortestDist then
							shortestDist = dist
							nearestRoot = root
							nearestHum = hum
						end
					end
				end
			end
		end
	end

	return nearestRoot, nearestHum
end

local function resolveActiveQuestAndTarget(myRoot, levelQuest)
	if not levelQuest then
		return nil, nil, nil
	end

	if levelQuest.IsBossQuest and levelQuest.FallbackQuest then
		local bossRoot, bossHum = findNearestMob(myRoot, levelQuest)
		if bossRoot and bossHum then
			return levelQuest, bossRoot, bossHum
		end

		local fbQuest = levelQuest.FallbackQuest
		local fbRoot, fbHum = findNearestMob(myRoot, fbQuest)
		return fbQuest, fbRoot, fbHum
	end

	local mobRoot, mobHum = findNearestMob(myRoot, levelQuest)
	return levelQuest, mobRoot, mobHum
end

tryChooseTeam()
enablePotetoMode()

task.spawn(function()
	while isActive() do
		tryChooseTeam()
		tryBuyCandy2xExp()
		pullFruitsToPlayer()
		collectChests()
		tryBuyAndEquipBuso()
		tryBuyBlackLeg()
		tryAddStat()
		tryUseBlackLegV()

		local currentQuest = activeFarmQuest or getQuestForLevel(getPlayerLevel())
		local currentQuestKey = getQuestKey(currentQuest)
		local active = hasActiveQuest()
		local questMatches = isQuestVerifiedForTarget(currentQuest)

		if not active then
			abandonAndStartQuest(currentQuest, false)
		elseif (not questMatches) or (lastAcceptedQuestKey and lastAcceptedQuestKey ~= currentQuestKey) then
			abandonAndStartQuest(currentQuest, true)
		end

		task.wait(0.25)
	end
	stopAll()
end)

local renderConn
renderConn = RunService.RenderStepped:Connect(function()
	if not isActive() then
		renderConn:Disconnect()
		return
	end

	if not canAttackNow or EXTRA_RENDER_ATTACKS <= 0 then
		return
	end

	local character = LocalPlayer.Character
	local myRoot = character and character:FindFirstChild("HumanoidRootPart")
	local myHum = character and character:FindFirstChildOfClass("Humanoid")
	if not (myRoot and myHum and myHum.Health > 0) then
		return
	end

	local questInfo = activeFarmQuest or getQuestForLevel(getPlayerLevel())
	local expectedName = questInfo and questInfo.MobName or ""

	if not isMobAliveAndValid(cachedTarget, cachedHumanoid, expectedName) then
		canAttackNow = false
		cachedTarget = nil
		cachedHumanoid = nil
		return
	end

	if not isQuestVerifiedForTarget(questInfo) then
		canAttackNow = false
		return
	end

	local distToTarget = (myRoot.Position - cachedTarget.Position).Magnitude
	if distToTarget > MAX_ATTACK_DISTANCE then
		return
	end

	performAttack(character, myHum, EXTRA_RENDER_ATTACKS)
end)

local heartbeatConn
heartbeatConn = RunService.Heartbeat:Connect(function()
	if not isActive() then
		heartbeatConn:Disconnect()
		if renderConn then
			renderConn:Disconnect()
		end
		stopAll()
		return
	end

	local character = LocalPlayer.Character
	local myRoot = character and character:FindFirstChild("HumanoidRootPart")
	local myHum = character and character:FindFirstChildOfClass("Humanoid")
	if not (myRoot and myHum and myHum.Health > 0) then
		canAttackNow = false
		return
	end

	setCharacterNoClip(character, true)
	lockCameraToPlayer(myHum)

	local currentLevel = getPlayerLevel()
	local levelQuest = getQuestForLevel(currentLevel)
	local checkQuest = activeFarmQuest or levelQuest
	local targetMobName = checkQuest and checkQuest.MobName or ""

	if cachedTarget and not isMobAliveAndValid(cachedTarget, cachedHumanoid, targetMobName) then
		cachedTarget = nil
		cachedHumanoid = nil
		canAttackNow = false
	end

	local scanInterval = cachedTarget and 0.25 or 0.4
	local now = os.clock()
	local needNewTarget = (not cachedTarget) or ((now - lastScanTime) >= scanInterval)

	if needNewTarget then
		lastScanTime = now
		activeFarmQuest, cachedTarget, cachedHumanoid = resolveActiveQuestAndTarget(myRoot, levelQuest)
	end

	local questInfo = activeFarmQuest or levelQuest
	local expectedName = questInfo and questInfo.MobName or ""
	local questReady = isQuestVerifiedForTarget(questInfo)
	local targetReady = isMobAliveAndValid(cachedTarget, cachedHumanoid, expectedName)

	if questReady and targetReady then
		lastActivityTime = now
		lastIdleIslandKey = nil
		if myRoot.Anchored then
			myRoot.Anchored = false
		end
		myRoot.AssemblyLinearVelocity = Vector3.zero
		myRoot.AssemblyAngularVelocity = Vector3.zero

		separateNearbyMobs(cachedTarget)

		local attackHeight = getAttackHeightForTarget(cachedTarget)
		local targetPos = cachedTarget.Position + Vector3.new(0, attackHeight, 0)
		myRoot.CFrame = CFrame.lookAt(targetPos, cachedTarget.Position)

		if (myRoot.Position - cachedTarget.Position).Magnitude <= MAX_ATTACK_DISTANCE then
			canAttackNow = true
			performAttack(character, myHum, ATTACKS_PER_FRAME)
		else
			canAttackNow = false
		end
	else
		canAttackNow = false
		cachedTarget = nil
		cachedHumanoid = nil

		restoreSeparatedMobs(nil)

		local backpack = LocalPlayer:FindFirstChild("Backpack")
		if backpack then
			for _, item in ipairs(character:GetChildren()) do
				if item:IsA("Tool") then
					item.Parent = backpack
				end
			end
		end

		if questInfo and questInfo.IslandPos then
			local safeHidePos = getSafeIdlePos(questInfo.IslandPos)
			local islandKey = tostring(safeHidePos)
			local distToHide = (myRoot.Position - safeHidePos).Magnitude

			if IDLE_CHECK_SECONDS > 0 and (now - lastActivityTime) >= IDLE_CHECK_SECONDS then
				lastActivityTime = now
				lastIdleIslandKey = nil
				lastAcceptedQuestKey = nil
				lastScanTime = 0
			end

			if lastIdleIslandKey ~= islandKey or distToHide > 15 then
				lastIdleIslandKey = islandKey
				myRoot.Anchored = false
				myRoot.AssemblyLinearVelocity = Vector3.zero
				myRoot.AssemblyAngularVelocity = Vector3.zero
				myRoot.CFrame = CFrame.new(safeHidePos)
			end
			myRoot.AssemblyLinearVelocity = Vector3.zero
			myRoot.AssemblyAngularVelocity = Vector3.zero
			if not myRoot.Anchored then
				myRoot.Anchored = true
			end
		end
	end
end)
