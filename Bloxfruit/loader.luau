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

-- Sync common aliases so submodules find both ctx.State and ctx.state, etc.
local function syncContextAliases()
	ctx.State = ctx.State or ctx.state
	ctx.state = ctx.State
	ctx.Remote = ctx.Remote or ctx.core.remote
	ctx.Visual = ctx.Visual or ctx.core.visual
	ctx.Pull = ctx.Pull or ctx.core.pull
	ctx.Shop = ctx.Shop or ctx.core.shop
	ctx.Boss = ctx.Boss or ctx.core.boss
	ctx.Server = ctx.Server or ctx.core.server
	ctx.Window = ctx.Window or ctx.window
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
	"combat.luau",
})
syncContextAliases()

-- 4. UI & Tabs
mountGroup(ctx.ui, "ui", {
	"tabs.luau",
}, { skipInit = true })
syncContextAliases()

for _, key in ipairs({ "tabs" }) do
	local uiMod = ctx.ui[key]
	if type(uiMod) == "function" then
		local okRun, err = pcall(uiMod, ctx)
		if not okRun then
			warn("[Bloxfruit Loader] UI fn failed:", key, err)
		end
	elseif type(uiMod) == "table" then
		local builder = uiMod.build or uiMod.init or uiMod.Init
		if type(builder) == "function" then
			local okRun, err = pcall(builder, uiMod, ctx)
			if not okRun then
				warn("[Bloxfruit Loader] UI build failed:", key, err)
			end
		end
	end
end
