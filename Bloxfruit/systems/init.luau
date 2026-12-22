return function(ctx)
	ctx.systems = ctx.systems or {}
	local base = ctx.base or "https://raw.githubusercontent.com/CrystalHub001/scripts/main/Bloxfruit/"

	local function loadSub(fileName)
		local okHttp, src = pcall(function()
			return game:HttpGet(base .. "systems/" .. fileName)
		end)
		if not okHttp or type(src) ~= "string" or src == "" then
			return nil
		end

		local fn, err = loadstring(src, "@systems/" .. fileName)
		if not fn then
			warn("[Bloxfruit systems] compile error:", fileName, err)
			return nil
		end

		local okRun, mod = pcall(fn)
		if not okRun then
			warn("[Bloxfruit systems] runtime error:", fileName, mod)
			return nil
		end

		if type(mod) == "function" then
			pcall(mod, ctx)
		elseif type(mod) == "table" and type(mod.init) == "function" then
			pcall(mod.init, mod, ctx)
		end
		return mod
	end

	-- ใส่ชื่อไฟล์จริงที่มีใน systems/ เพิ่มได้ตามต้องการ (ไฟล์ไหนไม่มีจะข้ามเงียบ ๆ ไม่ฟ้อง 404)
	for _, name in ipairs({
		"autofarm.luau",
		"combat.luau",
		"teleport.luau",
		"stats.luau",
		"fruits.luau",
	}) do
		local key = name:gsub("%.luau$", "")
		ctx.systems[key] = loadSub(name)
	end
end
