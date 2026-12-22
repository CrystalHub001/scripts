local okUI, CrystalUI = pcall(function()
return loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/CrystalUI.luau"))()
end)
if not okUI or type(CrystalUI) ~= "table" then
warn("[Crystal] โหลด UI ไม่สำเร็จ:", CrystalUI)
return
end
pcall(function() CrystalUI:SetFont("Fredoka") end)
local Window = CrystalUI:CreateWindow({
Title = "Crystal Hub",
Author = "Premium",
Icon = "129839496275500",
Folder = "CrystalHub",
ConfigName = "bloxfruit",
AutoSaveLoad = true,
Theme = "Purple",
Size = UDim2.fromOffset(560, 340),
Columns = 1,
ToggleKey = Enum.KeyCode.RightShift,
InfoKey = Enum.KeyCode.RightControl,
KeepPill = true,
Loading = true,
Sound = true,
ConfirmClose = true,
})
local TweenSpeed = 200
local NearSpeed = 300
local NearDist = 300
local StatusTab = Window:Tab({ Title = "Status", Icon = "chart-bar" })
local FarmSettings = Window:Tab({ Title = "Farm Settings", Icon = "settings" })
FarmSettings:Section({ Title = "Weapon" })
local Main = Window:Tab({ Title = "Main", Icon = "house" })
Main:Section({ Title = "Combat / Farm" })
local QuestTab = Window:Tab({ Title = "Quest", Icon = "scroll" })
QuestTab:Section({ Title = "Sea Progression" })
local StatsTab = Window:Tab({ Title = "Stats", Icon = "chart-bar" })
StatsTab:Section({ Title = "Auto Stats" })
local ShopTab = Window:Tab({ Title = "Shop", Icon = "shopping-cart" })
ShopTab:Section({ Title = "Haki" })
local TeleportTab = Window:Tab({ Title = "Teleport", Icon = "map-pin" })
local SelectedToolTip = "Melee"
local LastEquip = 0
local FarmHeightOffset = 15
local FarmOffsetX = 0
local FarmOffsetZ = 0
local BringMobEnabled = true
local AutoSecondSeaEnabled = false
local AutoSecondSeaRun = 0
local FarmCfg = {
Mode = "Level",
}
local AttackCfg = {
Fast = true,
DelayMs = 120,
Players = false,
}
local SelectedStats = { "Melee" }
local Logic = {}
local Pending = {}
function fire(name, ...)
local fn = Logic[name]
if fn then return fn(...) end
Pending[name] = table.pack(...)
end
function normalizeMultiSelection(v)
local result = {}
if type(v) == "table" then
if #v > 0 then
for _, item in ipairs(v) do
if type(item) == "string" then
table.insert(result, item)
end
end
else
for key, enabled in pairs(v) do
if enabled and type(key) == "string" then
table.insert(result, key)
end
end
end
elseif type(v) == "string" and v ~= "" then
table.insert(result, v)
end
return result
end
FarmSettings:Dropdown({
Title = "Select Weapon",
Values = { "Melee", "Sword", "Blox Fruit", "Gun" },
Value = "Melee",
Flag = "SelectWeapon",
Callback = function(v)
SelectedToolTip = v
LastEquip = 0
end,
})
FarmSettings:Section({ Title = "Movement" })
FarmSettings:Slider({
Title = "Tween Speed",
Min = 50,
Max = 500,
Default = TweenSpeed,
Increment = 10,
Flag = "TweenSpeed",
Callback = function(v)
TweenSpeed = tonumber(v) or 200
if NearSpeed < TweenSpeed then
NearSpeed = TweenSpeed
end
end,
})
FarmSettings:Section({ Title = "Position Offset" })
FarmSettings:Slider({
Title = "Offset X",
Min = -100,
Max = 100,
Default = 0,
Increment = 1,
Flag = "FarmOffsetX",
Callback = function(v) FarmOffsetX = v end,
})
FarmSettings:Slider({
Title = "Offset Y",
Min = -50,
Max = 150,
Default = FarmHeightOffset,
Increment = 1,
Flag = "FarmOffsetY",
Callback = function(v) FarmHeightOffset = v end,
})
FarmSettings:Slider({
Title = "Offset Z",
Min = -100,
Max = 100,
Default = 0,
Increment = 1,
Flag = "FarmOffsetZ",
Callback = function(v) FarmOffsetZ = v end,
})
