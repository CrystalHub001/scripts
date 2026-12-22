if not game:IsLoaded() then
	game.Loaded:Wait()
end

local BASE = "https://raw.githubusercontent.com/CrystalHub001/scripts/main/Bloxfruit/"
local CACHE_BUSTER = false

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

local function syncContextAliases()
	ctx.State = ctx.State or ctx.state
	ctx.state = ctx.State
	ctx.Remote = ctx.Remote or ctx.core.remote or ctx.systems.remote
	ctx.Visual = ctx.Visual or ctx.core.visual or ctx.systems.visual
	ctx.Pull = ctx.Pull or ctx.core.pull or ctx.systems.pull
	ctx.Shop = ctx.Shop or ctx.core.shop or ctx.systems.stats_shop
	ctx.Boss = ctx.Boss or ctx.core.boss or ctx.systems.boss
	ctx.Server = ctx.Server or ctx.core.server or ctx.systems.server
	ctx.Window = ctx.Window or ctx.window or (ctx.ui and (ctx.ui.Window or ctx.ui.window))
end

local function ensureFallbackWindow()
	if ctx.Window and type(ctx.Window.Tab) == "function" then
		return ctx.Window
	end

	-- Fallback เฉพาะกรณีที่ ui/init.luau หรือไฟล์ UI หลักไม่ได้สร้าง Window ลง ctx.Window
	local okLib, lib = pcall(function()
		return loadstring(game:HttpGet("https://raw.githubusercontent.com/GmuletHub/Script/main/CrystalUI.lua"))()
	end)
	if okLib and type(lib) == "table" then
		local okWin, win = pcall(function()
			if type(lib.CreateWindow) == "function" then
				return lib:CreateWindow({ Title = "Bloxfruit Premium" })
			elseif type(lib.Window) == "function" then
				return lib:Window({ Title = "Bloxfruit Premium" })
			end
		end)
		if okWin and win then
			ctx.Window = win
			return win
		end
	end

	return nil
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

-- 4. UI & Window (โหลด ui/init.luau ก่อนเพื่อให้สร้าง ctx.Window เสร็จก่อน tabs.luau)
mountModule("ui.init", "ui/init.luau")
syncContextAliases()
ensureFallbackWindow()

if not ctx.env.TabsBuilt then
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
