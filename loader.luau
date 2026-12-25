if not game:IsLoaded() then game.Loaded:Wait() end

local pid = game.PlaceId
local gid = game.GameId

local bf = gid == 994732206

if bf then
	loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/bloxfruit.luau"))()
else
pcall(function()
		pcall:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "Crystal Hub",
			Text = "Not Supported",
			Duration = 5
		})
	end)
end
