local BASE = "https://raw.githubusercontent.com/CrystalHub001/scripts/main/bloxfruit/loader.luau"
local FILES = {
	"init.luau",
	"ui.luau",
	"effects.luau",
	"remotes.luau",
	"quest.luau",
	"movement.luau",
	"bringmob.luau",
	"attack.luau",
	"farm.luau",
	"second_sea.luau",
	"shop_status.luau",
	"boss_teleport.luau",
	"server.luau",
	"cleanup.luau",
}

local parts = {}
for i, name in ipairs(FILES) do
	local ok, body = pcall(game.HttpGet, game, BASE .. name)
	if not ok then error("โหลดไม่สำเร็จ: " .. name .. " | " .. tostring(body)) end
	parts[i] = body
end

local fn, err = loadstring(table.concat(parts))
if not fn then error(err) end
fn()
