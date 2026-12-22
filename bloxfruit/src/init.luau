if not game:IsLoaded() then game.Loaded:Wait() end
do
local plr = game:GetService("Players").LocalPlayer
local function hasTeam()
local t = plr.Team
return t ~= nil and (t.Name == "Pirates" or t.Name == "Marines")
end
local waited = os.clock()
while not hasTeam() and os.clock() - waited < 3 do
task.wait(0.2)
end
if not hasTeam() then
local Event = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_")
pcall(function()
Event:InvokeServer("SetTeam2", "Pirates")
end)
end
end
local env = getgenv()
if type(env.CrystalHubCleanup) == "function" then
pcall(env.CrystalHubCleanup)
env.CrystalHubCleanup = nil
task.wait(0.3)
end
-- ขยายสิทธิ์ควบคุมมอน (SimulationRadius) ตั้งแต่สคริปต์เริ่ม
if env.CrystalSimConn then
env.CrystalSimConn:Disconnect()
env.CrystalSimConn = nil
end
if sethiddenproperty then
local simPlayer = game:GetService("Players").LocalPlayer
local function claimSimRadius()
pcall(sethiddenproperty, simPlayer, "SimulationRadius", math.huge)
end
claimSimRadius()
env.CrystalSimConn = game:GetService("RunService").Heartbeat:Connect(claimSimRadius)
else
warn("[Crystal] ตัวรันนี้ไม่มี sethiddenproperty ขยาย SimulationRadius ไม่ได้")
end
function guiParents()
local list = {}
pcall(function() if gethui then list[#list + 1] = gethui() end end)
pcall(function() list[#list + 1] = game:GetService("CoreGui") end)
pcall(function() list[#list + 1] = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui") end)
return list
end
local GuiBefore = {}
for _, parent in ipairs(guiParents()) do
pcall(function()
for _, g in ipairs(parent:GetChildren()) do GuiBefore[g] = true end
end)
end
