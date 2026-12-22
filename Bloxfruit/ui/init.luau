local UI = {}

local function loadSub(base, fileName, ctx)
	local okHttp, src = pcall(function()
		return game:HttpGet(base .. "ui/" .. fileName)
	end)
	if not okHttp or type(src) ~= "string" or src == "" then
		return nil
	end

	local fn, err = loadstring(src, "@ui/" .. fileName)
	if not fn then
		warn("[Bloxfruit ui] compile error:", fileName, err)
		return nil
	end

	local okRun, mod = pcall(fn)
	if not okRun then
		warn("[Bloxfruit ui] runtime error:", fileName, mod)
		return nil
	end

	if type(mod) == "function" then
		pcall(mod, ctx)
	elseif type(mod) == "table" then
		local run = mod.build or mod.init or mod.Init
		if type(run) == "function" then
			pcall(run, mod, ctx)
		end
	end
	return mod
end

function UI:init(ctx)
	ctx.ui = ctx.ui or {}
	local base = ctx.base or "https://raw.githubusercontent.com/CrystalHub001/scripts/main/Bloxfruit/"

	for _, name in ipairs({
		"main.luau",
		"window.luau",
		"tabs.luau",
	}) do
		local key = name:gsub("%.luau$", "")
		ctx.ui[key] = loadSub(base, name, ctx)
	end
end

function UI:build(ctx)
	self:init(ctx)
end

return UI
