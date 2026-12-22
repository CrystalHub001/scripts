function rebuildCharParts(char)
CharParts = setmetatable({}, { __mode = "k" })
if PartAddedConn then
PartAddedConn:Disconnect()
PartAddedConn = nil
end
if not char then return end
for _, d in ipairs(char:GetDescendants()) do
if d:IsA("BasePart") then CharParts[d] = true end
end
PartAddedConn = char.DescendantAdded:Connect(function(d)
if d:IsA("BasePart") then CharParts[d] = true end
end)
end
function setNoclip(state)
state = state and true or false
if state == NoclipOn then return end
NoclipOn = state
if state then
NoclipConn = RunService.Stepped:Connect(function()
for part in pairs(CharParts) do
if part.Parent then
if OrigCollide[part] == nil then OrigCollide[part] = part.CanCollide end
if part.CanCollide then part.CanCollide = false end
end
end
end)
else
if NoclipConn then
NoclipConn:Disconnect()
NoclipConn = nil
end
for part, original in pairs(OrigCollide) do
if part.Parent then part.CanCollide = original end
end
table.clear(OrigCollide)
end
end
local FlyHighlight = nil
function setFlyHighlight(state)
if FlyHighlight then
FlyHighlight:Destroy()
FlyHighlight = nil
end
local char = LocalPlayer.Character
local old = char and char:FindFirstChild("CrystalFlyHighlight")
if old then old:Destroy() end
if not state or not char then return end
local h = Instance.new("Highlight")
h.Name = "CrystalFlyHighlight"
h.FillColor = Color3.fromRGB(150, 60, 255)
h.OutlineColor = Color3.fromRGB(190, 120, 255)
h.FillTransparency = 0.5
h.OutlineTransparency = 0
h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
h.Adornee = char
h.Parent = char
FlyHighlight = h
end
function lockAnim(state)
if not state then return end
local char = LocalPlayer.Character
local hum = getHumanoid()
local animator = hum and hum:FindFirstChildOfClass("Animator")
if not animator then return end
local blocked = {}
local animate = char and char:FindFirstChild("Animate")
if animate then
for _, key in ipairs({ "run", "walk" }) do
local folder = animate:FindFirstChild(key)
if folder then
for _, a in ipairs(folder:GetChildren()) do
if a:IsA("Animation") then blocked[a.AnimationId] = true end
end
end
end
end
for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
local anim = track.Animation
local name = string.lower(track.Name .. " " .. (anim and anim.Name or ""))
if (anim and blocked[anim.AnimationId]) or name:find("run") or name:find("walk") then
track:Stop(0)
end
end
end
function clearHoverVelocity()
if HoverBV then
HoverBV:Destroy()
HoverBV = nil
end
local root = getCharacterRoot()
if root then
local old = root:FindFirstChild("CrystalHoverBV")
if old then old:Destroy() end
local oldBP = root:FindFirstChild("CrystalHoverBP")
if oldBP then oldBP:Destroy() end
local oldAtt = root:FindFirstChild("CrystalHoverAtt")
if oldAtt then oldAtt:Destroy() end
root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
end
local hum = getHumanoid()
if hum then
hum.PlatformStand = false
hum.AutoRotate = true
end
end
function updateHoverPosition(root)
local bp = root:FindFirstChild("CrystalHoverBP")
if not bp then
bp = Instance.new("BodyPosition")
bp.Name = "CrystalHoverBP"
bp.MaxForce = Vector3.zero
bp.P = 10000
bp.D = 1000
bp.Parent = root
end
if IsTweening then
bp.MaxForce = Vector3.zero
elseif bp.MaxForce == Vector3.zero or (bp.Position - root.Position).Magnitude > 5 then
bp.Position = root.Position
bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
end
end
function ensureHoverVelocity(root)
if not root then return end
-- ไฮไลท์สีม่วงตอนบิน/ลอยตัว
if not FlyHighlight or FlyHighlight.Parent ~= LocalPlayer.Character then
setFlyHighlight(true)
end
local hum = getHumanoid()
if hum then
hum.PlatformStand = false
hum.Sit = false
hum.AutoRotate = false
end
if HoverBV and HoverBV.Parent == root then
HoverBV.Velocity = Vector3.zero
updateHoverPosition(root)
return
end
clearHoverVelocity()
local bv = Instance.new("BodyVelocity")
bv.Name = "CrystalHoverBV"
bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
bv.Velocity = Vector3.zero
bv.Parent = root
HoverBV = bv
updateHoverPosition(root)
end
function stopTween()
IsTweening = false
if ActiveTween then
ActiveTween:Cancel()
ActiveTween = nil
end
clearHoverVelocity()
setFlyHighlight(false)
setNoclip(false)
end
function isAnyAutomationActive()
return FarmEnabled or AutoSecondSeaEnabled or BossFarmEnabled or TeleportActive == true
end
-- ความสูงต่ำสุดตอนบิน: เหนือผิวน้ำ 20 studs (เฉพาะบนผิวน้ำ)
function getMinFlyY(pos)
if pos.X > 30000 or pos.Z > 30000 then return nil end
local map = workspace:FindFirstChild("Map")
local water = map and map:FindFirstChild("WaterBase-Plane")
if not water or not water:IsA("BasePart") then return nil end
return water.Position.Y + water.Size.Y / 2 + 20
end
function tweenTo(runId, targetCFrame, abortFn, speedOverride)
if not isAnyAutomationActive() then return false end
local root = getCharacterRoot()
if not root then return false end
if ActiveTween then
pcall(function() ActiveTween:Cancel() end)
ActiveTween = nil
end
IsTweening = true
setNoclip(true)
ensureHoverVelocity(root)
local goal = targetCFrame.Position
local finished = false
local startT = os.clock()
local moveSpeed = speedOverride or TweenSpeed
local timeout = (root.Position - goal).Magnitude / math.max(moveSpeed, 1) * 2 + 5
local startChar = LocalPlayer.Character
local lastPos = root.Position
while isAnyAutomationActive() do
if LocalPlayer.Character ~= startChar then break end
root = getCharacterRoot()
if not root then break end
if (root.Position - lastPos).Magnitude > 1000 then break end -- ถูกวาป: เลิกบินไปเป้าหมายเดิม
lastPos = root.Position
local tweenHum = getHumanoid()
if not tweenHum or tweenHum.Health <= 0 then break end
if abortFn and abortFn() then break end
ensureHoverVelocity(root)
lockAnim(true)
local dist = (goal - root.Position).Magnitude
local spd = speedOverride or (dist <= NearDist and NearSpeed or TweenSpeed)
-- ระยะเหลือไม่ถึง 2 เฟรม: เข้าจุดหมายแล้วหยุดทันที
if dist <= math.max(3, spd / 30) then
root.CFrame = root.CFrame + (goal - root.Position)
if HoverBV then HoverBV.Velocity = Vector3.zero end
root.AssemblyLinearVelocity = Vector3.zero
finished = true
break
end
if os.clock() - startT > timeout then break end
if HoverBV then
local aim = goal
local minY = getMinFlyY(root.Position)
local pos = root.Position
local flat = Vector3.new(goal.X - pos.X, 0, goal.Z - pos.Z).Magnitude
if minY and flat > math.max(5, spd / 30) then
if pos.Y < minY - 1 then
aim = Vector3.new(pos.X, minY, pos.Z) -- ต่ำไป: ขึ้นก่อน
else
aim = Vector3.new(goal.X, math.max(goal.Y, minY), goal.Z)
end
end
HoverBV.Velocity = (aim - pos).Unit * spd
end
RunService.Heartbeat:Wait()
end
if HoverBV then HoverBV.Velocity = Vector3.zero end
local r = getCharacterRoot()
if r then
r.AssemblyLinearVelocity = Vector3.zero
r.AssemblyAngularVelocity = Vector3.zero
end
IsTweening = false
if r and isAnyAutomationActive() then ensureHoverVelocity(r) end
return finished
end
rebuildCharParts(LocalPlayer.Character)
-- ระบบเข้า-ออกโซน (ใต้น้ำ / เรือผีสิง)
local Zone = { cooldown = 0 }
Zone.portals = {
underwater = {
enter = { door = "Entrance" },
leave = { door = "Exit" },
},
ship = {
enter = { at = Vector3.new(-6508.56, 89.03, -132.84), dest = Vector3.new(923.21, 126.98, 32852.83) },
leave = { at = Vector3.new(923.21, 126.98, 32852.83), dest = Vector3.new(-6508.56, 89.03, -132.84) },
},
}

function Zone.of(pos)
if pos.X > 30000 then return "underwater" end
if pos.Z > 30000 and math.abs(pos.X) < 5000 then return "ship" end
return "surface"
end

function Zone.doorParts(name)
local map = workspace:FindFirstChild("Map")
local spawns = map and map:FindFirstChild("TeleportSpawn")
local door = spawns and spawns:FindFirstChild(name)
if not door then return {} end
local parts = door:GetDescendants()
table.insert(parts, door)
for i = #parts, 1, -1 do
if not parts[i]:IsA("BasePart") then table.remove(parts, i) end
end
return parts
end

function Zone.waitArrive(zone, seconds, char)
local t0 = os.clock()
while os.clock() - t0 < seconds do
local r = getCharacterRoot()
if not r or LocalPlayer.Character ~= char then return false end
if Zone.of(r.Position) == zone then
r.AssemblyLinearVelocity = Vector3.zero
task.wait(0.15)
return true
end
task.wait()
end
return false
end

-- ใต้น้ำ: ใช้ประตูในเกมอย่างเดียว ไม่ใช้พิกัดตายตัว
function Zone.useDoor(runId, name, zone, abortFn)
local char = LocalPlayer.Character
local function cancelled()
return not isAnyAutomationActive() or LocalPlayer.Character ~= char or (abortFn and abortFn())
end
if cancelled() then return false end
-- ขาออก: เรียก requestEntrance ก่อนเลย ไม่ต้องรอประตูโหลดและไม่ต้องบิน
local exitDest = Vector3.new(3864.69, 6.74, -1926.21) -- จุดออกจากใต้น้ำบนผิวน้ำ
if name == "Exit" then
task.spawn(invoke, 4, "requestEntrance", exitDest)
if Zone.waitArrive(zone, 1.5, char) then return true end
if cancelled() then return false end
end
local map = workspace:FindFirstChild("Map")
local spawns = map and map:FindFirstChild("TeleportSpawn")
local door = spawns and spawns:FindFirstChild(name)
if not door then
warn("[Crystal] ยังไม่พบประตู " .. name)
return false
end
local parts = Zone.doorParts(name)
local target = parts[1]
for _, p in ipairs(parts) do
if p:FindFirstChild("TouchInterest") then target = p break end
end
local doorPos
if target then
doorPos = target.Position
elseif door:IsA("Model") then
doorPos = door:GetPivot().Position
end
if not doorPos or doorPos.Magnitude < 1 then
warn("[Crystal] ประตู " .. name .. " ยังไม่โหลด")
return false
end
local function arrived()
local r = getCharacterRoot()
return r ~= nil and LocalPlayer.Character == char and Zone.of(r.Position) == zone
end
local dest = name == "Entrance" and Vector3.new(61163.85, 5.02, 1819.79) or exitDest
-- บินไปเหนือประตู Y +5 (ถ้าชนประตูแล้ววาปกลางทาง ถือว่าสำเร็จ)
local reached = tweenTo(runId, CFrame.new(doorPos + Vector3.new(0, 5, 0)), abortFn)
if arrived() then return Zone.waitArrive(zone, 1, char) end
if not reached or cancelled() then return false end
task.spawn(invoke, 4, "requestEntrance", dest)
return Zone.waitArrive(zone, 4, char)
end

function Zone.use(runId, portal, zone, abortFn)
if portal.door then return Zone.useDoor(runId, portal.door, zone, abortFn) end
local char = LocalPlayer.Character
local function cancelled()
return not isAnyAutomationActive() or LocalPlayer.Character ~= char or (abortFn and abortFn())
end
if cancelled() then return false end
task.spawn(invoke, 2, "requestEntrance", portal.dest)
if Zone.waitArrive(zone, 0.8, char) then return true end
if cancelled() then return false end
pcall(function() LocalPlayer:RequestStreamAroundAsync(portal.at, 2) end)
if not tweenTo(runId, CFrame.new(portal.at), abortFn) or cancelled() then return false end
task.spawn(invoke, 4, "requestEntrance", portal.dest)
return Zone.waitArrive(zone, 4, char)
end

-- ล็อกตัวไว้ตรงจุดที่เข้ามาใต้น้ำ
function Zone.hold()
local r = getCharacterRoot()
if not r then return end
r.CFrame = CFrame.new(61163.85, 5.02, 1819.79)
Zone.lock, Zone.lockChar = r.CFrame, LocalPlayer.Character
end

RunService.Heartbeat:Connect(function()
local r = getCharacterRoot()
local char = LocalPlayer.Character
local now = r and Zone.of(r.Position)
-- วาปเข้าใต้น้ำด้วยวิธีไหนก็ล็อกทันที
if not Zone.lock and now == "underwater" and Zone.last == "surface" and Zone.lastChar == char and isAnyAutomationActive() then
Zone.hold()
end
Zone.last, Zone.lastChar = now, char
if not Zone.lock then return end
if not r or not isAnyAutomationActive() or LocalPlayer.Character ~= Zone.lockChar or Zone.of(r.Position) ~= "underwater" then
Zone.lock = nil
return
end
r.CFrame = Zone.lock
r.AssemblyLinearVelocity = Vector3.zero
if HoverBV then HoverBV.Velocity = Vector3.zero end
end)

-- ทางออกสุดท้ายเมื่อออกจากใต้น้ำไม่ได้
function Zone.reset()
local old = LocalPlayer.Character
local hum = getHumanoid()
if not hum or hum.Health <= 0 then return false end
warn("[Crystal] ออกจากใต้น้ำไม่ได้ -> รีเซ็ตตัวละคร")
hum.Health = 0
local t0 = os.clock()
while isAnyAutomationActive() and os.clock() - t0 < 15 do
local r = getCharacterRoot()
if LocalPlayer.Character ~= old and r and Zone.of(r.Position) ~= "underwater" then return true end
task.wait(0.3)
end
return false
end

function travelTo(runId, goalCF, abortFn, speedOverride)
local root = getCharacterRoot()
if not root then return false end
local from, to = Zone.of(root.Position), Zone.of(goalCF.Position)
if Zone.lock then
if to == "underwater" then
task.wait(0.2)
return false
end
Zone.lock = nil -- ปลดล็อกเพื่อออกจากใต้น้ำ
end
if from ~= to then
if os.clock() < Zone.cooldown then
task.wait(0.2)
return false
end
if from ~= "surface" then
local ok = Zone.use(runId, Zone.portals[from].leave, "surface", abortFn)
if not ok and from == "underwater" and isAnyAutomationActive() and not (abortFn and abortFn()) then
ok = Zone.reset()
end
if not ok then
Zone.cooldown = os.clock() + 2
return false
end
end
if to ~= "surface" then
if not Zone.use(runId, Zone.portals[to].enter, to, abortFn) then
Zone.cooldown = os.clock() + 2
return false
end
if to == "underwater" then
Zone.hold()
-- Teleport ไปเกาะใต้น้ำ: จบงานตรงจุดที่เข้ามา
if TeleportActive and TeleportMode == "island" and not (FarmEnabled or BossFarmEnabled or AutoSecondSeaEnabled) then
TeleportActive = false
stopTween()
return true
end
return false
end
end
end
-- Teleport ไปเกาะใต้น้ำตอนอยู่ใต้น้ำแล้ว: จบเลย ไม่บินตรงไปที่เกาะ
if to == "underwater" and TeleportActive and TeleportMode == "island" and not (FarmEnabled or BossFarmEnabled or AutoSecondSeaEnabled) then
TeleportActive = false
stopTween()
return true
end
return tweenTo(runId, goalCF, abortFn, speedOverride)
end
