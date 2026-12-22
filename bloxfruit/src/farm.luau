function tryTravelToExpectedSea(myRun)
if SeaIsFallback then return false end
local expectedSea = getExpectedSeaForLevel()
if expectedSea == Sea then return false end
local now = os.clock()
if now - LastSeaTravelAttempt < SeaTravelCooldown then
return true
end
LastSeaTravelAttempt = now
local remoteArg = SeaTravelRemote[expectedSea]
if not remoteArg then return false end
if expectedSea >= 3 then
AutoSecondSeaEnabled = false
end
local lv = getPlayerLevel()
warn(("[Crystal] Lv %d ไม่ตรงกับ Sea %d -> วาปไป Sea %d"):format(lv, Sea, expectedSea))
AttackTarget = nil
NameM = nil
PosMon = nil
clearPullState()
stopTween()
task.spawn(function()
invoke(5, remoteArg)
end)
local t0 = os.clock()
while FarmEnabled and myRun == FarmRun and os.clock() - t0 < 8 do
if SeaByPlace[game.PlaceId] == expectedSea then
break
end
task.wait(0.5)
end
return true
end
-- NPC ยังไม่โหลด: ลองรับเควสจากจุดที่ยืนอยู่ ถ้าไม่ติดค่อยบินไป
local RemoteQuestFailAt = {}
function tryRemoteStartQuest(myRun, quest, questKey)
local info = getQuestEntry(quest.QuestName)
if findNpcPos(info) then return false end -- NPC โหลดแล้ว ใช้วิธีปกติ
local failedAt = RemoteQuestFailAt[questKey]
if failedAt and os.clock() - failedAt < 30 then return false end
if os.clock() - LastQuestAttempt <= QuestRetryDelay then return false end
LastQuestAttempt = os.clock()
invoke(3, "StartQuest", quest.QuestName, quest.QuestId)
local t0 = os.clock()
while FarmEnabled and myRun == FarmRun and os.clock() - t0 < 1.5 do
invalidateQuestCache()
if hasActiveQuest(true) then
ActiveQuestKey = questKey
warn("[Crystal] รับเควสจากระยะไกลสำเร็จ:", quest.QuestName)
return true
end
task.wait(0.1)
end
RemoteQuestFailAt[questKey] = os.clock()
warn("[Crystal] รับเควสจากระยะไกลไม่ติด จะบินไปรับแทน:", quest.QuestName)
return false
end
function farmLoopInner(myRun)
while FarmEnabled and myRun == FarmRun do
if tryTravelToExpectedSea(myRun) then
task.wait(1)
continue
end
local quest = getQuestForLevel()
FarmMobName = quest and quest.MobName or nil
NameM = FarmMobName
if LastPullMobName ~= NameM then
LastPullMobName = NameM
clearPullState()
end
local root = getCharacterRoot()
local hum = getHumanoid()
if root and hum and hum.Health > 0 and quest then
setNoclip(true)
ensureHoverVelocity(root)
local questKey = quest.QuestName .. ":" .. tostring(quest.QuestId)
local active = hasActiveQuest()
if ActiveQuestKey and ActiveQuestKey ~= questKey and active then
invoke(3, "AbandonQuest")
ActiveQuestKey = nil
invalidateQuestCache()
task.wait(0.4)
active = hasActiveQuest(true)
end
if active and quest.QuestName ~= "MarineQuest3" and (QuestMismatchCount[questKey] or 0) < 2 and os.clock() - LastMismatchCheck > 1
and (ActiveQuestKey ~= questKey or os.clock() - LastQuestAttempt > 5) then
LastMismatchCheck = os.clock()
if not questTextMatches(quest) then
QuestMismatchCount[questKey] = (QuestMismatchCount[questKey] or 0) + 1
invoke(3, "AbandonQuest")
ActiveQuestKey = nil
invalidateQuestCache()
task.wait(0.4)
active = hasActiveQuest(true)
end
end
if not active then
AttackTarget = nil
PosMon = nil
clearPullState()
ActiveQuestKey = nil
local remoteOk = tryRemoteStartQuest(myRun, quest, questKey)
local goal = nil
if not remoteOk then goal = getQuestNpcDirectGoal(quest) end
if goal then
while FarmEnabled and myRun == FarmRun and not hasActiveQuest() do
local rNow = getCharacterRoot()
if not rNow then break end
local distToGoal = (rNow.Position - goal).Magnitude
if distToGoal > 3 then
travelTo(myRun, CFrame.new(goal), function()
return not FarmEnabled or myRun ~= FarmRun or hasActiveQuest()
end)
else
ensureHoverVelocity(rNow)
rNow.AssemblyLinearVelocity = Vector3.zero
break
end
task.wait(0.1)
end
local r2 = getCharacterRoot()
local atGoal = r2 and (r2.Position - goal).Magnitude <= 30
if atGoal and not QuestIslandSince[questKey] then
QuestIslandSince[questKey] = os.clock()
end
local islandTimeout = QuestIslandSince[questKey] and os.clock() - QuestIslandSince[questKey] > 2
if FarmEnabled and myRun == FarmRun and (atGoal or islandTimeout) and (os.clock() - LastQuestAttempt) > QuestRetryDelay then
LastQuestAttempt = os.clock()
QuestNpcVisited[questKey] = true
invoke(3, "StartQuest", quest.QuestName, quest.QuestId)
warn("[Debug] StartQuest", quest.QuestName, quest.QuestId, "lv", getPlayerLevel())
QuestIslandSince[questKey] = nil
ActiveQuestKey = questKey
invalidateQuestCache()
QuestStartFails += 1
if QuestStartFails >= 3 and not QuestDetectBroken then
QuestDetectBroken = true
warn("[Crystal] ตรวจสถานะเควสจาก UI ไม่ได้ ใช้สถานะภายในแทน")
end
task.wait(0.15)
end
elseif not remoteOk then
-- อยู่ไกลจน NPC ยังไม่โหลด: บินไปเกาะเควสก่อน แล้วรอบหน้าค่อยรับเควส
local approach = getWaitPos(quest)
local rNow = getCharacterRoot()
if approach and rNow and (rNow.Position - approach).Magnitude > 8 then
local lastCheck = 0
travelTo(myRun, CFrame.new(approach), function()
if not FarmEnabled or myRun ~= FarmRun then return true end
local t = os.clock()
if t - lastCheck < 0.2 then return false end
lastCheck = t
return getQuestNpcDirectGoal(quest) ~= nil
end)
else
if rNow then ensureHoverVelocity(rNow) end
warn("[Crystal] หา NPC เควสไม่เจอ:", quest.QuestName, "approach =", tostring(approach))
task.wait(1)
end
end
active = hasActiveQuest(true)
else
ActiveQuestKey = ActiveQuestKey or questKey
end
if FarmEnabled and myRun == FarmRun and not active then
AttackTarget = nil
PosMon = nil
end
if FarmEnabled and myRun == FarmRun and active then
local mob = pickTarget(quest.MobName)
local mobRoot = mob and getHitPart(mob)
if mob and mobRoot then
root = getCharacterRoot()
if root then
-- ปลดล็อกถ้าตัวเราหลุดไปไกล หรือเป้าไม่ถูกดึงมาใต้เท้าเกิน 1.5 วิ
if LockCF then
if (mobRoot.Position - DropCF.Position).Magnitude > 15 then
LockMissSince = LockMissSince or os.clock()
else
LockMissSince = nil
end
if (root.Position - LockCF.Position).Magnitude > 60
or (LockMissSince and os.clock() - LockMissSince > 1.5) then
clearPullState()
end
end
local hoverPos = LockCF and LockCF.Position
or mobRoot.Position + Vector3.new(FarmOffsetX, FarmHeightOffset, FarmOffsetZ)
local _, yaw, _ = root.CFrame:ToEulerAnglesYXZ()
local hoverCF = CFrame.new(hoverPos) * CFrame.Angles(0, yaw, 0)
local dist = (root.Position - hoverPos).Magnitude
AttackTarget = mob
LastMobSeen = LastMobSeen or {}
LastMobSeen[quest.MobName] = { pos = mobRoot.Position, t = os.clock() }
-- ถึงเหนือมอนแล้ว ล็อกตัวเรา
if not LockCF and dist <= 4 then
LockCF = hoverCF
DropCF = CFrame.new(hoverCF.Position - Vector3.new(0, FarmHeightOffset, 0))
end
PosMon = DropCF
equipWeapon(mob)
if dist > 4 then
travelTo(myRun, hoverCF, function()
return not isAlive(mob) or (FirstMob ~= nil and FirstMob ~= mob) or not hasActiveQuest()
end)
elseif not IsTweening then
ensureHoverVelocity(root)
root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
root.CFrame = hoverCF
updateHoverPosition(root)
end
end
else
AttackTarget = nil
PosMon = nil
local seen = LastMobSeen and LastMobSeen[quest.MobName]
local waitPos
if seen and os.clock() - seen.t < 300 then
waitPos = seen.pos + Vector3.new(FarmOffsetX, FarmHeightOffset, FarmOffsetZ)
else
waitPos = getWaitPos(quest)
end
root = getCharacterRoot()
if waitPos and root then
if (root.Position - waitPos).Magnitude > 8 then
local lastLook = 0
travelTo(myRun, CFrame.new(waitPos), function()
local t = os.clock()
if t - lastLook < 0.2 then return false end
lastLook = t
return findNearestMob(quest.MobName) ~= nil
end)
else
ensureHoverVelocity(root)
end
end
end
end
end
RunService.Heartbeat:Wait()
end
if myRun == FarmRun then
FarmMobName = nil
AttackTarget = nil
NameM = nil
PosMon = nil
clearPullState()
if not AutoSecondSeaEnabled then
setFlyHighlight(false)
stopTween()
end
end
end
function farmLoop(myRun)
local lastWarn = 0
while FarmEnabled and myRun == FarmRun do
local ok, err = pcall(farmLoopInner, myRun)
if ok then return end
if os.clock() - lastWarn > 5 then
lastWarn = os.clock()
warn("[Crystal] farm error (รีสตาร์ทอัตโนมัติ):", err)
end
IsTweening = false
if ActiveTween then
pcall(function() ActiveTween:Cancel() end)
ActiveTween = nil
end
task.wait(0.5)
end
end
local DetectiveFallbackPos = Vector3.new(4850.5, 7.2, 716.8)
local IceAdmiralFallbackPos = Vector3.new(1347.0, 38.0, -1325.0)
local IceDoorCFrame = CFrame.new(
1288.73328, 35.8959961, -1361.06274,
-0.70963943, 0, -0.704565167,
0, 1, 0,
0.704565167, 0, -0.70963943
)
