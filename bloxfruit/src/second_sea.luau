function getIceDoor()
local map = workspace:FindFirstChild("Map")
local ice = map and map:FindFirstChild("Ice")
if not ice then return nil end
return ice:FindFirstChild("Door") or ice:FindFirstChildWhichIsA("BasePart", true)
end
function isDoorOpen(door)
if not door or not door.Parent then return true end
if door:IsA("BasePart") then
return (not door.CanCollide) or door.Transparency >= 0.85
end
for _, d in ipairs(door:GetDescendants()) do
if d:IsA("BasePart") and d.CanCollide and d.Transparency < 0.85 then
return false
end
end
return true
end
function findKeyTool()
local char = LocalPlayer.Character
local backpack = LocalPlayer:FindFirstChild("Backpack")
for _, container in ipairs({ char, backpack }) do
if container then
for _, item in ipairs(container:GetChildren()) do
if item:IsA("Tool") and (item.Name == "Key" or string.find(string.lower(item.Name), "key", 1, true)) then
return item
end
end
end
end
return nil
end
function equipKey()
local hum = getHumanoid()
local char = LocalPlayer.Character
local keyTool = findKeyTool()
if not hum or not char or not keyTool then return false end
if keyTool.Parent ~= char then
pcall(function() hum:EquipTool(keyTool) end)
end
return true
end
function isSecondSeaQuestCompleted(force)
if Sea ~= 1 then
SecondSeaDone = true
return true
end
if SecondSeaDone and not force then
return true
end
local now = os.clock()
if not force and now - LastProgressCheck < 5 then
return CachedProgress == 2 or CachedProgress == true
end
LastProgressCheck = now
local ok, res = invoke(4, "DressrosaQuestProgress", "Detective")
if ok then
CachedProgress = res
if res == 2 or res == true or (type(res) == "string" and (string.lower(res) == "done" or string.lower(res) == "completed")) then
SecondSeaDone = true
return true
end
end
return false
end
function travelToDetective(runId)
local detPos = DetectiveFallbackPos
local root = getCharacterRoot()
if root and (root.Position - detPos).Magnitude > 10 then
travelTo(runId, CFrame.new(detPos + Vector3.new(0, 3, 0)), function()
return not AutoSecondSeaEnabled or runId ~= AutoSecondSeaRun or isSecondSeaQuestCompleted(false)
end)
end
end
function unlockIceDoorWithKey(runId)
local keyTool = findKeyTool()
local door = getIceDoor()
if not keyTool and isDoorOpen(door) then
return true
end
SecondSeaBusyKey = true
local tStart = os.clock()
local lastReEquip = 0
local unlocked = false
while AutoSecondSeaEnabled and runId == AutoSecondSeaRun and os.clock() - tStart < 45 do
if isSecondSeaQuestCompleted(false) then
unlocked = true
break
end
door = getIceDoor()
keyTool = findKeyTool()
if isDoorOpen(door) and not keyTool then
unlocked = true
break
end
local root = getCharacterRoot()
if root then
if (root.Position - IceDoorCFrame.Position).Magnitude > 5 then
if keyTool then
equipKey()
end
travelTo(runId, IceDoorCFrame, function()
local d = getIceDoor()
return not AutoSecondSeaEnabled or runId ~= AutoSecondSeaRun or (isDoorOpen(d) and not findKeyTool())
end)
else
ensureHoverVelocity(root)
root.AssemblyLinearVelocity = Vector3.zero
root.CFrame = IceDoorCFrame
updateHoverPosition(root)
if keyTool and os.clock() - lastReEquip >= 3 then
lastReEquip = os.clock()
local hum = getHumanoid()
if hum then
pcall(function() hum:UnequipTools() end)
task.wait(0.25)
keyTool = findKeyTool()
if keyTool then
pcall(function() hum:EquipTool(keyTool) end)
end
end
end
end
end
if isDoorOpen(door) and os.clock() - tStart > 1.5 then
unlocked = true
break
end
task.wait(0.2)
end
SecondSeaBusyKey = false
return unlocked or isDoorOpen(getIceDoor())
end
function doSecondSeaQuest(runId)
if Sea ~= 1 or getPlayerLevel() < 700 then return end
if isSecondSeaQuestCompleted(false) then return end
SecondSeaBusyKey = false
local progress = CachedProgress
if progress == nil then
local ok, res = invoke(4, "DressrosaQuestProgress", "Detective")
if ok then
progress = res
CachedProgress = res
end
end
if progress == 2 then
SecondSeaDone = true
return
end
if progress ~= 1 then
travelToDetective(runId)
if not AutoSecondSeaEnabled or runId ~= AutoSecondSeaRun then return end
invoke(4, "DressrosaQuestProgress", "Detective")
task.wait(0.6)
end
if isSecondSeaQuestCompleted(false) then return end
if findKeyTool() or not isDoorOpen(getIceDoor()) then
unlockIceDoorWithKey(runId)
task.wait(0.4)
end
if not AutoSecondSeaEnabled or runId ~= AutoSecondSeaRun or isSecondSeaQuestCompleted(false) then return end
local tStart = os.clock()
local defeatedBoss = false
while AutoSecondSeaEnabled and runId == AutoSecondSeaRun and os.clock() - tStart < 180 do
local boss = findIceAdmiral()
local root = getCharacterRoot()
if not boss then
AttackTarget = nil
local waitCF = CFrame.new(IceAdmiralFallbackPos + Vector3.new(0, FarmHeightOffset, 0))
if root and (root.Position - waitCF.Position).Magnitude > 16 then
travelTo(runId, waitCF, function()
return not AutoSecondSeaEnabled or runId ~= AutoSecondSeaRun or findIceAdmiral() ~= nil
end)
else
ensureHoverVelocity(root)
end
task.wait(1)
if defeatedBoss or (os.clock() - tStart > 25 and not findIceAdmiral()) then
break
end
else
local part = getHitPart(boss)
if part and root then
local hoverCF = CFrame.new(part.Position + Vector3.new(FarmOffsetX, FarmHeightOffset, FarmOffsetZ))
if (root.Position - hoverCF.Position).Magnitude > 6 then
travelTo(runId, hoverCF, function()
return not AutoSecondSeaEnabled or runId ~= AutoSecondSeaRun or not isAlive(boss)
end)
else
ensureHoverVelocity(root)
root.CFrame = hoverCF
updateHoverPosition(root)
end
AttackTarget = boss
equipWeapon(boss)
local targets = collectTargets("Ice Admiral", true)
if targets then
swing(targets)
else
pcall(function()
RegisterAttack:FireServer(0.5, 1)
RegisterHit:FireServer(part, {}, nil, HitToken)
end)
end
local hum = boss:FindFirstChildOfClass("Humanoid")
if not hum or hum.Health <= 0 then
defeatedBoss = true
end
end
task.wait(AttackCfg.Fast and (AttackCfg.DelayMs / 1000) or 0.35)
end
end
AttackTarget = nil
if not AutoSecondSeaEnabled or runId ~= AutoSecondSeaRun then return end
travelToDetective(runId)
if not AutoSecondSeaEnabled or runId ~= AutoSecondSeaRun then return end
invoke(4, "DressrosaQuestProgress", "Detective")
SecondSeaDone = true
task.wait(0.8)
invoke(5, "TravelDressrosa")
end
Logic.AutoHaki = function(v)
AutoHakiEnabled = v
AutoHakiRun += 1
local myRun = AutoHakiRun
if not v then return end
task.spawn(function()
while AutoHakiEnabled and myRun == AutoHakiRun do
local char = LocalPlayer.Character
if char and char:FindFirstChild("HumanoidRootPart") and not char:FindFirstChild("HasBuso") then
invoke(3, "Buso")
end
task.wait(1)
end
end)
end
Logic.FarmToggle = function(v)
FarmEnabled = v
FarmRun += 1
local myRun = FarmRun
if not v then
FarmMobName = nil
AttackTarget = nil
NameM = nil
PosMon = nil
clearPullState()
if not AutoSecondSeaEnabled then
setFlyHighlight(false)
stopTween()
end
return
end
QuestNpcVisited = {}
QuestIslandSince = {}
QuestMismatchCount = {}
setFlyHighlight(true)
task.spawn(function()
tryTravelToExpectedSea(myRun)
if FarmEnabled and myRun == FarmRun then
farmLoop(myRun)
end
end)
end
Logic.AutoSecondSea = function(v)
AutoSecondSeaEnabled = v
AutoSecondSeaRun += 1
local myRun = AutoSecondSeaRun
if not v then
AttackTarget = nil
SecondSeaBusyKey = false
if not FarmEnabled then
setFlyHighlight(false)
stopTween()
end
return
end
if isSecondSeaQuestCompleted(true) then
AutoSecondSeaEnabled = false
pcall(function()
CrystalUI:Notify({
Title = "Auto Second Sea",
Content = "ทำเควสไปโลก 2 เสร็จแล้ว ข้ามการทำงาน",
Duration = 3,
Type = "info",
})
end)
return
end
setFlyHighlight(true)
task.spawn(function()
while AutoSecondSeaEnabled and myRun == AutoSecondSeaRun do
if isSecondSeaQuestCompleted(false) then
AutoSecondSeaEnabled = false
break
end
if Sea == 1 and getPlayerLevel() >= 700 then
pcall(doSecondSeaQuest, myRun)
end
task.wait(3)
end
end)
end
local StatBlock = {}
Logic.AutoStats = function(v)
AutoStatsEnabled = v
AutoStatsRun += 1
local myRun = AutoStatsRun
if not v then return end
task.spawn(function()
while AutoStatsEnabled and myRun == AutoStatsRun do
local points = getStatPoints()
if points > 0 then
local list = {}
for _, name in ipairs(SelectedStats) do
local arg = StatMap[name] or name
local blockedUntil = StatBlock[arg]
if not blockedUntil or os.clock() >= blockedUntil then
local lv = getStatLevel(arg)
if not lv or lv < MaxStat then
list[#list + 1] = {
arg = arg,
level = lv,
room = lv and (MaxStat - lv) or math.huge,
}
end
end
end
if #list > 0 then
local per = math.floor(points / #list)
local remainder = points % #list
for i, s in ipairs(list) do
if not AutoStatsEnabled or myRun ~= AutoStatsRun then break end
local amount = math.min(per + (i <= remainder and 1 or 0), s.room)
if amount > 0 then
invoke(3, "AddPoint", s.arg, amount)
task.wait(0.15)
local after = getStatLevel(s.arg)
if s.level and after and after <= s.level then
StatBlock[s.arg] = os.clock() + 30
end
end
end
if getStatPoints() >= points then
for _, s in ipairs(list) do
if not s.level then
StatBlock[s.arg] = os.clock() + 30
end
end
end
end
end
task.wait(0.5)
end
end)
end
-- ซื้อหมัด: {ชื่อ Tool ในกระเป๋า, ชื่อครูสอนที่เป็นไปได้}
local StyleInfo = {
["Dark Step"] = { "Black Leg", { "Dark Step Teacher" } },
["Electro"] = { "Electro", { "Mad Scientist" } },
["Water Kung Fu"] = { "Fishman Karate", { "Water Kung Fu Teacher", "Water Kung-fu Teacher" } },
["Dragon Breath"] = { "Dragon Claw", { "Sabi" } },
["Superhuman"] = { "Superhuman", { "Martial Arts Master" } },
["Death Step"] = { "Death Step", { "Phoeyu, the Reformed", "Phoeyu the Reformed" } },
["Sharkman Karate"] = { "Sharkman Karate", { "Sharkman Teacher", "Daigrock, the Sharkman" } },
["Electric Claw"] = { "Electric Claw", { "Previous Hero" } },
["Dragon Talon"] = { "Dragon Talon", { "Uzoth" } },
["Godhuman"] = { "Godhuman", { "Ancient Monk" } },
["Sanguine Art"] = { "Sanguine Art", { "Shafi" } },
}
local BuyingStyle = false
Logic.BuyStyle = function(title, buy, check)
