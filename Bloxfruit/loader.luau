if not game:IsLoaded() then
	game.Loaded:Wait()
end

local BASE = "https://raw.githubusercontent.com/CrystalHub001/scripts/main/Bloxfruit/"
local CACHE_BUSTER = false -- เปลี่ยนเป็น true ชั่วคราวตอนแก้ไฟล์บน GitHub แล้วค่อยปิด

local ctx = {
	base = BASE,
	placeId = game.PlaceId,
	gameId = game.GameId,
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

-- 1. Configs (แก้รายชื่อไฟล์ให้ตรงกับโฟลเดอร์ config/)
mountGroup(ctx.config, "config", {
	"quests.luau",
	"seas.luau",
})

-- 2. Core systems (ตรงกับไฟล์ที่เห็นใน core/)
mountGroup(ctx.core, "core", {
	"remote.luau",
	"state.luau",
	"visual.luau",
})

-- 3. Gameplay systems (ใส่ชื่อไฟล์จริงใน systems/ แบบไม่มี init.luau)
mountGroup(ctx.systems, "systems", {
	"autofarm.luau",
	"combat.luau",
	"teleport.luau",
	"stats.luau",
	"fruits.luau",
})

-- 4. UI & Tabs (ใส่ชื่อไฟล์จริงใน ui/ แบบไม่มี init.luau)
mountGroup(ctx.ui, "ui", {
	"main.luau",
	"window.luau",
	"tabs.luau",
}, { skipInit = true })

-- ลองเรียก build/init เฉพาะไฟล์ UI ที่โหลดสำเร็จ
for _, key in ipairs({ "main", "window", "tabs" }) do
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
