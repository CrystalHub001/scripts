if not game:IsLoaded() then
	game.Loaded:Wait()
end

local BASE = "https://raw.githubusercontent.com/CrystalHub001/scripts/main/Bloxfruit/"

local ctx = {
	base = BASE,
	placeId = game.PlaceId,
	gameId = game.GameId,
	modules = {},
	core = {},
	systems = {},
	ui = {},
	tabs = {},
	state = {},
}

local function fetchModule(relPath)
	local url = BASE .. relPath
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

local function mountModule(name, relPath)
	local mod = fetchModule(relPath)
	if mod == nil then
		return nil
	end

	ctx.modules[name] = mod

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

	return mod
end

local function mountFirstAvailable(name, candidates)
	for _, relPath in ipairs(candidates) do
		local mod = mountModule(name, relPath)
		if mod ~= nil then
			return mod
		end
	end
	warn("[Bloxfruit Loader] No module found for:", name)
	return nil
end

-- 1. Configs
mountModule("quests", "config/quests.luau")
mountModule("seas", "config/seas.luau")

-- 2. Core systems (ตรงกับไฟล์ที่เห็นใน core/)
ctx.core = {
	remote = mountModule("remote", "core/remote.luau"),
	state = mountModule("state", "core/state.luau"),
	visual = mountModule("visual", "core/visual.luau"),
}

-- 3. Gameplay systems (แก้ชื่อไฟล์ตามจริงใน Bloxfruit/systems/)
ctx.systems.main = mountFirstAvailable("systems", {
	"systems/init.luau",
	"systems/main.luau",
	"systems/combat.luau",
	"systems/farm.luau",
})

-- 4. UI & Tabs (แก้ชื่อไฟล์ตามจริงใน Bloxfruit/ui/)
local uiMod = mountFirstAvailable("ui", {
	"ui/init.luau",
	"ui/main.luau",
	"ui/window.luau",
	"ui/tabs.luau",
})

if type(uiMod) == "table" and type(uiMod.build) == "function" then
	local okBuild, buildErr = pcall(function()
		uiMod:build(ctx)
	end)
	if not okBuild then
		warn("[Bloxfruit Loader] UI build failed:", buildErr)
	end
end
