return function(ctx)
local State = ctx.State or ctx.state or {}
State.Cfg = State.Cfg or {
	SelectedToolTip = "Melee",
	TweenSpeed = 200,
	NearSpeed = 200,
	FarmHeightOffset = 10,
	FarmOffsetX = 0,
	FarmOffsetZ = 0,
	FastAttack = false,
	AttackPlayers = false,
	FarmMode = "Level",
	DelayMs = 100,
}
State.Flags = State.Flags or {}
State.fire = State.fire or function() end

local Visual = ctx.Visual or { StatusStart = os.time(), setDisableFx = function() end }
local Shop = ctx.Shop or { buyStyle = function() end }
local Boss = ctx.Boss or { BossSeaId = 1, BossNames = {}, setSelection = function() end }
local Server = ctx.Server or { rejoin = function() end, hopServer = function() end }
local Remote = ctx.Remote or { invoke = function() end }
local Window = ctx.Window or ctx.window

if not Window or type(Window.Tab) ~= "function" then
	warn("[Bloxfruit Tabs] Window is nil; skipped UI tab build")
	return
end

local function normalizeMultiSelection(v)
	local result = {}
	if type(v) == "table" then
		if #v > 0 then
			for _, item in ipairs(v) do
				if type(item) == "string" then table.insert(result, item) end
			end
		else
			for key, enabled in pairs(v) do
				if enabled and type(key) == "string" then table.insert(result, key) end
			end
		end
	elseif type(v) == "string" and v ~= "" then
		table.insert(result, v)
	end
	return result
end

local StatusTab = Window:Tab({ Title = "Status", Icon = "chart-bar" })
local FarmSettings = Window:Tab({ Title = "Farm Settings", Icon = "settings" })
FarmSettings:Section({ Title = "Weapon" })
local Main = Window:Tab({ Title = "Main", Icon = "house" })
Main:Section({ Title = "Combat / Farm" })
local QuestTab = Window:Tab({ Title = "Quest", Icon = "scroll" })
QuestTab:Section({ Title = "Sea Progression" })
local StatsTab = Window:Tab({ Title = "Stats", Icon = "chart-bar" })
StatsTab:Section({ Title = "Auto Stats" })
local ShopTab = Window:Tab({ Title = "Shop", Icon = "shopping-cart" })
ShopTab:Section({ Title = "Haki" })
local TeleportTab = Window:Tab({ Title = "Teleport", Icon = "map-pin" })

FarmSettings:Dropdown({
	Title = "Select Weapon",
	Values = { "Melee", "Sword", "Blox Fruit", "Gun" },
	Value = "Melee",
	Flag = "SelectWeapon",
	Callback = function(v) State.Cfg.SelectedToolTip = v end,
})

FarmSettings:Section({ Title = "Movement" })
FarmSettings:Slider({
	Title = "Tween Speed", Min = 50, Max = 500, Default = State.Cfg.TweenSpeed, Increment = 10, Flag = "TweenSpeed",
	Callback = function(v)
		State.Cfg.TweenSpeed = tonumber(v) or 200
		if State.Cfg.NearSpeed < State.Cfg.TweenSpeed then State.Cfg.NearSpeed = State.Cfg.TweenSpeed end
	end,
})

FarmSettings:Section({ Title = "Position Offset" })
for _, spec in ipairs({
	{ "Offset X", -100, 100, 0, "FarmOffsetX", "FarmOffsetX" },
	{ "Offset Y", -50, 150, State.Cfg.FarmHeightOffset, "FarmOffsetY", "FarmHeightOffset" },
	{ "Offset Z", -100, 100, 0, "FarmOffsetZ", "FarmOffsetZ" },
}) do
	FarmSettings:Slider({
		Title = spec[1], Min = spec[2], Max = spec[3], Default = spec[4], Increment = 1, Flag = spec[5],
		Callback = function(v) State.Cfg[spec[6]] = tonumber(v) or 0 end,
	})
end

FarmSettings:Section({ Title = "Bring Mob" })
FarmSettings:Toggle({ Title = "Bring Mob", Default = true, Flag = "BringMob", Callback = function(v) State.Flags.BringMob = v end })

FarmSettings:Section({ Title = "Attack" })
FarmSettings:Toggle({ Title = "Fast Attack", Default = State.Cfg.FastAttack, Flag = "FastAttack", Callback = function(v) State.Cfg.FastAttack = v end })
FarmSettings:Toggle({ Title = "Attack Players", Default = State.Cfg.AttackPlayers, Flag = "AttackPlayers", Callback = function(v) State.Cfg.AttackPlayers = v end })
FarmSettings:Toggle({ Title = "Auto Use Aura Haki", Default = false, Flag = "AutoAuraHaki", Callback = function(v) State.fire("AutoHaki", v) end })

FarmSettings:Section({ Title = "Visual" })
FarmSettings:Toggle({
	Title = "Disable Fx",
	Desc = "ปิดเอฟเฟกต์ภาพ (อนุภาค เทรล บีม ไฟ ควัน ระเบิด) ให้เกมเบาลง",
	Default = false, Flag = "DisableFx",
	Callback = function(v) Visual.setDisableFx(v) end,
})

Main:Dropdown({
	Title = "Farm Mode", Values = { "Level", "Bone", "Cake Mobs" }, Value = "Level", Flag = "FarmMode",
	Callback = function(v)
		if type(v) == "table" then v = v[1] end
		if type(v) == "string" then State.Cfg.FarmMode = v end
	end,
})
Main:Toggle({
	Title = "auto farm", Desc = "เช็ก QuestWindow, รับเควส, Tween และตีเร็วสุด", Default = false, Flag = "AutoQuestTweenFarm",
	Callback = function(v) State.fire("FarmToggle", v) end,
})

Main:Section({ Title = "Boss (Sea " .. tostring(Boss.BossSeaId or 1) .. ")" })
local BossDropdown = Main:Dropdown({
	Title = "Select Boss", Values = Boss.BossNames or {}, Value = {}, Multi = true, Flag = "SelectBoss",
	Callback = function(v) Boss.setSelection(normalizeMultiSelection(v)) end,
})
Main:Button({
	Title = "Select All",
	Callback = function()
		Boss.setSelection(Boss.BossNames or {})
		pcall(function() BossDropdown:Set(Boss.BossNames or {}) end)
	end,
})
Main:Button({
	Title = "Unselect All",
	Callback = function()
		Boss.setSelection({})
		pcall(function() BossDropdown:Set({}) end)
	end,
})
Main:Toggle({ Title = "Auto Farm Boss", Default = false, Flag = "AutoFarmBoss", Callback = function(v) State.fire("BossFarm", v) end })

QuestTab:Toggle({
	Title = "Auto Second Sea", Desc = "ทำเควสไปโลก 2 อัตโนมัติ (Lv. 700+)", Default = false, Flag = "AutoSecondSea",
	Callback = function(v) State.fire("AutoSecondSea", v) end,
})

StatsTab:Dropdown({
	Title = "Select Stat", Values = { "Melee", "Defense", "Sword", "Gun", "Blox Fruit" }, Value = { "Melee" }, Multi = true, Flag = "SelectStat",
	Callback = function(v) State.Cfg.SelectedStats = normalizeMultiSelection(v) end,
})
StatsTab:Toggle({ Title = "Auto Stats", Default = false, Flag = "AutoStats", Callback = function(v) State.fire("AutoStats", v) end })

ShopTab:Button({ Title = "Buy Geppo", Callback = function() State.fire("BuyHaki", "Geppo", "Geppo") end })
ShopTab:Button({ Title = "Buy Soru", Callback = function() State.fire("BuyHaki", "Soru", "Soru") end })
ShopTab:Button({ Title = "Buy Aura Haki", Callback = function() State.fire("BuyHaki", "Aura Haki", "Buso") end })
ShopTab:Section({ Title = "Fighting Style" })
for _, style in ipairs({
	{ "Dark Step", "150,000 Beli", { "BuyBlackLeg" } },
	{ "Electro", "500,000 Beli", { "BuyElectro" } },
	{ "Water Kung Fu", "750,000 Beli", { "BuyFishmanKarate" } },
	{ "Dragon Breath", "1,500 Frag", { "BlackbeardReward", "DragonClaw", "2" }, { "BlackbeardReward", "DragonClaw", "1" } },
	{ "Superhuman", "3,000,000 Beli", { "BuySuperhuman" } },
	{ "Death Step", "2,500,000 Beli + 5,000 Frag", { "BuyDeathStep" } },
	{ "Sharkman Karate", "2,500,000 Beli + 5,000 Frag", { "BuySharkmanKarate" }, { "BuySharkmanKarate", true } },
	{ "Electric Claw", "3,000,000 Beli + 5,000 Frag", { "BuyElectricClaw" } },
	{ "Dragon Talon", "3,000,000 Beli + 5,000 Frag", { "BuyDragonTalon" } },
	{ "Godhuman", "5,000,000 Beli + 5,000 Frag", { "BuyGodhuman" } },
	{ "Sanguine Art", "5,000,000 Beli + 5,000 Frag", { "BuySanguineArt" } },
}) do
	local name, price, buy, check = style[1], style[2], style[3], style[4]
	ShopTab:Button({
		Title = "Buy " .. name .. " (" .. price .. ")",
		Callback = function() task.spawn(Shop.buyStyle, name, buy, check) end,
	})
end

TeleportTab:Section({ Title = "Sea" })
TeleportTab:Button({ Title = "Sea 1", Callback = function() task.spawn(Remote.invoke, 5, "TravelMain") end })
TeleportTab:Button({ Title = "Sea 2", Callback = function() task.spawn(Remote.invoke, 5, "TravelDressrosa") end })
TeleportTab:Button({ Title = "Sea 3", Callback = function() task.spawn(Remote.invoke, 5, "TravelZou") end })
TeleportTab:Section({ Title = "Server" })
TeleportTab:Button({ Title = "Rejoin", Callback = function() task.spawn(Server.rejoin) end })
TeleportTab:Button({ Title = "Hop Server", Callback = function() task.spawn(Server.hopServer) end })

local PlaceCard = StatusTab:Paragraph({ Title = "Place Id", Desc = tostring(game.PlaceId) })
local SessionCard = StatusTab:Paragraph({ Title = "Session Time", Desc = "0 Minute(s), 0 Second(s)" })
task.spawn(function()
	local statusStart = Visual.StatusStart or os.time()
	while not State.Stopped do
		local sec = os.time() - statusStart
		pcall(function()
			PlaceCard:SetDesc(tostring(game.PlaceId))
			SessionCard:SetDesc(("%d Minute(s), %d Second(s)"):format(sec // 60, sec % 60))
		end)
		task.wait(1)
	end
end)

if type(Window.AddSettingsTab) == "function" then pcall(function() Window:AddSettingsTab("Settings") end) end
if type(Window.SelectTab) == "function" then pcall(function() Window:SelectTab(3) end) end
return { StatusTab = StatusTab, Main = Main }
end
