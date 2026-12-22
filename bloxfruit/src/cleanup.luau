function safeValues(list)
if type(list) ~= "table" or #list == 0 then return { "-" } end
return list
end
function singleValue(v)
if type(v) == "table" then v = v[1] end
if type(v) == "string" and v ~= "-" then return v end
return nil
end
pcall(function()
TeleportTab:Section({ Title = "NPC" })
TeleportTab:Dropdown({
Title = "Select NPC",
Values = safeValues(listNpcNames()),
Flag = "TeleportNpc",
Callback = function(v) SelectedNpc = singleValue(v) end,
})
TeleportTab:Toggle({
Title = "Go To NPC",
Default = false,
Flag = "GoToNpc",
Callback = function(v) Logic.TeleportGo("npc", v) end,
})
end)
pcall(function()
TeleportTab:Section({ Title = "Island" })
TeleportTab:Dropdown({
Title = "Select Island",
Values = safeValues(listIslandNames()),
Flag = "TeleportIsland",
Callback = function(v) SelectedIsland = singleValue(v) end,
})
TeleportTab:Toggle({
Title = "Go To Island",
Default = false,
Flag = "GoToIsland",
Callback = function(v) Logic.TeleportGo("island", v) end,
})
end)
local okServerUi, errServerUi = pcall(function()
TeleportTab:Section({ Title = "Sea" })
TeleportTab:Button({ Title = "Sea 1", Callback = function() task.spawn(invoke, 5, "TravelMain") end })
TeleportTab:Button({ Title = "Sea 2", Callback = function() task.spawn(invoke, 5, "TravelDressrosa") end })
TeleportTab:Button({ Title = "Sea 3", Callback = function() task.spawn(invoke, 5, "TravelZou") end })
TeleportTab:Section({ Title = "Server" })
TeleportTab:Button({ Title = "Rejoin", Callback = function() task.spawn(rejoinServer) end })
TeleportTab:Button({ Title = "Hop Server", Callback = function() task.spawn(hopServer) end })
end)
if not okServerUi then warn("[Crystal] สร้างปุ่ม Server ไม่สำเร็จ:", errServerUi) end
for name, a in pairs(Pending) do
local fn = Logic[name]
if fn then pcall(fn, table.unpack(a, 1, a.n)) end
end
table.clear(Pending)
local Stopped = false
function StopAll()
if Stopped then return end
Stopped = true
FarmEnabled = false
FarmRun += 1
BossFarmEnabled = false
BossRun += 1
TeleportActive = false
TeleportRun = (TeleportRun or 0) + 1
AutoSecondSeaEnabled = false
AutoSecondSeaRun += 1
AutoStatsEnabled = false
AutoStatsRun += 1
AutoHakiEnabled = false
AutoHakiRun += 1
BringMobEnabled = false
SecondSeaBusyKey = false
AttackTarget = nil
NameM = nil
PosMon = nil
clearPullState()
env.CrystalAttackLoop = (env.CrystalAttackLoop or 0) + 1
env.CrystalBringLoop = (env.CrystalBringLoop or 0) + 1
env.CrystalStatusLoop = (env.CrystalStatusLoop or 0) + 1
if AntiAfkConn then AntiAfkConn:Disconnect() AntiAfkConn = nil end
pcall(setFlyHighlight, false)
pcall(stopTween)
pcall(setNoclip, false)
pcall(setDisableFx, false)
if CharAddedConn then CharAddedConn:Disconnect() end
if env.CrystalSimConn then env.CrystalSimConn:Disconnect() env.CrystalSimConn = nil end
if PartAddedConn then
PartAddedConn:Disconnect()
PartAddedConn = nil
end
end
pcall(function()
local origDestroy = Window.Destroy
if type(origDestroy) == "function" then
Window.Destroy = function(self, ...)
StopAll()
return origDestroy(self, ...)
end
end
end)
env.CrystalHubCleanup = function()
StopAll()
pcall(function() Window:Destroy() end)
end
function watchGui(g)
g.Destroying:Connect(StopAll)
g.AncestryChanged:Connect(function(_, newParent)
if newParent == nil then StopAll() end
end)
end
task.spawn(function()
local best, bestCount, foundAt = nil, 0, nil
for _ = 1, 24 do
task.wait(0.5)
if Stopped then return end
for _, parent in ipairs(guiParents()) do
local ok, kids = pcall(function() return parent:GetChildren() end)
if ok then
for _, g in ipairs(kids) do
if g:IsA("ScreenGui") and not GuiBefore[g] then
pcall(function()
local descendants = g:GetDescendants()
local ours = false
for _, d in ipairs(descendants) do
if d:IsA("TextLabel") and string.find(d.Text, "Crystal Hub", 1, true) then
ours = true
break
end
end
if ours and #descendants > bestCount then
best, bestCount = g, #descendants
foundAt = foundAt or os.clock()
end
end)
end
end
end
end
if foundAt and os.clock() - foundAt >= 2 then break end
end
if best then
watchGui(best)
else
warn("[Crystal] ไม่พบ ScreenGui ของ UI ดักได้เฉพาะ Window:Destroy()")
end
end)
Window:AddSettingsTab("Settings")
Window:SelectTab(3)
CrystalUI:Notify({
Title = "Crystal Hub",
Content = ("Loaded | Sea %d | %d quests"):format(Sea, #QuestList),
Duration = 4,
Type = "success",
})
