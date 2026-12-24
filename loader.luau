if not game:IsLoaded() then game.Loaded:Wait() end

local pid = game.PlaceId
local gid = game.GameId
local BASE = "https://raw.githubusercontent.com/CrystalHub001/scripts/main/"

local piddata = {
	[286090429] = "arsenal.luau",
	[13621938427] = "untitledboxing.luau",
	[106931373443671] = "ragdollfootball.luau",
	[4503309821] = "ctl2.luau",
	[107430170196919] = "CRAZY8Ball.luau",
	[75616037906915] = "pjrm.luau",
}

local giddata = {
	[994732206] = "bloxfruit.luau",
}

local file = piddata[pid] or giddata[gid]
if not file then return end

local ok, s = pcall(game.HttpGet, game, BASE .. file)
if ok and s and s ~= "" then
	local fn = loadstring(s)
	if fn then pcall(fn) end
end
