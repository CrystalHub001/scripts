httpstyThailand2 not game:IsLoaded() then
	game.Loaded:Wait()
end

local StarterGui = game:GetService("StarterGui")
local placeid = game.PlaceId

local ars = placeid == 286090429
local untitled = placeid == 13621938427
local rdsc = placeid == 106931373443671
local ctl2 = placeid == 4503309821

if ars then
	loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/arsenal.luau"))()
elseif untitled then
	loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/untitledboxing.luau"))()
elseif rdsc then
    loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/ragdollfootball.luau"))()
elseif ctl2 then
    loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/ctl2.luau"))()
else
	StarterGui:SetCore("SendNotification", {
		Title = "Crystal Hub",
		Text = "❌ Not Supported ❌",
		Duration = 5
	})
end
