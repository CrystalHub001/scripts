if not game:IsLoaded() then
	game.Loaded:Wait()
end

local BASE = "https://raw.githubusercontent.com/CrystalHub001/scripts/main/Bloxfruit/"
local UI_URL = "https://raw.githubusercontent.com/CrystalHub001/scripts/main/CrystalUI.luau"
local CACHE_BUSTER = true

local g = (type(getgenv) == "function" and getgenv()) or _G
if g.CrystalBloxfruitLoading then
	return
end
g.CrystalBloxfruitLoading = true

local ctx = g.CrystalCtx or {
	base = BASE,
	placeId = game.PlaceId,
	gameId = game.GameId,
	env = {},
	modules = {},
	config = {},
	core = {},
	systems = {},
	ui = {},
	tabs = {},
	state = {},
}
ctx.env = ctx.env or {}
ctx.modules = ctx.modules or {}
ctx.config = ctx.config or {}
ctx.core = ctx.core or {}
ctx.systems = ctx.systems or {}
ctx.ui = ctx.ui or {}
ctx.tabs = ctx.tabs or {}
ctx.state = ctx.state or {}
g.CrystalCtx = ctx

local function buildUrl(relPath)
	local url = BASE .. relPath
	if CACHE_BUSTER then
		url ..= "?t=" .. tostring(os.clock())
	end
	return url
end

local function fetchModule(relPath)
	local url = buildUrl(relPath)
	local okFetch, source = pcall(function()
		return game:HttpGet(url)
	end)
	if not okFetch or type(source) ~= "string" or source == "" then
		warn("[Bloxfruit Loader] HttpGet failed:", relPath, source)
		return nil
	end
	local fn, compileErr = loadstring(source, "@" .. relPath)
	if not fn then
		warn("[Bloxfruit Loader] loadstring failed:", relPath, compileErr)
		return nil
	end
	local okRun, result = pcall(fn)
	if not okRun then
		warn("[Bloxfruit Loader] runtime error in:", relPath, result)
		return nil
	end
	return result
end

local function mountModule(name, relPath, opts)
	opts = opts or {}
	if ctx.modules[name] ~= nil and not opts.force then
		return ctx.modules[name]
	end
	local mod = fetchModule(relPath)
	if mod == nil then
		return nil
	end
	ctx.modules[name] = mod
	if not opts.skipInit then
		local okInit, initErr = pcall(function()
			if type(mod) == "function" then
				local ret = mod(ctx)
				if type(ret) == "table" then
					ctx.modules[name] = ret
					mod = ret
				end
			elseif type(mod) == "table" then
				if type(mod.init) == "function" then
					mod:init(ctx)
				elseif type(mod.Init) == "function" then
					mod:Init(ctx)
				end
			end
		end)
		if not okInit then
			warn("[Bloxfruit Loader] init failed:", name, initErr)
		end
	end
	return mod
end

local function mountGroup(targetTable, prefix, files, opts)
	for _, fileName in ipairs(files) do
		local key = fileName:gsub("%.luau$", "")
		local relPath = prefix .. "/" .. fileName
		local mod = mountModule(prefix .. "." .. key, relPath, opts)
		if mod ~= nil then
			targetTable[key] = mod
		end
	end
end

local function pickTable(first, second, third)
	if type(first) == "table" then return first end
	if type(second) == "table" then return second end
	if type(third) == "table" then return third end
	return nil
end

local function ensureStateBridge()
	local State = pickTable(ctx.State, ctx.state) or {}
	State.Cfg = State.Cfg or {
		SelectedToolTip = "Melee",
		TweenSpeed = 200,
		NearSpeed = 200,
		FarmHeightOffset = 10,
		FarmOffsetX = 0,
		FarmOffsetZ = 0,
		AttackRange = 60,
		FastAttack = false,
		AttackPlayers = false,
		FarmMode = "Level",
		DelayMs = 100,
		MultiAttack = { Burst = 1 },
	}
	State.Flags = State.Flags or {}
	State.Target = State.Target or {}
	State.Quest = State.Quest or {}

	if type(State.fire) ~= "function" then
		State.fire = function(eventName, value)
			local F = State.Flags
			if eventName == "FarmToggle" then
				F.Farm = not not value
			elseif eventName == "BossFarm" then
				F.Boss = not not value
			elseif eventName == "AutoSecondSea" then
				F.SecondSea = not not value
			elseif eventName == "AutoStats" then
				F.AutoStats = not not value
			elseif eventName == "AutoHaki" then
				F.AutoHaki = not not value
			end
			if ctx.env and type(ctx.env.OnStateFire) == "function" then
				pcall(ctx.env.OnStateFire, eventName, value)
			end
		end
	end

	ctx.State = State
	ctx.state = State
end

local function syncContextAliases()
	ensureStateBridge()
	ctx.Config = ctx.Config or ctx.config
	ctx.Seas = pickTable(ctx.Seas, ctx.config.seas) or {}
	ctx.Quests = pickTable(ctx.Quests, ctx.config.quests) or {}
	ctx.Remote = pickTable(ctx.Remote, ctx.core.remote, ctx.systems.remote)
	ctx.Visual = pickTable(ctx.Visual, ctx.core.visual, ctx.systems.visual)
	ctx.Pull = pickTable(ctx.Pull, ctx.core.pull, ctx.systems.pull)
	ctx.Shop = pickTable(ctx.Shop, ctx.core.shop, ctx.systems.stats_shop)
	ctx.Boss = pickTable(ctx.Boss, ctx.core.boss, ctx.systems.boss) or { BossSeaId = 1, BossNames = {}, setSelection = function() end }
	ctx.Server = pickTable(ctx.Server, ctx.core.server, ctx.systems.server)
	ctx.Combat = pickTable(ctx.Combat, ctx.systems.combat)
	ctx.Movement = pickTable(ctx.Movement, ctx.systems.movement)
	ctx.QuestSys = pickTable(ctx.QuestSys, ctx.systems.quest)

	local candidate = ctx.Window
		or ctx.window
		or (ctx.ui and (ctx.ui.Window or ctx.ui.window))
		or (type(ctx.modules["ui.init"]) == "table" and (ctx.modules["ui.init"].Window or ctx.modules["ui.init"].window))
	if type(candidate) == "table" and type(candidate.Tab) == "function" then
		ctx.Window = candidate
		ctx.window = candidate
	end
end

local function ensureCrystalWindow()
	syncContextAliases()
	if type(ctx.Window) == "table" and type(ctx.Window.Tab) == "function" then
		return ctx.Window
	end
	local url = UI_URL .. (CACHE_BUSTER and ("?t=" .. tostring(os.clock())) or "")
	local okFetch, source = pcall(function()
		return game:HttpGet(url)
	end)
	if not okFetch or type(source) ~= "string" or source == "" then
		warn("[Bloxfruit Loader] CrystalUI HttpGet failed:", source)
		return nil
	end
	local fn, compileErr = loadstring(source, "@CrystalUI.luau")
	if not fn then
		warn("[Bloxfruit Loader] CrystalUI loadstring failed:", compileErr)
		return nil
	end
	local okLib, CrystalUI = pcall(fn)
	if not okLib or type(CrystalUI) ~= "table" then
		warn("[Bloxfruit Loader] CrystalUI runtime error:", CrystalUI)
		return nil
	end
	ctx.CrystalUI = CrystalUI
	pcall(function()
		if type(CrystalUI.SetFont) == "function" then
			CrystalUI:SetFont("Fredoka")
		end
	end)
	local okWin, Window = pcall(function()
		return CrystalUI:CreateWindow({
			Title = "Crystal Hub",
			Author = "Premium",
			Icon = "129839496275500",
			Folder = "CrystalHub",
			ConfigName = "MyConfig",
			AutoSaveLoad = false,
			Theme = "Purple",
			Size = UDim2.fromOffset(560, 340),
			Columns = 1,
			ToggleKey = Enum.KeyCode.RightShift,
			InfoKey = Enum.KeyCode.RightControl,
			KeepPill = true,
			Loading = false,
			Sound = false,
			ConfirmClose = true,
		})
	end)
	if not okWin or not Window then
		warn("[Bloxfruit Loader] CreateWindow failed:", Window)
		return nil
	end
	if type(Window) == "table" and type(Window.Tab) ~= "function" and type(Window.Window) == "table" then
		Window = Window.Window
	end
	ctx.Window = Window
	ctx.window = Window
	return Window
end

mountGroup(ctx.config, "config", { "quests.luau", "seas.luau" })
syncContextAliases()

mountGroup(ctx.core, "core", { "remote.luau", "state.luau", "visual.luau" })
syncContextAliases()

mountGroup(ctx.systems, "systems", {
	"init.luau",
	"movement.luau",
	"pull.luau",
	"quest.luau",
	"boss.luau",
	"stats_shop.luau",
	"server.luau",
	"combat.luau",
})
syncContextAliases()

mountModule("ui.init", "ui/init.luau")
ensureCrystalWindow()

if type(ctx.Window) == "table" and type(ctx.Window.Tab) == "function" and not ctx.env.TabsBuilt then
	local tabsMod = mountModule("ui.tabs", "ui/tabs.luau", { skipInit = true })
	ctx.ui.tabs = tabsMod
	if type(tabsMod) == "function" then
		local okRun, err = pcall(tabsMod, ctx)
		if okRun then
			ctx.env.TabsBuilt = true
		else
			warn("[Bloxfruit Loader] UI fn failed: tabs", err)
		end
	elseif type(tabsMod) == "table" then
		local builder = tabsMod.build or tabsMod.init or tabsMod.Init
		if type(builder) == "function" then
			local okRun, err = pcall(builder, tabsMod, ctx)
			if okRun then
				ctx.env.TabsBuilt = true
			else
				warn("[Bloxfruit Loader] UI build failed: tabs", err)
			end
		end
	end
end

g.CrystalBloxfruitLoading = false
