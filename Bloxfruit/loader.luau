if not game:IsLoaded() then
	game.Loaded:Wait()
end

local BASE = "https://raw.githubusercontent.com/CrystalHub001/scripts/main/Bloxfruit/"
local UI_URL = "https://raw.githubusercontent.com/CrystalHub001/scripts/main/CrystalUI.luau"
local CACHE_BUSTER = true -- เปิดชั่วคราวตอนเทสให้ชัวร์ว่าไม่ติดแคช GitHub Raw

local ctx = {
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
	local mod = fetchModule(relPath)
	if mod == nil then
		return nil
	end

	ctx.modules[name] = mod

	if not opts.skipInit then
		local okInit, initErr = pcall(function()
			if type(mod) == "function" then
				mod(ctx)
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
		targetTable[key] = mountModule(prefix .. "." .. key, relPath, opts)
	end
end

local function isValidWindow(w)
	return type(w) == "table" and type(w.Tab) == "function"
end

local function syncContextAliases()
	ctx.State = ctx.State or ctx.state
	ctx.state = ctx.State
	ctx.Remote = ctx.Remote or ctx.core.remote or ctx.systems.remote
	ctx.Visual = ctx.Visual or ctx.core.visual or ctx.systems.visual
	ctx.Pull = ctx.Pull or ctx.core.pull or ctx.systems.pull
	ctx.Shop = ctx.Shop or ctx.core.shop or ctx.systems.stats_shop
	ctx.Boss = ctx.Boss or ctx.core.boss or ctx.systems.boss
	ctx.Server = ctx.Server or ctx.core.server or ctx.systems.server

	local candidate = ctx.Window
		or ctx.window
		or (ctx.ui and (ctx.ui.Window or ctx.ui.window))
		or (type(ctx.modules["ui.init"]) == "table" and (ctx.modules["ui.init"].Window or ctx.modules["ui.init"].window))
	if candidate then
		ctx.Window = candidate
		ctx.window = candidate
	end
end

local function ensureCrystalWindow()
	syncContextAliases()
	if isValidWindow(ctx.Window) then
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
			Loading = false, -- ปิด Loading ตอนเทสกันค้าง/คืนค่าช้า
			Sound = false,   -- กันเสียง rbxassetid ที่ติด permission
			ConfirmClose = true,
		})
	end)

	if not okWin or not Window then
		warn("[Bloxfruit Loader] CreateWindow failed:", Window)
		return nil
	end

	if type(Window) == "table" and not isValidWindow(Window) and isValidWindow(Window.Window) then
		Window = Window.Window
	end

	ctx.Window = Window
	ctx.window = Window
	warn("[Bloxfruit Loader] Window type:", type(Window), "has Tab:", type(Window) == "table" and type(Window.Tab))
	return Window
end

-- 1. Configs
mountGroup(ctx.config, "config", {
	"quests.luau",
	"seas.luau",
})
syncContextAliases()

-- 2. Core systems
mountGroup(ctx.core, "core", {
	"remote.luau",
	"state.luau",
	"visual.luau",
})
syncContextAliases()

-- 3. Gameplay systems
mountGroup(ctx.systems, "systems", {
	"init.luau",
	"combat.luau",
})
syncContextAliases()

-- 4. UI & Window
mountModule("ui.init", "ui/init.luau")
ensureCrystalWindow()

if isValidWindow(ctx.Window) and not ctx.env.TabsBuilt then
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
elseif not isValidWindow(ctx.Window) then
	warn("[Bloxfruit Loader] Window invalid/nil after CrystalUI init:", typeof(ctx.Window))
end
