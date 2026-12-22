FxSaved = setmetatable({}, { __mode = "k" })
FxConn = nil
FxRun = 0
FxProps = { Trail = "Enabled", Beam = "Enabled", Fire = "Enabled", Smoke = "Enabled",
Sparkles = "Enabled", Explosion = "Visible" }
function fxOff(inst)
if FxSaved[inst] then return end
if inst:IsA("ParticleEmitter") then
FxSaved[inst] = { Enabled = inst.Enabled, Lifetime = inst.Lifetime }
inst.Enabled = false
inst.Lifetime = NumberRange.new(0)
else
local prop = FxProps[inst.ClassName]
if prop and inst[prop] then
FxSaved[inst] = { [prop] = inst[prop] }
inst[prop] = false
end
end
end
function setDisableFx(on)
FxRun += 1
local myRun = FxRun
if FxConn then FxConn:Disconnect() FxConn = nil end
if on then
FxConn = workspace.DescendantAdded:Connect(function(d) pcall(fxOff, d) end)
task.spawn(function()
local n = 0
for _, d in ipairs(workspace:GetDescendants()) do
if FxRun ~= myRun then return end
pcall(fxOff, d)
n += 1
if n % 500 == 0 then task.wait() end
end
end)
else
for inst, saved in pairs(FxSaved) do
pcall(function()
for prop, value in pairs(saved) do inst[prop] = value end
end)
end
table.clear(FxSaved)
end
end
FarmSettings:Section({ Title = "Bring Mob" })
FarmSettings:Toggle({
Title = "Bring Mob",
Default = true,
Flag = "BringMob",
Callback = function(v) BringMobEnabled = v end,
})
FarmSettings:Section({ Title = "Attack" })
FarmSettings:Toggle({
Title = "Fast Attack",
Default = AttackCfg.Fast,
Flag = "FastAttack",
Callback = function(v) AttackCfg.Fast = v end,
})
FarmSettings:Toggle({
Title = "Attack Players",
Default = AttackCfg.Players,
Flag = "AttackPlayers",
Callback = function(v) AttackCfg.Players = v end,
})
FarmSettings:Toggle({
Title = "Auto Use Aura Haki",
Default = false,
Flag = "AutoAuraHaki",
Callback = function(v) fire("AutoHaki", v) end,
})
FarmSettings:Section({ Title = "Visual" })
FarmSettings:Toggle({
Title = "Disable Fx",
Desc = "ปิดเอฟเฟกต์ภาพ (อนุภาค เทรล บีม ไฟ ควัน ระเบิด) ให้เกมเบาลง",
Default = false,
Flag = "DisableFx",
Callback = function(v) setDisableFx(v) end,
})
Main:Dropdown({
Title = "Farm Mode",
Values = { "Level", "Bone", "Cake Mobs" },
Value = "Level",
Flag = "FarmMode",
Callback = function(v)
if type(v) == "table" then v = v[1] end
if type(v) == "string" then FarmCfg.Mode = v end
end,
})
Main:Toggle({
Title = "auto farm",
Desc = "เช็ก QuestWindow, รับเควส, Tween และตีเร็วสุด",
Default = false,
Flag = "AutoQuestTweenFarm",
Callback = function(v) fire("FarmToggle", v) end,
})
QuestTab:Toggle({
Title = "Auto Second Sea",
Desc = "ทำเควสไปโลก 2 อัตโนมัติ (Lv. 700+)",
Default = false,
Flag = "AutoSecondSea",
Callback = function(v) fire("AutoSecondSea", v) end,
})
StatsTab:Dropdown({
Title = "Select Stat",
Values = { "Melee", "Defense", "Sword", "Gun", "Blox Fruit" },
Value = { "Melee" },
Multi = true,
Flag = "SelectStat",
Callback = function(v) SelectedStats = normalizeMultiSelection(v) end,
})
StatsTab:Toggle({
Title = "Auto Stats",
Default = false,
Flag = "AutoStats",
Callback = function(v) fire("AutoStats", v) end,
})
ShopTab:Button({
Title = "Buy Geppo",
Callback = function() fire("BuyHaki", "Geppo", "Geppo") end,
})
ShopTab:Button({
Title = "Buy Soru",
Callback = function() fire("BuyHaki", "Soru", "Soru") end,
})
ShopTab:Button({
Title = "Buy Aura Haki",
Callback = function() fire("BuyHaki", "Aura Haki", "Buso") end,
})
ShopTab:Section({ Title = "Fighting Style" })
for _, style in ipairs({
{ "Dark Step", "150,000 Beli", { "BuyBlackLeg" } },
{ "Electro", "500,000 Beli", { "BuyElectro" } },
{ "Water Kung Fu", "750,000 Beli", { "BuyFishmanKarate" } },
{ "Dragon Breath", "1,500 Frag", { "BlackbeardReward", "DragonClaw", "2" }, { "BlackbeardReward", "DragonClaw", "1" } },
{ "Superhuman", "3,000,000 Beli", { "BuySuperhuman" } },
{ "Death Step", "2,500,000 Beli + 5,000 Frag", { "BuyDeathStep" } },
{ "Sharkman Karate", "2,500,000 Beli + 5,000 Frag", { "BuySharkmanKarate" }, { "BuySharkmanKarate", true } },
{ "Electric Claw", "3,000,000 Beli + 5,000 Frag", { "BuyElectricClaw" } },
{ "Dragon Talon", "3,000,000 Beli + 5,000 Frag", { "BuyDragonTalon" } },
{ "Godhuman", "5,000,000 Beli + 5,000 Frag", { "BuyGodhuman" } },
{ "Sanguine Art", "5,000,000 Beli + 5,000 Frag", { "BuySanguineArt" } },
}) do
local name, price, buy, check = style[1], style[2], style[3], style[4]
ShopTab:Button({
Title = "Buy " .. name .. " (" .. price .. ")",
Callback = function()
task.spawn(function() Logic.BuyStyle(name, buy, check) end)
end,
})
end
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
