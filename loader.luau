if not game:IsLoaded() then
	game.Loaded:Wait()
end

local StarterGui = game:GetService("StarterGui")
local placeid = game.PlaceId

local ars = placeid == 286090429
local untitled = placeid == 13621938427
local rdsc = placeid == 106931373443671
local ctl2 = placeid == 4503309821
local c8b = placeid == 107430170196919
local pjrm = placeid == 75616037906915
local bf = placeid == 2753915549 or placeid == 4442272183 or placeid == 7449423635

if ars then
	loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/arsenal.luau"))()
elseif untitled then
	loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/untitledboxing.luau"))()
elseif rdsc then
    loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/ragdollfootball.luau"))()
elseif ctl2 then
    loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/ctl2.luau"))()
elseif c8b then
    loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/CRAZY8Ball.luau"))()
elseif pjrm then
    loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/pjrm.luau"))()
elseif bf then
    loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/Bloxfruit/loader.luau"))()
else
	StarterGui:SetCore("SendNotification", {
		Title = "Crystal Hub",
		Text = "❌ Not Supported ❌",
		Duration = 5
	})
end
