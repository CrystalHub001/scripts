if not game:IsLoaded()then game.Loaded:Wait()end
do
local plr=game:GetService("Players").LocalPlayer
local function hasTeam()
local t=plr.Team
return t ~=nil and(t.Name=="Pirates" or t.Name=="Marines")
end
local waited=os.clock()
while not hasTeam()and os.clock()- waited<3 do
task.wait(0.2)
end
if not hasTeam()then
local Event=game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_")
pcall(function()
Event:InvokeServer("SetTeam2","Pirates")
end)
end
end
local env=getgenv()
if type(env.CrystalHubCleanup)=="function" then
pcall(env.CrystalHubCleanup)
env.CrystalHubCleanup=nil
task.wait(0.3)
end
function guiParents()
local list={}
pcall(function()if gethui then list[#list+1]=gethui()end end)
pcall(function()list[#list+1]=game:GetService("CoreGui")end)
pcall(function()list[#list+1]=game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")end)
return list
end
local GuiBefore={}
for _,parent in ipairs(guiParents())do
pcall(function()
for _,g in ipairs(parent:GetChildren())do GuiBefore[g]=true end
end)
end
local okUI,CrystalUI=pcall(function()
return loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/CrystalUI.luau"))()
end)
if not okUI or type(CrystalUI)~="table" then
warn("[Crystal] โหลด UI ไม่สำเร็จ:",CrystalUI)
return
end
pcall(function()CrystalUI:SetFont("Fredoka")end)
local Window=CrystalUI:CreateWindow({
Title="Crystal Hub",
Author="Premium",
Icon="129839496275500",
Folder="CrystalHub",
ConfigName="bloxfruit",
AutoSaveLoad=true,
Theme="Purple",
Size=UDim2.fromOffset(560,340),
Columns=1,
ToggleKey=Enum.KeyCode.RightShift,
InfoKey=Enum.KeyCode.RightControl,
KeepPill=true,
Loading=true,
Sound=true,
ConfirmClose=true,
})
local TweenSpeed=200
local NearSpeed=300
local NearDist=300
local StatusTab=Window:Tab({Title="Status",Icon="chart-bar"})
local FarmSettings=Window:Tab({Title="Farm Settings",Icon="settings"})
FarmSettings:Section({Title="Weapon"})
local Main=Window:Tab({Title="Main",Icon="house"})
Main:Section({Title="Combat / Farm"})
local QuestTab=Window:Tab({Title="Quest",Icon="scroll"})
QuestTab:Section({Title="Sea Progression"})
local StatsTab=Window:Tab({Title="Stats",Icon="chart-bar"})
StatsTab:Section({Title="Auto Stats"})
local ShopTab=Window:Tab({Title="Shop",Icon="shopping-cart"})
ShopTab:Section({Title="Haki"})
local TeleportTab=Window:Tab({Title="Teleport",Icon="map-pin"})
local SelectedToolTip="Melee"
local LastEquip=0
local FarmHeightOffset=30
local FarmOffsetX=0
local FarmOffsetZ=0
local BringMobEnabled=true
local AutoSecondSeaEnabled=false
local AutoSecondSeaRun=0
local FarmCfg={
Mode="Level",
}
local AttackCfg={
Fast=true,
DelayMs=120,
Players=false,
}
local SelectedStats={"Melee"}
local Logic={}
local Pending={}
function fire(name,...)
local fn=Logic[name]
if fn then return fn(...)end
Pending[name]=table.pack(...)
end
function normalizeMultiSelection(v)
local result={}
if type(v)=="table" then
if #v>0 then
for _,item in ipairs(v)do
if type(item)=="string" then
table.insert(result,item)
end
end
else
for key,enabled in pairs(v)do
if enabled and type(key)=="string" then
table.insert(result,key)
end
end
end
elseif type(v)=="string" and v ~="" then
table.insert(result,v)
end
return result
end
FarmSettings:Dropdown({
Title="Select Weapon",
Values={"Melee","Sword","Blox Fruit","Gun"},
Value="Melee",
Flag="SelectWeapon",
Callback=function(v)
SelectedToolTip=v
LastEquip=0
end,
})
FarmSettings:Section({Title="Movement"})
FarmSettings:Slider({
Title="Tween Speed",
Min=50,
Max=500,
Default=TweenSpeed,
Increment=10,
Flag="TweenSpeed",
Callback=function(v)
TweenSpeed=tonumber(v)or 200
if NearSpeed<TweenSpeed then
NearSpeed=TweenSpeed
end
end,
})
FarmSettings:Section({Title="Position Offset"})
FarmSettings:Slider({
Title="Offset X",
Min=-100,
Max=100,
Default=0,
Increment=1,
Flag="FarmOffsetX",
Callback=function(v)FarmOffsetX=v end,
})
FarmSettings:Slider({
Title="Offset Y",
Min=-50,
Max=150,
Default=FarmHeightOffset,
Increment=1,
Flag="FarmOffsetY",
Callback=function(v)FarmHeightOffset=v end,
})
FarmSettings:Slider({
Title="Offset Z",
Min=-100,
Max=100,
Default=0,
Increment=1,
Flag="FarmOffsetZ",
Callback=function(v)FarmOffsetZ=v end,
})
FxSaved=setmetatable({},{__mode="k"})
FxConn=nil
FxRun=0
FxProps={Trail="Enabled",Beam="Enabled",Fire="Enabled",Smoke="Enabled",
Sparkles="Enabled",Explosion="Visible"}
function fxOff(inst)
if FxSaved[inst] then return end
if inst:IsA("ParticleEmitter")then
FxSaved[inst]={Enabled=inst.Enabled,Lifetime=inst.Lifetime}
inst.Enabled=false
inst.Lifetime=NumberRange.new(0)
else
local prop=FxProps[inst.ClassName]
if prop and inst[prop] then
FxSaved[inst]={[prop]=inst[prop]}
inst[prop]=false
end
end
end
function setDisableFx(on)
FxRun+=1
local myRun=FxRun
if FxConn then FxConn:Disconnect()FxConn=nil end
if on then
FxConn=workspace.DescendantAdded:Connect(function(d)pcall(fxOff,d)end)
task.spawn(function()
local n=0
for _,d in ipairs(workspace:GetDescendants())do
if FxRun ~=myRun then return end
pcall(fxOff,d)
n+=1
if n % 500==0 then task.wait()end
end
end)
else
for inst,saved in pairs(FxSaved)do
pcall(function()
for prop,value in pairs(saved)do inst[prop]=value end
end)
end
table.clear(FxSaved)
end
end
FarmSettings:Section({Title="Bring Mob"})
FarmSettings:Toggle({
Title="Bring Mob",
Default=true,
Flag="BringMob",
Callback=function(v)BringMobEnabled=v end,
})
FarmSettings:Section({Title="Attack"})
FarmSettings:Toggle({
Title="Fast Attack",
Default=AttackCfg.Fast,
Flag="FastAttack",
Callback=function(v)AttackCfg.Fast=v end,
})
FarmSettings:Toggle({
Title="Attack Players",
Default=AttackCfg.Players,
Flag="AttackPlayers",
Callback=function(v)AttackCfg.Players=v end,
})
FarmSettings:Toggle({
Title="Auto Use Aura Haki",
Default=false,
Flag="AutoAuraHaki",
Callback=function(v)fire("AutoHaki",v)end,
})
FarmSettings:Section({Title="Visual"})
FarmSettings:Toggle({
Title="Disable Fx",
Desc="ปิดเอฟเฟกต์ภาพ (อนุภาค เทรล บีม ไฟ ควัน ระเบิด) ให้เกมเบาลง",
Default=false,
Flag="DisableFx",
Callback=function(v)setDisableFx(v)end,
})
Main:Dropdown({
Title="Farm Mode",
Values={"Level","Bone","Cake Mobs"},
Value="Level",
Flag="FarmMode",
Callback=function(v)
if type(v)=="table" then v=v[1] end
if type(v)=="string" then FarmCfg.Mode=v end
end,
})
Main:Toggle({
Title="auto farm",
Desc="เช็ก QuestWindow, รับเควส, Tween และตีเร็วสุด",
Default=false,
Flag="AutoQuestTweenFarm",
Callback=function(v)fire("FarmToggle",v)end,
})
QuestTab:Toggle({
Title="Auto Second Sea",
Desc="ทำเควสไปโลก 2 อัตโนมัติ (Lv. 700+)",
Default=false,
Flag="AutoSecondSea",
Callback=function(v)fire("AutoSecondSea",v)end,
})
QuestTab:Toggle({
Title="Auto Third Sea",
Desc="ทำเควสไปโลก 3 (Lv. 1500+) ปิด auto farm ก่อน",
Default=false,
Flag="AutoThirdSea",
Callback=function(v)fire("AutoThirdSea",v)end,
})
StatsTab:Dropdown({
Title="Select Stat",
Values={"Melee","Defense","Sword","Gun","Blox Fruit"},
Value={"Melee"},
Multi=true,
Flag="SelectStat",
Callback=function(v)SelectedStats=normalizeMultiSelection(v)end,
})
StatsTab:Toggle({
Title="Auto Stats",
Default=false,
Flag="AutoStats",
Callback=function(v)fire("AutoStats",v)end,
})
ShopTab:Button({
Title="Buy Geppo",
Callback=function()fire("BuyHaki","Geppo","Geppo")end,
})
ShopTab:Button({
Title="Buy Soru",
Callback=function()fire("BuyHaki","Soru","Soru")end,
})
ShopTab:Button({
Title="Buy Aura Haki",
Callback=function()fire("BuyHaki","Aura Haki","Buso")end,
})
ShopTab:Section({Title="Fighting Style"})
for _,style in ipairs({
{"Dark Step","150,000 Beli",{"BuyBlackLeg"}},
{"Electro","500,000 Beli",{"BuyElectro"}},
{"Water Kung Fu","750,000 Beli",{"BuyFishmanKarate"}},
{"Dragon Breath","1,500 Frag",{"BlackbeardReward","DragonClaw","2"},{"BlackbeardReward","DragonClaw","1"}},
{"Superhuman","3,000,000 Beli",{"BuySuperhuman"}},
{"Death Step","2,500,000 Beli + 5,000 Frag",{"BuyDeathStep"}},
{"Sharkman Karate","2,500,000 Beli + 5,000 Frag",{"BuySharkmanKarate"},{"BuySharkmanKarate",true}},
{"Electric Claw","3,000,000 Beli + 5,000 Frag",{"BuyElectricClaw"}},
{"Dragon Talon","3,000,000 Beli + 5,000 Frag",{"BuyDragonTalon"}},
{"Godhuman","5,000,000 Beli + 5,000 Frag",{"BuyGodhuman"}},
{"Sanguine Art","5,000,000 Beli + 5,000 Frag",{"BuySanguineArt"}},
})do
local name,price,buy,check=style[1],style[2],style[3],style[4]
ShopTab:Button({
Title="Buy " .. name .. " (" .. price .. ")",
Callback=function()
task.spawn(function()Logic.BuyStyle(name,buy,check)end)
end,
})
end
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local LocalPlayer=Players.LocalPlayer
function waitFor(parent,name)
local obj=parent:WaitForChild(name,20)
if not obj then
warn("[Crystal] หา " .. name .. " ไม่เจอ (เกมอาจอัปเดต)")
pcall(function()Window:Destroy()end)
error("Crystal: missing " .. name,0)
end
return obj
end
local Net=waitFor(waitFor(ReplicatedStorage,"Modules"),"Net")
local RegisterAttack=waitFor(Net,"RE/RegisterAttack")
local RegisterHit=waitFor(Net,"RE/RegisterHit")
function needModule(inst)
local ok,res=pcall(require,inst)
if ok then return res end
if setthreadidentity and getthreadidentity then
local old=getthreadidentity()
setthreadidentity(2)
local ok2,res2=pcall(require,inst)
setthreadidentity(old)
if ok2 then return res2 end
end
return nil
end
local HitSender,HitSenderName,HitSenderTriedAt=nil,nil,-math.huge
function resolveHitSender()
if HitSender then return HitSender end
if os.clock()- HitSenderTriedAt<5 then return nil end
HitSenderTriedAt=os.clock()
local globalInst=ReplicatedStorage:FindFirstChild("Global")
local globalModule=globalInst and needModule(globalInst)
if type(globalModule)=="table" and type(globalModule.SendHitsToServer)=="function" then
HitSender,HitSenderName=globalModule.SendHitsToServer,"Global.SendHitsToServer"
else
local ok,fn=pcall(function()
return(getsenv or getmenv)(Net)._G.SendHitsToServer
end)
if ok and type(fn)=="function" then
HitSender,HitSenderName=fn,"Net._G.SendHitsToServer"
end
end
if HitSender then
task.spawn(warn,"[Crystal] hit sender: " .. HitSenderName)
else
task.spawn(warn,"[Crystal] SendHitsToServer not found, using raw RegisterHit (needs HitToken: hit a mob by hand once)")
end
return HitSender
end
local CommF=waitFor(waitFor(ReplicatedStorage,"Remotes"),"CommF_")
local AntiAfkConn=LocalPlayer.Idled:Connect(function()
pcall(function()
local vu=game:GetService("VirtualUser")
vu:CaptureController()
vu:ClickButton2(Vector2.new(0,0))
end)
end)
local HitToken="21193a3f"
local HitTokenLearned=false
pcall(function()
local oldNC
oldNC=hookmetamethod(game,"__namecall",newcclosure(function(self,...)
if getnamecallmethod()=="FireServer" and not checkcaller()
and typeof(self)=="Instance" and self.Name=="RE/RegisterHit" then
local tk=select(4,...)
if tk ~=nil and(tk ~=HitToken or not HitTokenLearned)then
HitToken=tk
HitTokenLearned=true
task.spawn(warn,"[Crystal] เรียนรู้ HitToken แล้ว: " .. tostring(tk))
end
end
return oldNC(self,...)
end))
end)
task.delay(15,function()
if not HitTokenLearned then
warn("[Crystal] ยังไม่ได้ HitToken จากเกม: ตีมอนมือเอง 1 ครั้ง (ตอนนี้ใช้ค่าสำรอง อาจตีไม่เข้า)")
end
end)
local MaxStat=3000
local QuestGrace=1
local QuestRetryDelay=1.5
local FarmEnabled=false
local BossFarmEnabled=false
local BossRun=0
local FarmRun=0
local AttackRange=100
local AutoStatsEnabled=false
local AutoStatsRun=0
local AutoHakiEnabled=false
local AutoHakiRun=0
local FarmMobName=nil
local AttackTarget=nil
local ActiveTween=nil
local LastQuestAttempt=0
local HoverBV=nil
local IsTweening=false
local ActiveQuestKey=nil
local QuestStartFails=0
local QuestNpcVisited={}
local QuestIslandSince={}
local QuestMismatchCount={}
local LastMismatchCheck=0
local QuestDetectBroken=false
local SecondSeaBusyKey=false
local SecondSeaDone=false
local LastProgressCheck=0
local CachedProgress=nil
local MultiAttack={
Interval=0.12,
Burst=1,
}
local StatMap={
Melee="Melee",
Defense="Defense",
Sword="Sword",
Gun="Gun",
["Blox Fruit"]="Demon Fruit",
}
function invoke(timeout,...)
local args=table.pack(...)
local finished,result=false,nil
task.spawn(function()
local ok,res=pcall(function()
return CommF:InvokeServer(table.unpack(args,1,args.n))
end)
result=ok and res or nil
finished=true
end)
local started=os.clock()
while not finished and os.clock()- started<timeout do
task.wait()
end
return finished,result
end
function getPlayerLevel()
local data=LocalPlayer:FindFirstChild("Data")
local level=data and data:FindFirstChild("Level")
return level and tonumber(level.Value)or 1
end
function getStatPoints()
local data=LocalPlayer:FindFirstChild("Data")
local points=data and data:FindFirstChild("Points")
return points and tonumber(points.Value)or 0
end
function getStatLevel(statArg)
local data=LocalPlayer:FindFirstChild("Data")
local stats=data and data:FindFirstChild("Stats")
local stat=stats and stats:FindFirstChild(statArg)
local level=stat and stat:FindFirstChild("Level")
return level and tonumber(level.Value)or nil
end
function getCharacterRoot()
local char=LocalPlayer.Character
return char and char:FindFirstChild("HumanoidRootPart")
end
function getHumanoid()
local char=LocalPlayer.Character
return char and char:FindFirstChildOfClass("Humanoid")
end
function isAlive(model)
local hum=model and model:FindFirstChildOfClass("Humanoid")
return hum ~=nil and hum.Health>0
end
function getHitPart(model)
return model:FindFirstChild("HumanoidRootPart")
or model:FindFirstChild("LeftLowerLeg")
or model:FindFirstChild("UpperTorso")
or model:FindFirstChild("Head")
end
local Sea1Quests={
BanditQuest1={lvl={1,9},Npc="Bandit Quest Giver",Pos=Vector3.new(1059.37,15.45,1550.42)},
JungleQuest={lvl={10,29},Npc="Adventurer",Pos=Vector3.new(-1598.09,35.55,153.38)},
BuggyQuest1={lvl={30,59},Npc="Pirate Adventurer",Pos=Vector3.new(-1141.07,4.10,3831.55)},
DesertQuest={lvl={60,89},Npc="Desert Adventurer",Pos=Vector3.new(894.49,5.14,4392.43)},
SnowQuest={lvl={90,119},Npc="Villager",Pos=Vector3.new(1389.74,88.15,-1298.91)},
MarineQuest2={lvl={120,149},Npc="Marine Quest Giver",Pos=Vector3.new(-5039.59,27.35,4324.68)},
SkyQuest={lvl={150,189},Npc="Sky Adventurer",Pos=Vector3.new(-4839.53,716.37,-2619.44)},
ImpelQuest={lvl={220,249},Npc="Head Jailer"},
PrisonerQuest={lvl={190,249},Npc="Jailor",Alt={"Jail Keeper"},Pos=Vector3.new(5308.93,1.66,475.12)},
ColosseumQuest={lvl={250,299},Npc="Colosseum Quest Giver",Pos=Vector3.new(-1580.05,6.35,-2986.48)},
MagmaQuest={lvl={300,374},Npc="The Mayor",Alt={"Magma Quest Giver"},Pos=Vector3.new(-5313.37,10.95,8515.29)},
FishmanQuest={lvl={375,449},Npc="King Neptune",Pos=Vector3.new(61122.65,18.50,1569.40)},
SkyExp1Quest={lvl={450,524},Npc="Mole",Alt={"Wysper"},Main=true,Pos=Vector3.new(-4721.89,843.87,-1949.97)},
SkyExp2Quest={lvl={525,624},Npc="Sky Quest Giver 2",Pos=Vector3.new(-7906.82,5634.66,-1411.99)},
FountainQuest={lvl={625,699},Npc="Freezeburg",Alt={"Freezeburg Quest Giver"},Pos=Vector3.new(5259.82,37.35,4050.03)},
MarineQuest={lvl={1,9},Npc="Marine Leader"},
}
local Sea2Quests={
Area1Quest={lvl={700,774},Npc="Area 1 Quest Giver",Pos=Vector3.new(-429.54,71.77,1836.18)},
Area2Quest={lvl={775,874},Npc="Area 2 Quest Giver",Pos=Vector3.new(638.44,71.77,918.28)},
MarineQuest3={lvl={875,949},Npc="Marine Quest Giver",Pos=Vector3.new(-2440.80,71.71,-3216.07)},
ZombieQuest={lvl={950,999},Npc="Graveyard Quest Giver",Pos=Vector3.new(-5497.06,47.59,-795.24)},
SnowMountainQuest={lvl={1000,1099},Npc="Snow Quest Giver",Pos=Vector3.new(609.86,400.12,-5372.26)},
IceSideQuest={lvl={1100,1174},Npc="Ice Quest Giver",Pos=Vector3.new(-6064.07,15.24,-4902.98)},
FireSideQuest={lvl={1175,1249},Npc="Fire Quest Giver",Pos=Vector3.new(-5428.03,15.06,-5299.43)},
ShipQuest1={lvl={1250,1299},Npc="Rear Crew Quest Giver",Pos=Vector3.new(1037.80,125.09,32911.60)},
ShipQuest2={lvl={1300,1349},Npc="Front Crew Quest Giver",Pos=Vector3.new(968.81,125.09,33244.13)},
FrostQuest={lvl={1350,1424},Npc="Frost Quest Giver",Pos=Vector3.new(5667.66,26.80,-6486.09)},
ForgottenQuest={lvl={1425,1499},Npc="Forgotten Quest Giver",Pos=Vector3.new(-3054.44,235.54,-10142.82)},
}
local Sea3Quests={
PiratePortQuest={lvl={1500,1574},Npc="Pirate Port Quest Giver",Pos=Vector3.new(-290.07,42.90,5581.59)},
DragonCrewQuest={lvl={1575,1624},Npc="Dragon Crew Quest Giver"},
VenomCrewQuest={lvl={1625,1699},Npc="Hydra Town Quest Giver"},
MarineTreeIsland={lvl={1700,1774},Npc="Marine Tree Quest Giver",Pos=Vector3.new(2180.54,27.82,-6741.55)},
DeepForestIsland={lvl={1825,1899},Npc="Deep Forest Quest Giver",Pos=Vector3.new(-13234.04,331.49,-7625.40)},
DeepForestIsland2={lvl={1900,1974},Npc="Deep Forest Area 2 Quest Giver",Pos=Vector3.new(-12680.38,389.97,-9902.02)},
DeepForestIsland3={lvl={1775,1824},Npc="Turtle Adventure Quest Giver",Pos=Vector3.new(-10581.66,330.87,-8761.19)},
HauntedQuest1={lvl={1975,2024},Npc="Haunted Castle Quest Giver 1",Pos=Vector3.new(-9479.22,141.22,5566.09)},
HauntedQuest2={lvl={2025,2074},Npc="Haunted Castle Quest Giver 2",Pos=Vector3.new(-9516.99,172.02,6078.47)},
NutsIslandQuest={lvl={2075,2124},Npc="Peanut Quest Giver",Pos=Vector3.new(-2104.39,38.10,-10194.22)},
IceCreamIslandQuest={lvl={2125,2199},Npc="Ice Cream Quest Giver",Pos=Vector3.new(-820.65,65.82,-10965.80)},
CakeQuest1={lvl={2200,2249},Npc="Cake Quest Giver 1",Pos=Vector3.new(-2021.32,37.80,-12028.73)},
CakeQuest2={lvl={2250,2299},Npc="Cake Quest Giver 2",Pos=Vector3.new(-1927.92,37.80,-12842.54)},
ChocQuest1={lvl={2300,2349},Npc="Chocolate Quest Giver 1",Pos=Vector3.new(233.23,29.88,-12201.23)},
ChocQuest2={lvl={2350,2399},Npc="Chocolate Quest Giver 2",Pos=Vector3.new(150.51,30.69,-12774.50)},
CandyQuest1={lvl={2400,2449},Npc="Candy Cane Quest Giver",Pos=Vector3.new(-1150.04,20.38,-14446.33)},
TikiQuest1={lvl={2450,2499},Npc="Tiki Quest Giver 1",Pos=Vector3.new(-16545.94,55.69,-173.23)},
TikiQuest2={lvl={2500,2549},Npc="Tiki Quest Giver 2",Pos=Vector3.new(-16539.08,55.69,1051.57)},
TikiQuest3={lvl={2550,2599},Npc="Tiki Quest Giver 3"},
SubmergedQuest1={lvl={2600,2649},Npc="Submerged Quest Giver 1"},
SubmergedQuest2={lvl={2650,2699},Npc="Submerged Quest Giver 2"},
SubmergedQuest3={lvl={2700,2800},Npc="Submerged Quest Giver 3"},
}
local QuestBySea={
[1]=Sea1Quests,
[2]=Sea2Quests,
[3]=Sea3Quests,
}
local SeaByPlace={
[85211729168715]=1,
[79091703265657]=2,
[100117331123089]=3,
}
local SeaLevelRange={
[1]={0,699},
[2]={700,1499},
[3]={1500,9999},
}
local SeaTravelRemote={
[1]="TravelMain",
[2]="TravelDressrosa",
[3]="TravelZou",
}
local LastSeaTravelAttempt=0
local SeaTravelCooldown=20
function resolveSeaFromPlaceId()
local mapped=SeaByPlace[game.PlaceId]
if mapped then
return mapped,false
end
local lv=getPlayerLevel()
local guessed=lv>=1500 and 3 or(lv>=700 and 2 or 1)
warn(("[Crystal] PlaceId %s ยังไม่ถูกแมป ใช้ค่าเดาจากเลเวล -> Sea %d"):format(tostring(game.PlaceId),guessed))
return guessed,true
end
local Sea,SeaIsFallback=resolveSeaFromPlaceId()
function getExpectedSeaForLevel(lv)
lv=tonumber(lv)or getPlayerLevel()
if lv>=1500 then return 3 end
if lv>=700 then return 2 end
return 1
end
function getQuestTableForSea(seaNum)
return QuestBySea[seaNum] or Sea1Quests
end
function getQuestEntry(questName)
local tbl=getQuestTableForSea(Sea)
return tbl and tbl[questName] or nil
end
function cleanMobName(n)
return(tostring(n):gsub("%s*%[Lv%.?%s*%d+%]",""):gsub("^%s+",""):gsub("%s+$",""))
end
function sameMobName(a,b)
if a==b then return true end
return cleanMobName(a):lower()==cleanMobName(b):lower()
end
function buildQuestList()
local list={}
local ok,mod=pcall(function()
return require(ReplicatedStorage:WaitForChild("Quests",10))
end)
if not ok or type(mod)~="table" then
warn("[Crystal] อ่าน module Quests ไม่ได้:",mod)
return list
end
local seaQuests=getQuestTableForSea(Sea)
local lo,hi=SeaLevelRange[Sea][1],SeaLevelRange[Sea][2]
for questName,tiers in pairs(mod)do
local known=seaQuests[questName] ~=nil
local unlisted=not(Sea1Quests[questName] or Sea2Quests[questName] or Sea3Quests[questName])
if(known or(unlisted and not SeaIsFallback))and type(tiers)=="table" then
for questId,q in pairs(tiers)do
if type(q)=="table" and type(q.Task)=="table" and tonumber(q.LevelReq)then
local mob,count=next(q.Task)
local lv=tonumber(q.LevelReq)
local inRange=(known and SeaIsFallback)or(lv>=lo and lv<=hi)
if mob and(tonumber(count)or 0)>=1 and inRange then
table.insert(list,{
QuestName=questName,
QuestId=questId,
MinLevel=lv,
MobName=cleanMobName(mob),
Name=q.Name,
Count=count,
})
end
end
end
end
end
table.sort(list,function(a,b)
if a.MinLevel ~=b.MinLevel then return a.MinLevel<b.MinLevel end
return tostring(a.QuestName)<tostring(b.QuestName)
end)
return list
end
local QuestList=buildQuestList()
local SpawnCache={}
function getSpawnPos(mobName)
if not mobName then return nil end
local cached=SpawnCache[mobName]
if cached and os.clock()- cached.t<5 then return cached.pos end
local origin=workspace:FindFirstChild("_WorldOrigin")
local spawns=origin and origin:FindFirstChild("EnemySpawns")
if not spawns then return nil end
local points={}
for _,s in ipairs(spawns:GetChildren())do
if s:IsA("BasePart")and string.find(s.Name,mobName,1,true)then
points[#points+1]=s.Position
end
end
if #points==0 then return nil end
local anchor=points[1]
local root=getCharacterRoot()
if root then
local best=math.huge
for _,p in ipairs(points)do
local d=(p - root.Position).Magnitude
if d<best then best,anchor=d,p end
end
end
local sum,n=Vector3.zero,0
for _,p in ipairs(points)do
if(p - anchor).Magnitude<=200 then
sum+=p
n+=1
end
end
local pos=sum/n+Vector3.new(0,20,0)
SpawnCache[mobName]={pos=pos,t=os.clock()}
return pos
end
SpawnPatrol={}
SeenPoints={}
SeenMobs=setmetatable({},{__mode="k"})
BackupSpawns={["Water Fighter"]={Vector3.new(-3352.9,285,-10534.8)}}
function learnSpawn(mobName,mob)
if SeenMobs[mob] or OrigCF[mob] then return end
SeenMobs[mob]=true
local pos=getHitPart(mob).Position
local list=SeenPoints[mobName] or{}
SeenPoints[mobName]=list
for _,p in ipairs(list)do
if(p - pos).Magnitude<40 then return end
end
if #list<12 then list[#list+1]=pos end
end
function getPatrolPos(mobName)
local origin=workspace:FindFirstChild("_WorldOrigin")
local spawns=origin and origin:FindFirstChild("EnemySpawns")
if not spawns or not mobName then return nil end
local points={}
for _,sp in ipairs(spawns:GetDescendants())do
if sp:IsA("BasePart")and string.find(sp.Name:lower(),mobName:lower(),1,true)then
local near=false
for _,p in ipairs(points)do
if(p - sp.Position).Magnitude<25 then near=true break end
end
if not near then points[#points+1]=sp.Position end
end
end
if #points==0 then
for _,p in ipairs(SeenPoints[mobName] or{})do points[#points+1]=p end
for _,p in ipairs(BackupSpawns[mobName] or{})do points[#points+1]=p end
end
if SpawnPatrol.logged ~=mobName then
SpawnPatrol.logged=mobName
warn("[Crystal] จุดเกิด " .. mobName .. ": " .. #points)
end
if #points==0 then return nil end
table.sort(points,function(a,b)
if a.X ~=b.X then return a.X<b.X end
return a.Z<b.Z
end)
local state=SpawnPatrol
local root=getCharacterRoot()
if state.mob ~=mobName then
state.mob,state.index,state.since=mobName,1,nil
local best=math.huge
for i,p in ipairs(points)do
local d=root and(p - root.Position).Magnitude or 0
if d<best then best,state.index=d,i end
end
end
local index=(state.index - 1)% #points+1
local goal=points[index]+Vector3.new(0,20,0)
if root and(root.Position - goal).Magnitude<=8 then
local now=os.clock()
if not state.since or now - state.seen>0.5 then state.since=now end
state.seen=now
if now - state.since>=1.5 then
state.index,state.since=index % #points+1,nil
end
end
return goal
end
local LastNpcStream={}
function requestNpcStream(pos)
if not pos then return end
local key=string.format("%.0f,%.0f",pos.X,pos.Z)
local now=os.clock()
if LastNpcStream[key] and now - LastNpcStream[key]<3 then return end
LastNpcStream[key]=now
task.spawn(function()
pcall(function()
LocalPlayer:RequestStreamAroundAsync(pos,2)
end)
end)
end
function findNpcPos(info)
if not info then return nil end
local names={info.Npc}
for _,alt in ipairs(info.Alt or{})do names[#names+1]=alt end
for _,root in ipairs({workspace,ReplicatedStorage})do
local folder=root:FindFirstChild("NPCs")
for _,name in ipairs(names)do
local npc=folder and folder:FindFirstChild(name)
if npc and npc:IsA("Model")then return npc:GetPivot().Position end
end
end
return nil
end
function isBossAvailable(mobName)
for _,root in ipairs({workspace:FindFirstChild("Enemies"),ReplicatedStorage})do
for _,m in ipairs(root and root:GetChildren()or{})do
if m:IsA("Model")and sameMobName(m.Name,mobName)and isAlive(m)then return true end
end
end
return false
end
function getQuestNpcDirectGoal(quest)
local info=getQuestEntry(quest.QuestName)
local base=findNpcPos(info)or(info and info.Pos)or getSpawnPos(quest.MobName)
if base then
local pos=base+Vector3.new(0,4,0)
requestNpcStream(pos)
return pos,true
end
return nil,false
end
function getWaitPos(quest)
local info=getQuestEntry(quest.QuestName)
if info and info.WaitPos then
return info.WaitPos
end
return getSpawnPos(quest.MobName)
end
local QuestChoiceLevel,QuestChoice,QuestChoiceMode=nil,nil,nil
local QuestChoiceAt=0
local LastQuestListTry=0
local LastModeWarn=0
local FarmModeMobs={
Bone={
["Reborn Skeleton"]=true,["Living Zombie"]=true,
["Demonic Soul"]=true,["Posessed Mummy"]=true,
},
["Cake Mobs"]={
["Cookie Crafter"]=true,["Cake Guard"]=true,
["Baking Staff"]=true,["Head Baker"]=true,
},
}
function getQuestForLevel()
if #QuestList==0 and os.clock()- LastQuestListTry>5 then
LastQuestListTry=os.clock()
QuestList=buildQuestList()
QuestChoice=nil
end
local lv=getPlayerLevel()
local mode=FarmCfg.Mode
if QuestChoice and QuestChoiceLevel==lv and QuestChoiceMode==mode and os.clock()- QuestChoiceAt<3 then return QuestChoice end
local chosen
local modeMobs=FarmModeMobs[mode]
if modeMobs then
for _,q in ipairs(QuestList)do
if modeMobs[q.MobName] and lv>=q.MinLevel then chosen=q end
end
if not chosen and os.clock()- LastModeWarn>10 then
LastModeWarn=os.clock()
warn(("[Crystal] Farm mode '%s' is not available here (needs Sea 3 and a high enough level), using Level mode"):format(mode))
end
end
if not chosen then
for _,q in ipairs(QuestList)do
local info=getQuestEntry(q.QuestName)
local r=info and info.lvl
if type(r)=="table" and lv>=(r[1] or 0)and lv<=(r[2] or math.huge)and lv>=q.MinLevel then
local isBoss=(tonumber(q.Count)or 0)==1
if not isBoss or isBossAvailable(q.MobName)then
if not chosen or q.MinLevel>chosen.MinLevel then chosen=q end
end
end
end
end
if not chosen then
for _,q in ipairs(QuestList)do
local isBoss=(tonumber(q.Count)or 0)==1
if not isBoss or isBossAvailable(q.MobName)then
if not chosen or lv>=q.MinLevel then chosen=q end
end
end
end
if not chosen then return nil end
local info=getQuestEntry(chosen.QuestName)
chosen.NpcName=info and info.Npc or nil
QuestChoiceLevel,QuestChoice,QuestChoiceMode=lv,chosen,mode
QuestChoiceAt=os.clock()
return chosen
end
print(("[Crystal] Sea %d (PlaceId %d) | โหลดเควส %d รายการ"):format(Sea,game.PlaceId,#QuestList))
local QuestWindowPaths={
{"HUDRoot","Root","HUD","CoreSafeArea","QuestWindow"},
{"Main","Quest"},
}
function findPath(root,path)
local cur=root
for _,name in ipairs(path)do
cur=cur and cur:FindFirstChild(name)
if not cur then return nil end
end
return cur
end
function isGuiChainVisible(obj)
local pg=LocalPlayer:FindFirstChild("PlayerGui")
local curr=obj
while curr and curr ~=pg do
if curr:IsA("GuiObject")and not curr.Visible then
return false
end
if curr:IsA("ScreenGui")and not curr.Enabled then
return false
end
curr=curr.Parent
end
return true
end
function readQuestWindow()
local pg=LocalPlayer:FindFirstChild("PlayerGui")
if not pg then return nil end
for _,path in ipairs(QuestWindowPaths)do
local parentPath=table.move(path,1,#path - 1,1,{})
local container=findPath(pg,parentPath)
if container then
local w=container:FindFirstChild(path[#path])
if w then
return isGuiChainVisible(w)
end
return false
end
end
return false
end
local ActiveQuestCache={value=false,t=0}
function invalidateQuestCache()
ActiveQuestCache.t=0
end
function readQuestWindowText()
local pg=LocalPlayer:FindFirstChild("PlayerGui")
if not pg then return nil end
for _,path in ipairs(QuestWindowPaths)do
local w=findPath(pg,path)
if w then
local parts={}
for _,d in ipairs(w:GetDescendants())do
if(d:IsA("TextLabel")or d:IsA("TextButton"))and d.Text ~="" then
parts[#parts+1]=d.Text
end
end
if #parts==0 then return nil end
return string.lower(table.concat(parts," "))
end
end
return nil
end
local GuideDataRef,GuideDataTriedAt=nil,-math.huge
function getQuestData()
if not GuideDataRef and os.clock()- GuideDataTriedAt>5 then
GuideDataTriedAt=os.clock()
local gm=ReplicatedStorage:FindFirstChild("GuideModule")
local gd=gm and gm:FindFirstChild("GuideData")
local mod=gd and needModule(gd)
if type(mod)=="table" and type(mod.Data)=="table" then
GuideDataRef=mod.Data
end
end
if not GuideDataRef then return nil,false end
return GuideDataRef.QuestData,true
end
function getQuestDataLevel(qd)
if type(qd)~="table" then return nil end
local keys={"LevelReq","Level","QuestLevel","MinLevel"}
for _,k in ipairs(keys)do
local v=tonumber(qd[k])
if v then return v end
end
local info=qd.Info
if type(info)=="table" then
for _,k in ipairs(keys)do
local v=tonumber(info[k])
if v then return v end
end
end
return nil
end
function questTextMatches(quest)
local qd,available=getQuestData()
if available and type(qd)=="table" then
if qd.InternalQuestName ~=quest.QuestName then return false end
local qdLevel=getQuestDataLevel(qd)
if qdLevel and quest.MinLevel and qdLevel ~=quest.MinLevel then return false end
local info=qd.Info
if quest.Name and type(info)=="table" and info.Name ~=nil then
return info.Name==quest.Name
end
return true
end
local text=readQuestWindowText()
if not text then return true end
return string.find(text,string.lower(quest.MobName),1,true)~=nil
end
function hasActiveQuest(force)
local now=os.clock()
if not force and now - ActiveQuestCache.t<0 then
return ActiveQuestCache.value
end
local qd,available=getQuestData()
if available then
QuestStartFails=0
QuestDetectBroken=false
local v=qd ~=nil
if not v and ActiveQuestKey and now - LastQuestAttempt<QuestGrace then
v=true
end
ActiveQuestCache.value=v
ActiveQuestCache.t=now
return v
end
local seen=readQuestWindow()
if seen then
QuestStartFails=0
QuestDetectBroken=false
end
local value
if QuestDetectBroken and not seen then
value=ActiveQuestKey ~=nil and now - LastQuestAttempt<90
else
value=seen
end
if not value and ActiveQuestKey and now - LastQuestAttempt<QuestGrace then
value=true
end
ActiveQuestCache.value=value
ActiveQuestCache.t=now
return value
end
local CharParts=setmetatable({},{__mode="k"})
local OrigCollide=setmetatable({},{__mode="k"})
local NoclipOn=false
local NoclipConn=nil
local PartAddedConn=nil
function rebuildCharParts(char)
CharParts=setmetatable({},{__mode="k"})
if PartAddedConn then
PartAddedConn:Disconnect()
PartAddedConn=nil
end
if not char then return end
for _,d in ipairs(char:GetDescendants())do
if d:IsA("BasePart")then CharParts[d]=true end
end
PartAddedConn=char.DescendantAdded:Connect(function(d)
if d:IsA("BasePart")then CharParts[d]=true end
end)
end
function setNoclip(state)
state=state and true or false
if state==NoclipOn then return end
NoclipOn=state
if state then
NoclipConn=RunService.Stepped:Connect(function()
for part in pairs(CharParts)do
if part.Parent then
if OrigCollide[part]==nil then OrigCollide[part]=part.CanCollide end
if part.CanCollide then part.CanCollide=false end
end
end
end)
else
if NoclipConn then
NoclipConn:Disconnect()
NoclipConn=nil
end
for part,original in pairs(OrigCollide)do
if part.Parent then part.CanCollide=original end
end
table.clear(OrigCollide)
end
end
local FlyHighlight=nil
function setFlyHighlight(state)
if FlyHighlight then
FlyHighlight:Destroy()
FlyHighlight=nil
end
local char=LocalPlayer.Character
local old=char and char:FindFirstChild("CrystalFlyHighlight")
if old then old:Destroy()end
if not state or not char then return end
local h=Instance.new("Highlight")
h.Name="CrystalFlyHighlight"
h.FillColor=Color3.fromRGB(150,60,255)
h.OutlineColor=Color3.fromRGB(190,120,255)
h.FillTransparency=0.5
h.OutlineTransparency=0
h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
h.Adornee=char
h.Parent=char
FlyHighlight=h
end
function lockAnim(state)
if not state then return end
local char=LocalPlayer.Character
local hum=getHumanoid()
local animator=hum and hum:FindFirstChildOfClass("Animator")
if not animator then return end
local blocked={}
local animate=char and char:FindFirstChild("Animate")
if animate then
for _,key in ipairs({"run","walk"})do
local folder=animate:FindFirstChild(key)
if folder then
for _,a in ipairs(folder:GetChildren())do
if a:IsA("Animation")then blocked[a.AnimationId]=true end
end
end
end
end
for _,track in ipairs(animator:GetPlayingAnimationTracks())do
local anim=track.Animation
local name=string.lower(track.Name .. " " ..(anim and anim.Name or ""))
if(anim and blocked[anim.AnimationId])or name:find("run")or name:find("walk")then
track:Stop(0)
end
end
end
function clearHoverVelocity()
if HoverBV then
HoverBV:Destroy()
HoverBV=nil
end
local root=getCharacterRoot()
if root then
local old=root:FindFirstChild("CrystalHoverBV")
if old then old:Destroy()end
local oldBP=root:FindFirstChild("CrystalHoverBP")
if oldBP then oldBP:Destroy()end
local oldAtt=root:FindFirstChild("CrystalHoverAtt")
if oldAtt then oldAtt:Destroy()end
root.AssemblyLinearVelocity=Vector3.zero
root.AssemblyAngularVelocity=Vector3.zero
end
local hum=getHumanoid()
if hum then
hum.PlatformStand=false
hum.AutoRotate=true
end
end
function updateHoverPosition(root)
local bp=root:FindFirstChild("CrystalHoverBP")
if not bp then
bp=Instance.new("BodyPosition")
bp.Name="CrystalHoverBP"
bp.MaxForce=Vector3.zero
bp.P=10000
bp.D=1000
bp.Parent=root
end
if IsTweening then
bp.MaxForce=Vector3.zero
elseif bp.MaxForce==Vector3.zero or(bp.Position - root.Position).Magnitude>5 then
bp.Position=root.Position
bp.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
end
end
function ensureHoverVelocity(root)
if not root then return end
if not FlyHighlight or FlyHighlight.Parent ~=LocalPlayer.Character then
setFlyHighlight(true)
end
local hum=getHumanoid()
if hum then
hum.PlatformStand=false
hum.Sit=false
hum.AutoRotate=false
end
if HoverBV and HoverBV.Parent==root then
HoverBV.Velocity=Vector3.zero
updateHoverPosition(root)
return
end
clearHoverVelocity()
local bv=Instance.new("BodyVelocity")
bv.Name="CrystalHoverBV"
bv.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
bv.Velocity=Vector3.zero
bv.Parent=root
HoverBV=bv
updateHoverPosition(root)
end
function stopTween()
IsTweening=false
if ActiveTween then
ActiveTween:Cancel()
ActiveTween=nil
end
clearHoverVelocity()
setFlyHighlight(false)
setNoclip(false)
end
function isAnyAutomationActive()
return FarmEnabled or AutoSecondSeaEnabled or AutoThirdSeaEnabled or BossFarmEnabled or AutoFruitEnabled==true or TeleportActive==true
end
function getMinFlyY(pos)
if pos.X>30000 or pos.Z>30000 then return nil end
local map=workspace:FindFirstChild("Map")
local water=map and map:FindFirstChild("WaterBase-Plane")
if not water or not water:IsA("BasePart")then return nil end
return water.Position.Y+water.Size.Y/2+20
end
function tweenTo(runId,targetCFrame,abortFn,speedOverride)
if not isAnyAutomationActive()then return false end
local root=getCharacterRoot()
if not root then return false end
if ActiveTween then
pcall(function()ActiveTween:Cancel()end)
ActiveTween=nil
end
IsTweening=true
setNoclip(true)
ensureHoverVelocity(root)
local goal=targetCFrame.Position
local finished=false
local startT=os.clock()
local moveSpeed=speedOverride or TweenSpeed
local timeout=(root.Position - goal).Magnitude/math.max(moveSpeed,1)*2+5
local startChar=LocalPlayer.Character
local lastPos=root.Position
while isAnyAutomationActive()do
if LocalPlayer.Character ~=startChar then break end
root=getCharacterRoot()
if not root then break end
if(root.Position - lastPos).Magnitude>1000 then break end
lastPos=root.Position
local tweenHum=getHumanoid()
if not tweenHum or tweenHum.Health<=0 then break end
if abortFn and abortFn()then break end
ensureHoverVelocity(root)
lockAnim(true)
local dist=(goal - root.Position).Magnitude
local spd=speedOverride or(dist<=NearDist and NearSpeed or TweenSpeed)
if dist<=math.max(3,spd/30)then
root.CFrame=root.CFrame+(goal - root.Position)
if HoverBV then HoverBV.Velocity=Vector3.zero end
root.AssemblyLinearVelocity=Vector3.zero
finished=true
break
end
if os.clock()- startT>timeout then break end
if HoverBV then
local aim=goal
local minY=getMinFlyY(root.Position)
local pos=root.Position
local flat=Vector3.new(goal.X - pos.X,0,goal.Z - pos.Z).Magnitude
if minY and flat>math.max(5,spd/30)then
if pos.Y<minY - 1 then
aim=Vector3.new(pos.X,minY,pos.Z)
else
aim=Vector3.new(goal.X,math.max(goal.Y,minY),goal.Z)
end
end
HoverBV.Velocity=(aim - pos).Unit*spd
end
RunService.Heartbeat:Wait()
end
if HoverBV then HoverBV.Velocity=Vector3.zero end
local r=getCharacterRoot()
if r then
r.AssemblyLinearVelocity=Vector3.zero
r.AssemblyAngularVelocity=Vector3.zero
end
IsTweening=false
if r and isAnyAutomationActive()then ensureHoverVelocity(r)end
return finished
end
rebuildCharParts(LocalPlayer.Character)
local Zone={cooldown=0}
Zone.portals={
underwater={
enter={door="Entrance"},
leave={door="Exit"},
},
ship={
enter={at=Vector3.new(-6508.56,89.03,-132.84),dest=Vector3.new(923.21,126.98,32852.83)},
leave={at=Vector3.new(923.21,126.98,32852.83),dest=Vector3.new(-6508.56,89.03,-132.84)},
},
}
function Zone.of(pos)
if pos.X>30000 then return "underwater" end
if pos.Z>30000 and math.abs(pos.X)<5000 then return "ship" end
return "surface"
end
function Zone.doorParts(name)
local map=workspace:FindFirstChild("Map")
local spawns=map and map:FindFirstChild("TeleportSpawn")
local door=spawns and spawns:FindFirstChild(name)
if not door then return{}end
local parts=door:GetDescendants()
table.insert(parts,door)
for i=#parts,1,-1 do
if not parts[i]:IsA("BasePart")then table.remove(parts,i)end
end
return parts
end
function Zone.waitArrive(zone,seconds,char)
local t0=os.clock()
while os.clock()- t0<seconds do
local r=getCharacterRoot()
if not r or LocalPlayer.Character ~=char then return false end
if Zone.of(r.Position)==zone then
r.AssemblyLinearVelocity=Vector3.zero
task.wait(0.15)
return true
end
task.wait()
end
return false
end
function Zone.useDoor(runId,name,zone,abortFn)
local char=LocalPlayer.Character
local function cancelled()
return not isAnyAutomationActive()or LocalPlayer.Character ~=char or(abortFn and abortFn())
end
if cancelled()then return false end
local exitDest=Vector3.new(3864.69,6.74,-1926.21)
if name=="Exit" then
task.spawn(invoke,4,"requestEntrance",exitDest)
if Zone.waitArrive(zone,1.5,char)then return true end
if cancelled()then return false end
end
local map=workspace:FindFirstChild("Map")
local spawns=map and map:FindFirstChild("TeleportSpawn")
local door=spawns and spawns:FindFirstChild(name)
if not door then
warn("[Crystal] ยังไม่พบประตู " .. name)
return false
end
local parts=Zone.doorParts(name)
local target=parts[1]
for _,p in ipairs(parts)do
if p:FindFirstChild("TouchInterest")then target=p break end
end
local doorPos
if target then
doorPos=target.Position
elseif door:IsA("Model")then
doorPos=door:GetPivot().Position
end
if not doorPos or doorPos.Magnitude<1 then
warn("[Crystal] ประตู " .. name .. " ยังไม่โหลด")
return false
end
local function arrived()
local r=getCharacterRoot()
return r ~=nil and LocalPlayer.Character==char and Zone.of(r.Position)==zone
end
local dest=name=="Entrance" and Vector3.new(61163.85,5.02,1819.79)or exitDest
local reached=tweenTo(runId,CFrame.new(doorPos+Vector3.new(0,5,0)),abortFn)
if arrived()then return Zone.waitArrive(zone,1,char)end
if not reached or cancelled()then return false end
task.spawn(invoke,4,"requestEntrance",dest)
return Zone.waitArrive(zone,4,char)
end
function Zone.use(runId,portal,zone,abortFn)
if portal.door then return Zone.useDoor(runId,portal.door,zone,abortFn)end
local char=LocalPlayer.Character
local function cancelled()
return not isAnyAutomationActive()or LocalPlayer.Character ~=char or(abortFn and abortFn())
end
if cancelled()then return false end
task.spawn(invoke,2,"requestEntrance",portal.dest)
if Zone.waitArrive(zone,0.8,char)then return true end
if cancelled()then return false end
pcall(function()LocalPlayer:RequestStreamAroundAsync(portal.at,2)end)
if not tweenTo(runId,CFrame.new(portal.at),abortFn)or cancelled()then return false end
task.spawn(invoke,4,"requestEntrance",portal.dest)
return Zone.waitArrive(zone,4,char)
end
function Zone.hold()
local r=getCharacterRoot()
if not r then return end
r.CFrame=CFrame.new(61163.85,5.02,1819.79)
Zone.lock,Zone.lockChar=r.CFrame,LocalPlayer.Character
end
RunService.Heartbeat:Connect(function()
local r=getCharacterRoot()
local char=LocalPlayer.Character
local now=r and Zone.of(r.Position)
if not Zone.lock and now=="underwater" and Zone.last=="surface" and Zone.lastChar==char and isAnyAutomationActive()then
Zone.hold()
end
Zone.last,Zone.lastChar=now,char
if not Zone.lock then return end
if not r or not isAnyAutomationActive()or LocalPlayer.Character ~=Zone.lockChar or Zone.of(r.Position)~="underwater" then
Zone.lock=nil
return
end
r.CFrame=Zone.lock
r.AssemblyLinearVelocity=Vector3.zero
if HoverBV then HoverBV.Velocity=Vector3.zero end
end)
function Zone.reset()
local old=LocalPlayer.Character
local hum=getHumanoid()
if not hum or hum.Health<=0 then return false end
warn("[Crystal] ออกจากใต้น้ำไม่ได้ -> รีเซ็ตตัวละคร")
hum.Health=0
local t0=os.clock()
while isAnyAutomationActive()and os.clock()- t0<15 do
local r=getCharacterRoot()
if LocalPlayer.Character ~=old and r and Zone.of(r.Position)~="underwater" then return true end
task.wait(0.3)
end
return false
end
function travelTo(runId,goalCF,abortFn,speedOverride)
local root=getCharacterRoot()
if not root then return false end
local from,to=Zone.of(root.Position),Zone.of(goalCF.Position)
if Zone.lock then
if to=="underwater" then
task.wait(0.2)
return false
end
Zone.lock=nil
end
if from ~=to then
if os.clock()<Zone.cooldown then
task.wait(0.2)
return false
end
if from ~="surface" then
local ok=Zone.use(runId,Zone.portals[from].leave,"surface",abortFn)
if not ok and from=="underwater" and isAnyAutomationActive()and not(abortFn and abortFn())then
ok=Zone.reset()
end
if not ok then
Zone.cooldown=os.clock()+2
return false
end
end
if to ~="surface" then
if not Zone.use(runId,Zone.portals[to].enter,to,abortFn)then
Zone.cooldown=os.clock()+2
return false
end
if to=="underwater" then
Zone.hold()
if TeleportActive and TeleportMode=="island" and not(FarmEnabled or BossFarmEnabled or AutoSecondSeaEnabled)then
TeleportActive=false
stopTween()
return true
end
return false
end
end
end
if to=="underwater" and TeleportActive and TeleportMode=="island" and not(FarmEnabled or BossFarmEnabled or AutoSecondSeaEnabled)then
TeleportActive=false
stopTween()
return true
end
return tweenTo(runId,goalCF,abortFn,speedOverride)
end
function findNearestMob(mobName)
local root=getCharacterRoot()
local enemies=workspace:FindFirstChild("Enemies")
if not root or not enemies then return nil end
local best,bestDist=nil,math.huge
for _,mob in ipairs(enemies:GetChildren())do
if mob:IsA("Model")and isAlive(mob)and(not mobName or sameMobName(mob.Name,mobName))then
local part=getHitPart(mob)
if part then
local d=(part.Position - root.Position).Magnitude
if d<bestDist then
bestDist=d
best=mob
end
end
end
end
return best
end
function findIceAdmiral()
local enemies=workspace:FindFirstChild("Enemies")
if enemies then
for _,m in ipairs(enemies:GetChildren())do
if m:IsA("Model")and string.find(string.lower(m.Name),"ice admiral",1,true)and isAlive(m)then
return m
end
end
end
return nil
end
function hasValidCombatTarget(target)
return target ~=nil and target.Parent ~=nil and isAlive(target)
end
function equipWeapon(target)
local activeTarget=target or AttackTarget
if not hasValidCombatTarget(activeTarget)then
return false
end
local myRoot,targetPart=getCharacterRoot(),getHitPart(activeTarget)
if not myRoot or not targetPart then return false end
local hoverDist=Vector3.new(FarmOffsetX,FarmHeightOffset,FarmOffsetZ).Magnitude
if(myRoot.Position - targetPart.Position).Magnitude>hoverDist+10 then return false end
local char=LocalPlayer.Character
local backpack=LocalPlayer:FindFirstChild("Backpack")
if not char or not backpack then return false end
local hum=char:FindFirstChildOfClass("Humanoid")
if not hum then return false end
local wanted=string.lower(SelectedToolTip)
for _,tool in ipairs(char:GetChildren())do
if tool:IsA("Tool")and string.lower(tostring(tool.ToolTip))==wanted then
return true
end
end
local now=os.clock()
if now - LastEquip<0.2 then return false end
LastEquip=now
for _,tool in ipairs(backpack:GetChildren())do
if tool:IsA("Tool")and string.lower(tostring(tool.ToolTip))==wanted then
hum:EquipTool(tool)
return true
end
end
return false
end
local PosMon=nil
local NameM=nil
local lastBringErr=0
local BringRange=math.huge
local FirstMobPos=nil
local Gathered=setmetatable({},{__mode="k"})
OrigCF=setmetatable({},{__mode="k"})
Blacklist=setmetatable({},{__mode="k"})
HitWatch=setmetatable({},{__mode="k"})
NoHitTimeout=4
BlacklistTime=10
function isEnemyMob(model)
if not model or not model:IsA("Model")then return false end
local enemies=workspace:FindFirstChild("Enemies")
if not enemies or model.Parent ~=enemies then return false end
if Players:GetPlayerFromCharacter(model)then return false end
return isAlive(model)
end
local AnchoredRoot=nil
function setAnchorRoot(hrp)
if AnchoredRoot and AnchoredRoot ~=hrp then AnchoredRoot.Anchored=false end
AnchoredRoot=hrp
if hrp then hrp.Anchored=true end
end
function clearPullState()
setAnchorRoot(nil)
table.clear(Gathered)
FirstMob=nil
FirstMobPos=nil
HoldCF=nil
end
lastSimRadiusAt=0
function ownsMob(mob)
if sethiddenproperty and os.clock()- lastSimRadiusAt>=0 then
lastSimRadiusAt=os.clock()
pcall(sethiddenproperty,LocalPlayer,"SimulationRadius",math.huge)
end
local hrp=mob:FindFirstChild("HumanoidRootPart")
if not hrp or not isnetworkowner then return nil end
local ok,owned=pcall(isnetworkowner,hrp)
if ok then return owned end
return nil
end
function canPull(mob)
return ownsMob(mob)~=false
end
function getAliveMobs(mobName)
local list={}
local enemies=workspace:FindFirstChild("Enemies")
if not enemies then return list end
for _,mob in ipairs(enemies:GetChildren())do
if isEnemyMob(mob)and sameMobName(mob.Name,mobName)and getHitPart(mob)
and not(Blacklist[mob] and Blacklist[mob]>os.clock())then
list[#list+1]=mob
learnSpawn(mobName,mob)
end
end
return list
end
function pickTarget(mobName)
local root=getCharacterRoot()
if not root then return nil,false end
local mobs=getAliveMobs(mobName)
local first=FirstMob
if not(first and isEnemyMob(first)and sameMobName(first.Name,mobName)and getHitPart(first)
and not(Blacklist[first] and Blacklist[first]>os.clock()))then
setAnchorRoot(nil)
FirstMob=nil
first=nil
local pool={}
for _,mob in ipairs(mobs)do
if Gathered[mob]then pool[#pool+1]=mob end
end
if #pool==0 then
clearPullState()
pool=mobs
end
local nearestDist=math.huge
for _,mob in ipairs(pool)do
local d=(getHitPart(mob).Position - root.Position).Magnitude
if d<nearestDist then
first,nearestDist=mob,d
end
end
if not first then return nil,false end
FirstMob=first
FirstMobPos=getHitPart(first).Position
local hrp=first:FindFirstChild("HumanoidRootPart")
if hrp then
OrigCF[first]=OrigCF[first] or hrp.CFrame
HoldCF=hrp.CFrame
setAnchorRoot(hrp)
end
end
Gathered[first]=Gathered[first] or os.clock()
for _,mob in ipairs(mobs)do
if mob ~=first then
if canPull(mob)then
Gathered[mob]=Gathered[mob] or os.clock()
else
Gathered[mob]=nil
end
end
end
return first,false
end
function BringMob(Pos)
if not Pos or not NameM then return end
if FirstMob and Gathered[FirstMob] and isEnemyMob(FirstMob)then
setAnchorRoot(FirstMob:FindFirstChild("HumanoidRootPart"))
end
for mob in pairs(Gathered)do
if mob ~=FirstMob and isEnemyMob(mob)and sameMobName(mob.Name,NameM)then
if not canPull(mob)then
if os.clock()- Gathered[mob]>5 then Gathered[mob]=nil end
continue
end
local hrp=mob:FindFirstChild("HumanoidRootPart")
if hrp and FirstMobPos and(hrp.Position - FirstMobPos).Magnitude<=BringRange then
hrp.CanCollide=false
OrigCF[mob]=OrigCF[mob] or hrp.CFrame
hrp.CFrame=Pos
end
end
end
end
function restoreMob(mob)
local hrp=mob:FindFirstChild("HumanoidRootPart")
if hrp then
if hrp==AnchoredRoot then setAnchorRoot(nil)end
hrp.Anchored=false
local cf=OrigCF[mob]
if cf then hrp.CFrame=cf end
end
OrigCF[mob]=nil
HitWatch[mob]=nil
Gathered[mob]=nil
Blacklist[mob]=os.clock()+BlacklistTime
if mob==FirstMob then
clearPullState()
end
end
function checkNoHit()
local root=getCharacterRoot()
if not root or not hasToolEquipped()then return end
local now=os.clock()
local watch={}
for mob in pairs(Gathered)do watch[mob]=true end
if FirstMob then watch[FirstMob]=true end
if AttackTarget then watch[AttackTarget]=true end
for mob in pairs(watch)do
local hum=isEnemyMob(mob)and mob:FindFirstChildOfClass("Humanoid")
local part=hum and getHitPart(mob)
if not part or(part.Position - root.Position).Magnitude>AttackRange then
HitWatch[mob]=nil
else
local w=HitWatch[mob]
if not w or hum.Health<w.hp then
HitWatch[mob]={hp=hum.Health,since=now}
elseif now - w.since>NoHitTimeout then
restoreMob(mob)
end
end
end
end
local CharAddedConn=LocalPlayer.CharacterAdded:Connect(function(char)
HoverBV=nil
IsTweening=false
if ActiveTween then
pcall(function()ActiveTween:Cancel()end)
ActiveTween=nil
end
AttackTarget=nil
NameM=nil
PosMon=nil
SecondSeaBusyKey=false
clearPullState()
rebuildCharParts(char)
LastEquip=0
char:WaitForChild("HumanoidRootPart",10)
task.wait(0.5)
if FarmEnabled or AutoSecondSeaEnabled or AutoThirdSeaEnabled or BossFarmEnabled then
setFlyHighlight(true)
end
end)
local bringLoopId=(env.CrystalBringLoop or 0)+1
env.CrystalBringLoop=bringLoopId
task.spawn(function()
while env.CrystalBringLoop==bringLoopId do
if FarmEnabled and BringMobEnabled and NameM then
local now=os.clock()
if now -(LastGatherAt or 0)>=0 then
LastGatherAt=now
pcall(function()
pickTarget(NameM)
local holder=FirstMob and Gathered[FirstMob] and isEnemyMob(FirstMob)
and FirstMob:FindFirstChild("HumanoidRootPart")
PosMon=holder and holder.CFrame or nil
end)
end
pcall(checkNoHit)
local okBring,errBring=pcall(BringMob,PosMon)
if not okBring and os.clock()- lastBringErr>8 then
lastBringErr=os.clock()
task.spawn(warn,"[Crystal] BringMob error: " .. tostring(errBring))
end
RunService.Heartbeat:Wait()
else
task.wait(0.1)
end
end
end)
function hasToolEquipped()
local char=LocalPlayer.Character
return char ~=nil and char:FindFirstChildOfClass("Tool")~=nil
end
function collectTargets(mobName,includeMobs)
local root=getCharacterRoot()
local enemies=workspace:FindFirstChild("Enemies")
if not root then return nil end
local origin=root.Position
local found={}
if enemies and includeMobs ~=false then
for _,mob in ipairs(enemies:GetChildren())do
if mob:IsA("Model")and(not mobName or sameMobName(mob.Name,mobName))and isAlive(mob)then
local part=getHitPart(mob)
if part then
local d=(part.Position - origin).Magnitude
if d<=AttackRange then
found[#found+1]={mob=mob,part=part,dist=d}
end
end
end
end
end
if FarmEnabled and AttackCfg.Players then
for _,plr in ipairs(Players:GetPlayers())do
local char=plr ~=LocalPlayer and plr.Character
if char and isAlive(char)and not char:FindFirstChildOfClass("ForceField")then
local part=getHitPart(char)
if part then
local d=(part.Position - origin).Magnitude
if d<=AttackRange then
found[#found+1]={mob=char,part=part,dist=d}
end
end
end
end
end
if #found==0 then return nil end
table.sort(found,function(a,b)return a.dist<b.dist end)
return found
end
local ComboIndex=0
MaxHitsPerCall=math.huge
function swing(targets)
if not targets then return false end
local valid={}
for _,t in ipairs(targets)do
if t.part and t.part:IsDescendantOf(workspace)and isAlive(t.mob)then
valid[#valid+1]=t
end
end
if #valid==0 then return false end
local sender=resolveHitSender()
ComboIndex=ComboIndex % 3+1
local ok=pcall(function()RegisterAttack:FireServer(0.5,ComboIndex)end)
for from=1,#valid,MaxHitsPerCall do
local primary=valid[from].part
local extra={}
for j=from+1,math.min(from+MaxHitsPerCall - 1,#valid)do
extra[#extra+1]={valid[j].mob,valid[j].part}
end
local sent=pcall(function()
if not(sender and pcall(sender,primary,extra))then
RegisterHit:FireServer(primary,extra,nil,HitToken)
end
end)
ok=ok or sent
end
return ok
end
function evenOutTargets(list)
if not list then return nil end
local top=0
for _,t in ipairs(list)do
local hum=t.mob:FindFirstChildOfClass("Humanoid")
if hum and not(Blacklist[t.mob] and Blacklist[t.mob]>os.clock())then
top=math.max(top,hum.Health/hum.MaxHealth)
end
end
local out={}
for _,t in ipairs(list)do
local hum=t.mob:FindFirstChildOfClass("Humanoid")
if hum and hum.Health/hum.MaxHealth>=top - 0.005 then out[#out+1]=t end
end
return out
end
function FastAttack()
local char=LocalPlayer.Character
local root=getCharacterRoot()
if not char or not root then return false end
if not char:FindFirstChildOfClass("Tool")then return false end
local okNet,enemiesFolder=pcall(function()
local netMod=ReplicatedStorage:WaitForChild("Modules",2):WaitForChild("Net",2)
if netMod ~=Net then return nil end
return workspace:FindFirstChild("Enemies")
end)
if not okNet or not enemiesFolder then return false end
local t=AttackTarget
local hasTarget=t ~=nil and t.Parent ~=nil and isAlive(t)
local targets=collectTargets(hasTarget and t.Name or nil,hasTarget)
if AttackCfg.Players then targets=evenOutTargets(targets)end
if not targets then return false end
local burst=AttackCfg.Fast and MultiAttack.Burst or 1
for _=1,burst do
swing(targets)
end
return true
end
local attackLoopId=(env.CrystalAttackLoop or 0)+1
env.CrystalAttackLoop=attackLoopId
task.spawn(function()
local lastWarn=0
while env.CrystalAttackLoop==attackLoopId do
local ok,err=pcall(function()
if FarmEnabled or BossFarmEnabled or AutoThirdSeaEnabled or(AutoSecondSeaEnabled and not SecondSeaBusyKey)then
local char=LocalPlayer.Character
local holdingKey=SecondSeaBusyKey or(char and char:FindFirstChild("Key")~=nil)
if not holdingKey then
local t=AttackTarget
local hasMob=(t and t.Parent and isAlive(t))
or(AutoSecondSeaEnabled and findIceAdmiral())
local arrived=true
if(FarmEnabled or BossFarmEnabled)and t and t.Parent then
local myRoot,part=getCharacterRoot(),getHitPart(t)
if myRoot and part then
local reach=Vector3.new(FarmOffsetX,FarmHeightOffset,FarmOffsetZ).Magnitude+20
arrived=(myRoot.Position - part.Position).Magnitude<=reach
end
end
if hasMob and arrived and(not FarmEnabled or hasActiveQuest())then
equipWeapon(AttackTarget)
FastAttack()
end
end
end
end)
if not ok and os.clock()- lastWarn>5 then
lastWarn=os.clock()
warn("[Crystal] attack loop error:",err)
end
task.wait(AttackCfg.Fast and(AttackCfg.DelayMs/1000)or 0.5)
end
end)
function tryTravelToExpectedSea(myRun)
if SeaIsFallback then return false end
local expectedSea=getExpectedSeaForLevel()
if expectedSea==Sea then return false end
local now=os.clock()
if now - LastSeaTravelAttempt<SeaTravelCooldown then
return true
end
LastSeaTravelAttempt=now
local remoteArg=SeaTravelRemote[expectedSea]
if not remoteArg then return false end
if expectedSea>=3 then
AutoSecondSeaEnabled=false
end
local lv=getPlayerLevel()
warn(("[Crystal] Lv %d ไม่ตรงกับ Sea %d -> วาปไป Sea %d"):format(lv,Sea,expectedSea))
AttackTarget=nil
NameM=nil
PosMon=nil
clearPullState()
stopTween()
task.spawn(function()
invoke(5,remoteArg)
end)
local t0=os.clock()
while FarmEnabled and myRun==FarmRun and os.clock()- t0<8 do
if SeaByPlace[game.PlaceId]==expectedSea then
break
end
task.wait(0.5)
end
return true
end
function farmLoopInner(myRun)
while FarmEnabled and myRun==FarmRun do
if tryTravelToExpectedSea(myRun)then
task.wait(1)
continue
end
local quest=getQuestForLevel()
FarmMobName=quest and quest.MobName or nil
NameM=FarmMobName
if LastPullMobName ~=NameM then
LastPullMobName=NameM
clearPullState()
end
local root=getCharacterRoot()
local hum=getHumanoid()
if root and hum and hum.Health>0 and quest then
setNoclip(true)
ensureHoverVelocity(root)
local questKey=quest.QuestName .. ":" .. tostring(quest.QuestId)
local active=hasActiveQuest()
if ActiveQuestKey and ActiveQuestKey ~=questKey and active then
invoke(3,"AbandonQuest")
ActiveQuestKey=nil
invalidateQuestCache()
task.wait(0.4)
active=hasActiveQuest(true)
end
if active and quest.QuestName ~="MarineQuest3" and(QuestMismatchCount[questKey] or 0)<2 and os.clock()- LastMismatchCheck>1
and(ActiveQuestKey ~=questKey or os.clock()- LastQuestAttempt>5)then
LastMismatchCheck=os.clock()
if not questTextMatches(quest)then
QuestMismatchCount[questKey]=(QuestMismatchCount[questKey] or 0)+1
invoke(3,"AbandonQuest")
ActiveQuestKey=nil
invalidateQuestCache()
task.wait(0.4)
active=hasActiveQuest(true)
end
end
if not active then
AttackTarget=nil
PosMon=nil
ActiveQuestKey=nil
local goal=getQuestNpcDirectGoal(quest)
if goal then
while FarmEnabled and myRun==FarmRun and not hasActiveQuest()do
local rNow=getCharacterRoot()
if not rNow then break end
local distToGoal=(rNow.Position - goal).Magnitude
if distToGoal>3 then
travelTo(myRun,CFrame.new(goal),function()
return not FarmEnabled or myRun ~=FarmRun or hasActiveQuest()
end)
else
ensureHoverVelocity(rNow)
rNow.AssemblyLinearVelocity=Vector3.zero
break
end
task.wait(0.1)
end
local r2=getCharacterRoot()
local atGoal=r2 and(r2.Position - goal).Magnitude<=30
if atGoal and not QuestIslandSince[questKey] then
QuestIslandSince[questKey]=os.clock()
end
local islandTimeout=QuestIslandSince[questKey] and os.clock()- QuestIslandSince[questKey]>2
if FarmEnabled and myRun==FarmRun and(atGoal or islandTimeout)and(os.clock()- LastQuestAttempt)>QuestRetryDelay then
LastQuestAttempt=os.clock()
QuestNpcVisited[questKey]=true
invoke(3,"StartQuest",quest.QuestName,quest.QuestId)
QuestIslandSince[questKey]=nil
ActiveQuestKey=questKey
invalidateQuestCache()
QuestStartFails+=1
if QuestStartFails>=3 and not QuestDetectBroken then
QuestDetectBroken=true
warn("[Crystal] ตรวจสถานะเควสจาก UI ไม่ได้ ใช้สถานะภายในแทน")
end
task.wait(0.15)
end
end
active=hasActiveQuest(true)
else
ActiveQuestKey=ActiveQuestKey or questKey
end
if FarmEnabled and myRun==FarmRun and not active then
AttackTarget=nil
PosMon=nil
end
if FarmEnabled and myRun==FarmRun and active then
local mob=pickTarget(quest.MobName)
local mobRoot=mob and getHitPart(mob)
if mob and mobRoot then
root=getCharacterRoot()
if root then
local hoverPos=mobRoot.Position+Vector3.new(FarmOffsetX,FarmHeightOffset,FarmOffsetZ)
local _,yaw,_=root.CFrame:ToEulerAnglesYXZ()
local hoverCF=CFrame.new(hoverPos)*CFrame.Angles(0,yaw,0)
local dist=(root.Position - hoverPos).Magnitude
AttackTarget=mob
LastMobSeen=LastMobSeen or{}
LastMobSeen[quest.MobName]={pos=mobRoot.Position,t=os.clock()}
local holder=FirstMob and Gathered[FirstMob] and isEnemyMob(FirstMob)
and FirstMob:FindFirstChild("HumanoidRootPart")
PosMon=holder and holder.CFrame or nil
equipWeapon(mob)
if dist>4 then
travelTo(myRun,hoverCF,function()
return not isAlive(mob)or(FirstMob ~=nil and FirstMob ~=mob)or not hasActiveQuest()
end)
elseif not IsTweening then
ensureHoverVelocity(root)
root.AssemblyLinearVelocity=Vector3.zero
root.AssemblyAngularVelocity=Vector3.zero
root.CFrame=hoverCF
updateHoverPosition(root)
end
end
else
AttackTarget=nil
PosMon=nil
local seen=LastMobSeen and LastMobSeen[quest.MobName]
local waitPos=getPatrolPos(quest.MobName)
if not waitPos then
if seen and os.clock()- seen.t<300 then
waitPos=seen.pos+Vector3.new(FarmOffsetX,FarmHeightOffset,FarmOffsetZ)
else
waitPos=getWaitPos(quest)
end
end
root=getCharacterRoot()
if waitPos and root then
if(root.Position - waitPos).Magnitude>8 then
local lastLook=0
travelTo(myRun,CFrame.new(waitPos),function()
local t=os.clock()
if t - lastLook<0.2 then return false end
lastLook=t
return #getAliveMobs(quest.MobName)>0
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
if myRun==FarmRun then
FarmMobName=nil
AttackTarget=nil
NameM=nil
PosMon=nil
clearPullState()
if not AutoSecondSeaEnabled then
setFlyHighlight(false)
stopTween()
end
end
end
function farmLoop(myRun)
local lastWarn=0
while FarmEnabled and myRun==FarmRun do
local ok,err=pcall(farmLoopInner,myRun)
if ok then return end
if os.clock()- lastWarn>5 then
lastWarn=os.clock()
warn("[Crystal] farm error (รีสตาร์ทอัตโนมัติ):",err)
end
IsTweening=false
if ActiveTween then
pcall(function()ActiveTween:Cancel()end)
ActiveTween=nil
end
task.wait(0.5)
end
end
local DetectiveFallbackPos=Vector3.new(4850.5,7.2,716.8)
local IceAdmiralFallbackPos=Vector3.new(1347.0,38.0,-1325.0)
local IceDoorCFrame=CFrame.new(
1288.73328,35.8959961,-1361.06274,
-0.70963943,0,-0.704565167,
0,1,0,
0.704565167,0,-0.70963943
)
function getIceDoor()
local map=workspace:FindFirstChild("Map")
local ice=map and map:FindFirstChild("Ice")
if not ice then return nil end
return ice:FindFirstChild("Door")or ice:FindFirstChildWhichIsA("BasePart",true)
end
function isDoorOpen(door)
if not door or not door.Parent then return true end
if door:IsA("BasePart")then
return(not door.CanCollide)or door.Transparency>=0.85
end
for _,d in ipairs(door:GetDescendants())do
if d:IsA("BasePart")and d.CanCollide and d.Transparency<0.85 then
return false
end
end
return true
end
function findKeyTool()
local char=LocalPlayer.Character
local backpack=LocalPlayer:FindFirstChild("Backpack")
for _,container in ipairs({char,backpack})do
if container then
for _,item in ipairs(container:GetChildren())do
if item:IsA("Tool")and(item.Name=="Key" or string.find(string.lower(item.Name),"key",1,true))then
return item
end
end
end
end
return nil
end
function equipKey()
local hum=getHumanoid()
local char=LocalPlayer.Character
local keyTool=findKeyTool()
if not hum or not char or not keyTool then return false end
if keyTool.Parent ~=char then
pcall(function()hum:EquipTool(keyTool)end)
end
return true
end
function isSecondSeaQuestCompleted(force)
if Sea ~=1 then
SecondSeaDone=true
return true
end
if SecondSeaDone and not force then
return true
end
local now=os.clock()
if not force and now - LastProgressCheck<5 then
return CachedProgress==2 or CachedProgress==true
end
LastProgressCheck=now
local ok,res=invoke(4,"DressrosaQuestProgress","Detective")
if ok then
CachedProgress=res
if res==2 or res==true or(type(res)=="string" and(string.lower(res)=="done" or string.lower(res)=="completed"))then
SecondSeaDone=true
return true
end
end
return false
end
function travelToDetective(runId)
local detPos=DetectiveFallbackPos
local root=getCharacterRoot()
if root and(root.Position - detPos).Magnitude>10 then
travelTo(runId,CFrame.new(detPos+Vector3.new(0,3,0)),function()
return not AutoSecondSeaEnabled or runId ~=AutoSecondSeaRun or isSecondSeaQuestCompleted(false)
end)
end
end
function unlockIceDoorWithKey(runId)
local keyTool=findKeyTool()
local door=getIceDoor()
if not keyTool and isDoorOpen(door)then
return true
end
SecondSeaBusyKey=true
local tStart=os.clock()
local lastReEquip=0
local unlocked=false
while AutoSecondSeaEnabled and runId==AutoSecondSeaRun and os.clock()- tStart<45 do
if isSecondSeaQuestCompleted(false)then
unlocked=true
break
end
door=getIceDoor()
keyTool=findKeyTool()
if isDoorOpen(door)and not keyTool then
unlocked=true
break
end
local root=getCharacterRoot()
if root then
if(root.Position - IceDoorCFrame.Position).Magnitude>5 then
if keyTool then
equipKey()
end
travelTo(runId,IceDoorCFrame,function()
local d=getIceDoor()
return not AutoSecondSeaEnabled or runId ~=AutoSecondSeaRun or(isDoorOpen(d)and not findKeyTool())
end)
else
ensureHoverVelocity(root)
root.AssemblyLinearVelocity=Vector3.zero
root.CFrame=IceDoorCFrame
updateHoverPosition(root)
if keyTool and os.clock()- lastReEquip>=3 then
lastReEquip=os.clock()
local hum=getHumanoid()
if hum then
pcall(function()hum:UnequipTools()end)
task.wait(0.25)
keyTool=findKeyTool()
if keyTool then
pcall(function()hum:EquipTool(keyTool)end)
end
end
end
end
end
if isDoorOpen(door)and os.clock()- tStart>1.5 then
unlocked=true
break
end
task.wait(0.2)
end
SecondSeaBusyKey=false
return unlocked or isDoorOpen(getIceDoor())
end
function doSecondSeaQuest(runId)
if Sea ~=1 or getPlayerLevel()<700 then return end
if isSecondSeaQuestCompleted(false)then return end
SecondSeaBusyKey=false
local progress=CachedProgress
if progress==nil then
local ok,res=invoke(4,"DressrosaQuestProgress","Detective")
if ok then
progress=res
CachedProgress=res
end
end
if progress==2 then
SecondSeaDone=true
return
end
if progress ~=1 then
travelToDetective(runId)
if not AutoSecondSeaEnabled or runId ~=AutoSecondSeaRun then return end
invoke(4,"DressrosaQuestProgress","Detective")
task.wait(0.6)
end
if isSecondSeaQuestCompleted(false)then return end
if findKeyTool()or not isDoorOpen(getIceDoor())then
unlockIceDoorWithKey(runId)
task.wait(0.4)
end
if not AutoSecondSeaEnabled or runId ~=AutoSecondSeaRun or isSecondSeaQuestCompleted(false)then return end
local tStart=os.clock()
local defeatedBoss=false
while AutoSecondSeaEnabled and runId==AutoSecondSeaRun and os.clock()- tStart<180 do
local boss=findIceAdmiral()
local root=getCharacterRoot()
if not boss then
AttackTarget=nil
local waitCF=CFrame.new(IceAdmiralFallbackPos+Vector3.new(0,FarmHeightOffset,0))
if root and(root.Position - waitCF.Position).Magnitude>16 then
travelTo(runId,waitCF,function()
return not AutoSecondSeaEnabled or runId ~=AutoSecondSeaRun or findIceAdmiral()~=nil
end)
else
ensureHoverVelocity(root)
end
task.wait(1)
if defeatedBoss or(os.clock()- tStart>25 and not findIceAdmiral())then
break
end
else
local part=getHitPart(boss)
if part and root then
local hoverCF=CFrame.new(part.Position+Vector3.new(FarmOffsetX,FarmHeightOffset,FarmOffsetZ))
if(root.Position - hoverCF.Position).Magnitude>6 then
travelTo(runId,hoverCF,function()
return not AutoSecondSeaEnabled or runId ~=AutoSecondSeaRun or not isAlive(boss)
end)
else
ensureHoverVelocity(root)
root.CFrame=hoverCF
updateHoverPosition(root)
end
AttackTarget=boss
equipWeapon(boss)
local targets=collectTargets("Ice Admiral",true)
if targets then
swing(targets)
else
pcall(function()
RegisterAttack:FireServer(0.5,1)
RegisterHit:FireServer(part,{},nil,HitToken)
end)
end
local hum=boss:FindFirstChildOfClass("Humanoid")
if not hum or hum.Health<=0 then
defeatedBoss=true
end
end
task.wait(AttackCfg.Fast and(AttackCfg.DelayMs/1000)or 0.35)
end
end
AttackTarget=nil
if not AutoSecondSeaEnabled or runId ~=AutoSecondSeaRun then return end
travelToDetective(runId)
if not AutoSecondSeaEnabled or runId ~=AutoSecondSeaRun then return end
invoke(4,"DressrosaQuestProgress","Detective")
SecondSeaDone=true
task.wait(0.8)
invoke(5,"TravelDressrosa")
end
Logic.AutoHaki=function(v)
AutoHakiEnabled=v
AutoHakiRun+=1
local myRun=AutoHakiRun
if not v then return end
task.spawn(function()
while AutoHakiEnabled and myRun==AutoHakiRun do
local char=LocalPlayer.Character
if char and char:FindFirstChild("HumanoidRootPart")and not char:FindFirstChild("HasBuso")then
invoke(3,"Buso")
end
task.wait(1)
end
end)
end
Logic.FarmToggle=function(v)
FarmEnabled=v
FarmRun+=1
local myRun=FarmRun
if not v then
FarmMobName=nil
AttackTarget=nil
NameM=nil
PosMon=nil
clearPullState()
if not AutoSecondSeaEnabled then
setFlyHighlight(false)
stopTween()
end
return
end
QuestNpcVisited={}
QuestIslandSince={}
QuestMismatchCount={}
setFlyHighlight(true)
task.spawn(function()
tryTravelToExpectedSea(myRun)
if FarmEnabled and myRun==FarmRun then
farmLoop(myRun)
end
end)
end
Logic.AutoSecondSea=function(v)
AutoSecondSeaEnabled=v
AutoSecondSeaRun+=1
local myRun=AutoSecondSeaRun
if not v then
AttackTarget=nil
SecondSeaBusyKey=false
if not FarmEnabled then
setFlyHighlight(false)
stopTween()
end
return
end
if isSecondSeaQuestCompleted(true)then
AutoSecondSeaEnabled=false
pcall(function()
CrystalUI:Notify({
Title="Auto Second Sea",
Content="ทำเควสไปโลก 2 เสร็จแล้ว ข้ามการทำงาน",
Duration=3,
Type="info",
})
end)
return
end
setFlyHighlight(true)
task.spawn(function()
while AutoSecondSeaEnabled and myRun==AutoSecondSeaRun do
if isSecondSeaQuestCompleted(false)then
AutoSecondSeaEnabled=false
break
end
if Sea==1 and getPlayerLevel()>=700 then
pcall(doSecondSeaQuest,myRun)
end
task.wait(3)
end
end)
end
local StatBlock={}
Logic.AutoStats=function(v)
AutoStatsEnabled=v
AutoStatsRun+=1
local myRun=AutoStatsRun
if not v then return end
task.spawn(function()
while AutoStatsEnabled and myRun==AutoStatsRun do
local points=getStatPoints()
if points>0 then
local list={}
for _,name in ipairs(SelectedStats)do
local arg=StatMap[name] or name
local blockedUntil=StatBlock[arg]
if not blockedUntil or os.clock()>=blockedUntil then
local lv=getStatLevel(arg)
if not lv or lv<MaxStat then
list[#list+1]={
arg=arg,
level=lv,
room=lv and(MaxStat - lv)or math.huge,
}
end
end
end
if #list>0 then
local per=math.floor(points/#list)
local remainder=points % #list
for i,s in ipairs(list)do
if not AutoStatsEnabled or myRun ~=AutoStatsRun then break end
local amount=math.min(per+(i<=remainder and 1 or 0),s.room)
if amount>0 then
invoke(3,"AddPoint",s.arg,amount)
task.wait(0.15)
local after=getStatLevel(s.arg)
if s.level and after and after<=s.level then
StatBlock[s.arg]=os.clock()+30
end
end
end
if getStatPoints()>=points then
for _,s in ipairs(list)do
if not s.level then
StatBlock[s.arg]=os.clock()+30
end
end
end
end
end
task.wait(0.5)
end
end)
end
local StyleInfo={
["Dark Step"]={"Black Leg",{"Dark Step Teacher"}},
["Electro"]={"Electro",{"Mad Scientist"}},
["Water Kung Fu"]={"Fishman Karate",{"Water Kung Fu Teacher","Water Kung-fu Teacher"}},
["Dragon Breath"]={"Dragon Claw",{"Sabi"}},
["Superhuman"]={"Superhuman",{"Martial Arts Master"}},
["Death Step"]={"Death Step",{"Phoeyu, the Reformed","Phoeyu the Reformed"}},
["Sharkman Karate"]={"Sharkman Karate",{"Sharkman Teacher","Daigrock, the Sharkman"}},
["Electric Claw"]={"Electric Claw",{"Previous Hero"}},
["Dragon Talon"]={"Dragon Talon",{"Uzoth"}},
["Godhuman"]={"Godhuman",{"Ancient Monk"}},
["Sanguine Art"]={"Sanguine Art",{"Shafi"}},
}
local BuyingStyle=false
Logic.BuyStyle=function(title,buy,check)
local function notify(text,kind)
pcall(function()
CrystalUI:Notify({Title=title,Content=text,Duration=5,Type=kind or "info"})
end)
end
if BuyingStyle then return notify("กำลังซื้ออยู่ รอสักครู่")end
BuyingStyle=true
local ok,err=pcall(function()
local tool,teachers=StyleInfo[title][1],StyleInfo[title][2]
local function owned()
local bag=LocalPlayer:FindFirstChildOfClass("Backpack")
local char=LocalPlayer.Character
return(bag and bag:FindFirstChild(tool))or(char and char:FindFirstChild(tool))
end
local lastReply="ไม่มีคำตอบ"
local function tryBuy()
if check then invoke(5,table.unpack(check))end
local finished,result=invoke(5,table.unpack(buy))
if finished then lastReply=tostring(result)end
local t0=os.clock()
while not owned()and os.clock()- t0<2 do task.wait(0.1)end
return owned()~=nil
end
if owned()then return notify("มีหมัดนี้อยู่แล้ว")end
local npc,pos
for _,n in ipairs(teachers)do
pos=getNpcPosByName(n)
if pos then npc=n break end
end
if not npc then
return notify("ไม่พบครูสอนในทะเลนี้: " .. table.concat(teachers," / "),"error")
end
if FarmEnabled or BossFarmEnabled or AutoSecondSeaEnabled then
return notify("ปิดออโต้ฟาร์มก่อน แล้วกดซื้ออีกครั้ง","error")
end
notify("กำลังบินไปหา " .. npc)
SelectedNpc=npc
Logic.TeleportGo("npc",true)
local run,arrived=TeleportRun,false
local t0=os.clock()
while TeleportActive and TeleportRun==run and os.clock()- t0<180 do
local root=getCharacterRoot()
pos=getNpcPosByName(npc)or pos
if root and(root.Position - pos).Magnitude<=10 then arrived=true break end
if Zone.lock and Zone.of(pos)=="underwater" then Zone.lock=nil end
task.wait(0.2)
end
if TeleportRun ~=run then return end
local bought=arrived and tryBuy()
Logic.TeleportGo("npc",false)
if bought then
notify("ซื้อสำเร็จ","success")
elseif not arrived then
notify("บินไปไม่ถึงครูสอน","error")
else
notify("ซื้อไม่ได้: เช็กเงิน / Frag / Mastery / เควส (เกมตอบ: " .. lastReply .. ")","error")
end
end)
BuyingStyle=false
if not ok then warn("[Crystal] BuyStyle: " .. tostring(err))end
end
Logic.BuyHaki=function(title,arg)
task.spawn(function()
local replied=invoke(5,"BuyHaki",arg)
CrystalUI:Notify({
Title="Shop",
Content=replied and("ส่งคำสั่งซื้อ " .. title .. " แล้ว")or "เซิร์ฟเวอร์ไม่ตอบกลับ",
Duration=3,
Type=replied and "success" or "error",
})
end)
end
StatusStart=os.time()
StatusCards={}
StatusRemote={Elite="N/A",Cake="N/A",PullLever=false}
function makeCard(title)
local obj
for _,kind in ipairs({"Paragraph","Label"})do
local ok,res=pcall(function()
return StatusTab[kind](StatusTab,{Title=title,Desc="..."})
end)
if ok and res then obj=res break end
end
StatusCards[title]={obj=obj}
end
function setCard(title,value)
local c=StatusCards[title]
if not c or not c.obj or c.last==value then return end
c.last=value
for _,m in ipairs({"SetDesc","SetContent","Set","SetText"})do
local okf,fn=pcall(function()return c.obj[m] end)
if okf and type(fn)=="function" and pcall(fn,c.obj,value)then return end
end
end
StatusTab:Section({Title="Server Stats"})
for _,t in ipairs({"Place Id","Session Time","Server Age"})do makeCard(t)end
StatusTab:Section({Title="Local Stats"})
for _,t in ipairs({"Elite Progress","Ken Level","Cake Prince","Mystic Island","Moon Status",
"Prehistoric Island","Spy Status","Awakened Bosses","Race Tier","Pull Lever"})do makeCard(t)end
function fmtSession(sec)
return("%d Minute(s), %d Second(s)"):format(sec//60,sec % 60)
end
function fmtAge(sec)
return("%d Hr(s), %d Min(s), %d Sec(s)"):format(sec//3600,(sec % 3600)//60,sec % 60)
end
function statusMoon()
local lighting=game:GetService("Lighting")
local sky=lighting:FindFirstChildOfClass("Sky")
local id=sky and tostring(sky.MoonTextureId):match("%d+")or "?"
local phase=(id=="9709149431")and "8/8" or("?/8 (id " .. id .. ")")
local t=lighting.ClockTime
return("Phase : %s | Clock %02d:%02d"):format(phase,math.floor(t)% 24,math.floor((t % 1)*60))
end
function statusRace()
local data=LocalPlayer:FindFirstChild("Data")
local race=data and data:FindFirstChild("Race")
if not race then return "N/A" end
return tostring(race.Value)..(race:FindFirstChild("Evolved")and " V2+" or " V1")
end
function statusKen()
local v=LocalPlayer:FindFirstChild("VisionRadius")
return v and tostring(v.Value)or "N/A"
end
function statusIsland(names)
if Sea ~=3 then return "N/A" end
local map=workspace:FindFirstChild("Map")
for _,n in ipairs(names)do
if map and map:FindFirstChild(n)then return "Spawned" end
end
return "Not spawned"
end
function pollStatusRemotes()
if Sea ~=3 then
StatusRemote.Elite,StatusRemote.Cake,StatusRemote.PullLever="N/A","N/A",false
return
end
local ok,res=invoke(3,"EliteHunter","Progress")
if ok and res ~=nil then StatusRemote.Elite=tostring(res)end
ok,res=invoke(3,"CakePrinceSpawner")
if ok and res ~=nil then StatusRemote.Cake=tostring(res)end
ok,res=invoke(3,"CheckTempleDoor")
if ok then StatusRemote.PullLever=res==true end
end
local statusLoopId=(env.CrystalStatusLoop or 0)+1
env.CrystalStatusLoop=statusLoopId
task.spawn(function()
local lastPoll=-math.huge
while env.CrystalStatusLoop==statusLoopId do
pcall(function()
if os.clock()- lastPoll>=10 then
lastPoll=os.clock()
task.spawn(pcall,pollStatusRemotes)
end
setCard("Place Id",tostring(game.PlaceId))
setCard("Session Time",fmtSession(os.time()- StatusStart))
setCard("Server Age",fmtAge(math.floor(workspace.DistributedGameTime)))
setCard("Elite Progress",StatusRemote.Elite)
setCard("Ken Level",statusKen())
setCard("Cake Prince",StatusRemote.Cake)
setCard("Mystic Island",statusIsland({"MysticIsland","Mystic Island"}))
setCard("Moon Status",statusMoon())
setCard("Prehistoric Island",statusIsland({"PrehistoricIsland","Prehistoric Island"}))
setCard("Spy Status","N/A")
setCard("Awakened Bosses","Not supported")
setCard("Race Tier",statusRace())
setCard("Pull Lever",StatusRemote.PullLever and "✓" or "✗")
end)
task.wait(1)
end
end)
BossSeaId=({[2753915549]=1,[4442272183]=2,[7449423635]=3})[game.PlaceId] or Sea
BossSeaList={
[1]={
{"Gorilla King","The Gorilla King"},{"Bobby"},{"The Saw","Saw"},{"Yeti"},
{"Mob Leader"},{"Vice Admiral"},{"Saber Expert"},{"Warden"},{"Chief Warden"},
{"Swan"},{"Magma General","Magma Admiral"},{"Fishman Lord"},
{"Sky Warlord","Wysper"},{"Lightning God","Thunder God"},{"Cyborg"},
},
[2]={
{"Diamond"},{"Jeremy"},{"Fajita"},{"Don Swan"},{"Smoke Admiral"},
{"Awakened Ice Admiral","Ice Admiral"},{"Tide Keeper"},{"Cursed Captain"},{"Darkbeard"},
},
[3]={
{"Stone"},{"Island Empress"},{"Kilo Admiral"},{"Captain Elephant"},
{"Beautiful Pirate"},{"Cake Queen"},{"Longma"},
},
}
BossNames={}
for _,entry in ipairs(BossSeaList[BossSeaId] or{})do BossNames[#BossNames+1]=entry[1] end
SelectedBosses={}
function normBossName(n)
return(cleanMobName(n):lower():gsub("^the%s+",""):gsub("%s*%[.-%]",""))
end
function bossEntryFor(mobName)
local want=normBossName(mobName)
for _,entry in ipairs(BossSeaList[BossSeaId] or{})do
if SelectedBosses[entry[1]] then
for _,alias in ipairs(entry)do
if normBossName(alias)==want then return entry end
end
end
end
return nil
end
function findSelectedBoss()
local root=getCharacterRoot()
local enemies=workspace:FindFirstChild("Enemies")
if not root or not enemies then return nil end
local best,bestDist=nil,math.huge
for _,mob in ipairs(enemies:GetChildren())do
if isEnemyMob(mob)and bossEntryFor(mob.Name)then
local part=getHitPart(mob)
if part then
local d=(part.Position - root.Position).Magnitude
if d<bestDist then best,bestDist=mob,d end
end
end
end
return best
end
function bossLoop(myRun)
local lastNotice=0
while BossFarmEnabled and myRun==BossRun do
local ok,err=pcall(function()
if FarmEnabled then
if os.clock()- lastNotice>15 then
lastNotice=os.clock()
warn("[Crystal] Auto Farm Boss รออยู่ เพราะ auto farm (เลเวล) เปิดอยู่")
end
task.wait(0.5)
return
end
local boss=findSelectedBoss()
local root=getCharacterRoot()
local part=boss and getHitPart(boss)
if not(boss and part and root)then
AttackTarget=nil
if root then ensureHoverVelocity(root)end
task.wait(0.3)
return
end
AttackTarget=boss
NameM,PosMon=nil,nil
local hoverPos=part.Position+Vector3.new(FarmOffsetX,FarmHeightOffset,FarmOffsetZ)
local _,yaw,_=root.CFrame:ToEulerAnglesYXZ()
local hoverCF=CFrame.new(hoverPos)*CFrame.Angles(0,yaw,0)
if(root.Position - hoverPos).Magnitude>4 then
travelTo(myRun,hoverCF,function()
return not BossFarmEnabled or myRun ~=BossRun or FarmEnabled or not isAlive(boss)
end)
elseif not IsTweening then
ensureHoverVelocity(root)
root.AssemblyLinearVelocity=Vector3.zero
root.AssemblyAngularVelocity=Vector3.zero
root.CFrame=hoverCF
updateHoverPosition(root)
end
end)
if not ok then warn("[Crystal] boss loop error:",err)task.wait(1)end
RunService.Heartbeat:Wait()
end
if myRun==BossRun then
if not FarmEnabled then AttackTarget=nil end
if not FarmEnabled and not AutoSecondSeaEnabled then
setFlyHighlight(false)
stopTween()
end
end
end
Logic.BossFarm=function(v)
BossFarmEnabled=v
BossRun+=1
local myRun=BossRun
if not v then
if not FarmEnabled then AttackTarget=nil end
if not FarmEnabled and not AutoSecondSeaEnabled then
setFlyHighlight(false)
stopTween()
end
return
end
setFlyHighlight(true)
task.spawn(bossLoop,myRun)
end
function setBossSelection(list)
SelectedBosses={}
for _,name in ipairs(list)do
for _,valid in ipairs(BossNames)do
if valid==name then SelectedBosses[name]=true end
end
end
end
BossDropdown=nil
pcall(function()
Main:Section({Title="Boss (Sea " .. tostring(BossSeaId).. ")"})
BossDropdown=Main:Dropdown({
Title="Select Boss",
Values=BossNames,
Value={},
Multi=true,
Flag="SelectBoss",
Callback=function(v)setBossSelection(normalizeMultiSelection(v))end,
})
Main:Button({
Title="Select All",
Callback=function()
setBossSelection(BossNames)
pcall(function()BossDropdown:Set(BossNames)end)
CrystalUI:Notify({Title="Boss",Content="เลือกบอสทั้งหมด " .. #BossNames .. " ตัว",Duration=2,Type="success"})
end,
})
Main:Button({
Title="Unselect All",
Callback=function()
setBossSelection({})
pcall(function()BossDropdown:Set({})end)
CrystalUI:Notify({Title="Boss",Content="ยกเลิกการเลือกบอสทั้งหมดแล้ว",Duration=2,Type="success"})
end,
})
Main:Toggle({
Title="Auto Farm Boss",
Desc="ตีบอสที่เลือกตามโลกที่อยู่ (ปิด auto farm เลเวลก่อนใช้)",
Default=false,
Flag="AutoFarmBoss",
Callback=function(v)Logic.BossFarm(v)end,
})
end)
TeleportActive=false
TeleportRun=0
TeleportMode=nil
SelectedNpc,SelectedIsland=nil,nil
function listNpcNames()
local seen,list={},{}
for _,root in ipairs({workspace,ReplicatedStorage})do
local folder=root:FindFirstChild("NPCs")
for _,npc in ipairs(folder and folder:GetChildren()or{})do
if(npc:IsA("Model")or npc:IsA("BasePart"))and not seen[npc.Name] then
seen[npc.Name]=true
list[#list+1]=npc.Name
end
end
end
table.sort(list)
return list
end
function listIslandNames()
local seen,list={},{}
local origin=workspace:FindFirstChild("_WorldOrigin")
local locations=origin and origin:FindFirstChild("Locations")
for _,loc in ipairs(locations and locations:GetChildren()or{})do
if loc:IsA("BasePart")and not seen[loc.Name] then
seen[loc.Name]=true
list[#list+1]=loc.Name
end
end
table.sort(list)
return list
end
function getNpcPosByName(name)
for _,root in ipairs({workspace,ReplicatedStorage})do
local folder=root:FindFirstChild("NPCs")
local npc=folder and folder:FindFirstChild(name)
if npc and npc:IsA("Model")then return npc:GetPivot().Position end
if npc and npc:IsA("BasePart")then return npc.Position end
end
return nil
end
function getIslandPosByName(name)
local origin=workspace:FindFirstChild("_WorldOrigin")
local locations=origin and origin:FindFirstChild("Locations")
local loc=locations and locations:FindFirstChild(name)
if loc and loc:IsA("BasePart")then return loc.Position+Vector3.new(0,60,0)end
return nil
end
function teleportGoal()
if TeleportMode=="npc" and SelectedNpc then
local pos=getNpcPosByName(SelectedNpc)
if pos then
requestNpcStream(pos)
return pos+Vector3.new(0,4,0)
end
elseif TeleportMode=="island" and SelectedIsland then
return getIslandPosByName(SelectedIsland)
end
return nil
end
function teleportLoop(myRun)
local lastWarn=0
while TeleportActive and myRun==TeleportRun do
pcall(function()
if FarmEnabled or BossFarmEnabled then
if os.clock()- lastWarn>15 then
lastWarn=os.clock()
warn("[Crystal] Teleport รออยู่ เพราะ auto farm / farm boss เปิดอยู่")
end
task.wait(0.5)
return
end
local goal,root=teleportGoal(),getCharacterRoot()
if not goal or not root then
if os.clock()- lastWarn>5 then
lastWarn=os.clock()
warn("[Crystal] Teleport: ยังไม่พบจุดหมายที่เลือก")
end
task.wait(0.5)
return
end
if(root.Position - goal).Magnitude>6 then
travelTo(myRun,CFrame.new(goal),function()
return not TeleportActive or myRun ~=TeleportRun or FarmEnabled or BossFarmEnabled
end)
else
ensureHoverVelocity(root)
end
end)
RunService.Heartbeat:Wait()
end
if myRun==TeleportRun and not(FarmEnabled or BossFarmEnabled or AutoSecondSeaEnabled)then
stopTween()
end
end
Logic.TeleportGo=function(mode,v)
TeleportRun+=1
local myRun=TeleportRun
if not v then
if TeleportMode==mode then
TeleportActive=false
if not(FarmEnabled or BossFarmEnabled or AutoSecondSeaEnabled)then stopTween()end
end
return
end
TeleportMode=mode
TeleportActive=true
task.spawn(teleportLoop,myRun)
end
function notifyTele(text,kind)
pcall(function()
CrystalUI:Notify({Title="Teleport",Content=text,Duration=3,Type=kind or "info"})
end)
end
HopBusy=false
HopBlacklist={}
HopMaxPlayers=12
HopDiag=""
HopTotal=0
function callTimeout(timeout,fn,...)
local args=table.pack(...)
local done,ok,res=false,false,nil
task.spawn(function()
ok,res=pcall(fn,table.unpack(args,1,args.n))
done=true
end)
local t0=os.clock()
while not done and os.clock()- t0<timeout do task.wait(0.05)end
if not done then return false,"timeout" end
return ok,res
end
function findServerBrowser()
local b=ReplicatedStorage:FindFirstChild("__ServerBrowser")
if not b then b=ReplicatedStorage:WaitForChild("__ServerBrowser",3)end
if not b then b=ReplicatedStorage:FindFirstChild("__ServerBrowser",true)end
if b and b:IsA("RemoteFunction")then return b end
return nil
end
function collectHopServers(browser,strict)
local list,seen={},{}
local limit=strict and(HopMaxPlayers - 1)or HopMaxPlayers
local now=os.clock()
local sampled=false
HopTotal=0
HopDiag="ไม่ได้รับรายการเซิร์ฟ"
local pages,usedPage={},{}
for _=1,8 do
local pg=math.random(1,75)
if not usedPage[pg] then usedPage[pg]=true pages[#pages+1]=pg end
end
for pg=1,4 do
if not usedPage[pg] then usedPage[pg]=true pages[#pages+1]=pg end
end
local hardFails=0
for _,page in ipairs(pages)do
local ok,servers=callTimeout(8,function()return browser:InvokeServer(page)end)
if not ok or type(servers)~="table" then
hardFails+=1
HopDiag=("หน้า %d: ok=%s ได้ %s %s"):format(page,tostring(ok),type(servers),type(servers)=="string" and servers or "")
if hardFails>=3 then break end
else
for key,info in pairs(servers)do
HopTotal+=1
if not sampled then
sampled=true
local keys={}
if type(info)=="table" then
for k in pairs(info)do keys[#keys+1]=tostring(k)end
end
HopDiag=("ตัวอย่าง key=%s info=%s fields=%s"):format(tostring(key):sub(1,8),type(info),table.concat(keys,","))
end
local id=nil
if type(key)=="string" and #key>=16 then
id=key
elseif type(info)=="table" then
id=info.JobId or info.Id
end
if type(id)=="string" and id ~=game.JobId and not seen[id] then
seen[id]=true
local failedAt=HopBlacklist[id]
if not(failedAt and now - failedAt<120)then
local count=type(info)=="table" and tonumber(info.Count or info.Players or info.PlayerCount)or nil
if not count or count<limit then list[#list+1]=id end
end
end
end
end
if #list>=10 then break end
end
return list
end
function watchTeleport()
local TeleportService=game:GetService("TeleportService")
local w={state=nil}
w.c1=TeleportService.TeleportInitFailed:Connect(function(_,result,message)
w.state="failed"
end)
w.c2=LocalPlayer.OnTeleport:Connect(function(st)
if st==Enum.TeleportState.Failed then
w.state="failed"
elseif w.state ~="failed" then
w.state="started"
end
end)
function w.stop()
if w.c1 then w.c1:Disconnect()w.c1=nil end
if w.c2 then w.c2:Disconnect()w.c2=nil end
end
return w
end
function waitWatch(w,timeout)
local t0=os.clock()
while not w.state and os.clock()- t0<timeout do task.wait(0.1)end
if w.state=="started" then
local t1=os.clock()
while w.state=="started" and os.clock()- t1<3 do task.wait(0.1)end
end
return w.state
end
HopApiDiag=""
function httpGetBody(url)
local req=(syn and syn.request)or request or http_request or(http and http.request)or(fluxus and fluxus.request)
if req then
local ok,res=pcall(req,{Url=url,Method="GET"})
if ok and type(res)=="table" then
if res.Body and(res.StatusCode==200 or res.Success==true)then return res.Body end
HopApiDiag="HTTP " .. tostring(res.StatusCode or res.StatusMessage)
elseif not ok then
HopApiDiag=tostring(res)
end
end
local ok2,body=pcall(function()return game:HttpGet(url)end)
if ok2 and type(body)=="string" and #body>2 then return body end
return nil
end
function fetchApiServers()
local HttpService=game:GetService("HttpService")
local list,cursor={},nil
local order=math.random(1,2)==1 and "Asc" or "Desc"
local now=os.clock()
HopApiDiag="ไม่ได้ข้อมูลจาก API"
for _=1,3 do
local url=("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100"):format(game.PlaceId,order)
if cursor then url=url .. "&cursor=" .. cursor end
local body=httpGetBody(url)
if not body then break end
local ok,data=pcall(function()return HttpService:JSONDecode(body)end)
if not ok or type(data)~="table" or type(data.data)~="table" then
HopApiDiag="อ่าน JSON ไม่ได้"
break
end
for _,s in ipairs(data.data)do
if type(s)=="table" and type(s.id)=="string" and s.id ~=game.JobId then
local playing,maxP=tonumber(s.playing),tonumber(s.maxPlayers)
local failedAt=HopBlacklist[s.id]
if playing and maxP and playing<maxP and not(failedAt and now - failedAt<120)then
list[#list+1]=s.id
end
end
end
HopApiDiag=("API ได้ %d เซิร์ฟที่ว่าง"):format(#list)
cursor=data.nextPageCursor
if type(cursor)~="string" or #list>=20 then break end
end
return list
end
function tryDirectTeleport(id)
local TeleportService=game:GetService("TeleportService")
local w=watchTeleport()
local ok=pcall(function()TeleportService:TeleportToPlaceInstance(game.PlaceId,id,LocalPlayer)end)
local state=ok and waitWatch(w,8)or "failed"
w.stop()
return state=="started"
end
function tryBrowserTeleport(browser,id)
local w=watchTeleport()
local ok,res=callTimeout(12,function()return browser:InvokeServer("teleport",id)end)
local state="failed"
if ok and res ~=false then state=waitWatch(w,10)end
w.stop()
return state ~="failed"
end
function tryJob(browser,id)
if tryDirectTeleport(id)then return true end
if browser and tryBrowserTeleport(browser,id)then return true end
HopBlacklist[id]=os.clock()
return false
end
function browserHop()
local candidates,seen={},{}
local function addAll(ids)
for i=#ids,2,-1 do
local j=math.random(1,i)
ids[i],ids[j]=ids[j],ids[i]
end
for _,id in ipairs(ids)do
if not seen[id] then
seen[id]=true
candidates[#candidates+1]=id
end
end
end
local pa,apiList=pcall(fetchApiServers)
if pa and type(apiList)=="table" then addAll(apiList)end
local browser=findServerBrowser()
if browser then
local pb,gameList=pcall(function()
local l=collectHopServers(browser,true)
if #l==0 then l=collectHopServers(browser,false)end
return l
end)
if pb and type(gameList)=="table" then addAll(gameList)end
end
if #candidates==0 then return false end
for i=1,math.min(#candidates,6)do
if tryJob(browser,candidates[i])then return true end
end
return false
end
function hopServer()
if HopBusy then return false end
HopBusy=true
local pok,ok=pcall(browserHop)
HopBusy=false
return pok and ok==true
end
function rejoinCurrent()
local id=game.JobId
if type(id)~="string" or id=="" then return false end
local browser=findServerBrowser()
if browser and tryBrowserTeleport(browser,id)then return true end
return tryDirectTeleport(id)
end
function rejoinServer()
if HopBusy then return end
HopBusy=true
local pok,ok=pcall(rejoinCurrent)
if not(pok and ok)then pcall(browserHop)end
HopBusy=false
end
function safeValues(list)
if type(list)~="table" or #list==0 then return{"-"}end
return list
end
function singleValue(v)
if type(v)=="table" then v=v[1] end
if type(v)=="string" and v ~="-" then return v end
return nil
end
pcall(function()
TeleportTab:Section({Title="NPC"})
TeleportTab:Dropdown({
Title="Select NPC",
Values=safeValues(listNpcNames()),
Flag="TeleportNpc",
Callback=function(v)SelectedNpc=singleValue(v)end,
})
TeleportTab:Toggle({
Title="Go To NPC",
Default=false,
Flag="GoToNpc",
Callback=function(v)Logic.TeleportGo("npc",v)end,
})
end)
pcall(function()
TeleportTab:Section({Title="Island"})
TeleportTab:Dropdown({
Title="Select Island",
Values=safeValues(listIslandNames()),
Flag="TeleportIsland",
Callback=function(v)SelectedIsland=singleValue(v)end,
})
TeleportTab:Toggle({
Title="Go To Island",
Default=false,
Flag="GoToIsland",
Callback=function(v)Logic.TeleportGo("island",v)end,
})
end)
local okServerUi,errServerUi=pcall(function()
TeleportTab:Section({Title="Sea"})
TeleportTab:Button({Title="Sea 1",Callback=function()task.spawn(invoke,5,"TravelMain")end})
TeleportTab:Button({Title="Sea 2",Callback=function()task.spawn(invoke,5,"TravelDressrosa")end})
TeleportTab:Button({Title="Sea 3",Callback=function()task.spawn(invoke,5,"TravelZou")end})
TeleportTab:Section({Title="Server"})
TeleportTab:Button({Title="Rejoin",Callback=function()task.spawn(rejoinServer)end})
TeleportTab:Button({Title="Hop Server",Callback=function()task.spawn(hopServer)end})
end)
if not okServerUi then warn("[Crystal] สร้างปุ่ม Server ไม่สำเร็จ:",errServerUi)end
AutoThirdSeaRun=AutoThirdSeaRun or 0
function thirdNotify(text)
if text==ThirdText and os.clock()-ThirdAt<15 then return end
ThirdText,ThirdAt=text,os.clock()
warn("[Crystal] Third Sea: "..text)
CrystalUI:Notify({Title="Auto Third Sea",Content=text,Duration=5})
end
function findThirdMob(name)
for _,folder in ipairs({workspace:FindFirstChild("Enemies"),ReplicatedStorage})do
for _,m in ipairs(folder and folder:GetChildren() or {})do
if m:IsA("Model")and string.find(m.Name,name,1,true)and isAlive(m)and getHitPart(m)then return m end
end
end
return nil
end
function thirdFight(run,name)
local mob=findThirdMob(name)
if not mob then return false end
thirdNotify("กำลังตี "..name)
while AutoThirdSeaEnabled and run==AutoThirdSeaRun and isAlive(mob)do
local root,part=getCharacterRoot(),getHitPart(mob)
if not root or not part then break end
AttackTarget=mob
local goal=part.Position+Vector3.new(FarmOffsetX,FarmHeightOffset,FarmOffsetZ)
if(root.Position-goal).Magnitude>6 then
travelTo(run,CFrame.new(goal),function()return not AutoThirdSeaEnabled or not isAlive(mob)end)
else
ensureHoverVelocity(root)
root.CFrame=CFrame.new(goal)
end
task.wait(0.1)
end
AttackTarget=nil
return true
end
function visitBartilo(run)
local goal=(findNpcPos({Npc="Bartilo"})or Vector3.new(-456.29,73.02,299.9))+Vector3.new(0,4,0)
travelTo(run,CFrame.new(goal),function()return not AutoThirdSeaEnabled end)
local root=getCharacterRoot()
if not root or(root.Position-goal).Magnitude>15 or not AutoThirdSeaEnabled then return false end
ensureHoverVelocity(root)
task.wait(1)
invoke(3,"BartiloQuestProgress","Bartilo")
return true
end
function touchPlates(run)
local map=workspace:FindFirstChild("Map")
local area=map and map:FindFirstChild("Dressrosa")
local folder=area and area:FindFirstChild("BartiloPlates")
if not folder then return thirdNotify("ไม่พบ BartiloPlates")end
for i=1,8 do
local plate=folder:FindFirstChild("Plate"..i)
if not plate then return thirdNotify("ไม่พบ Plate"..i)end
local pos=plate:GetPivot().Position+Vector3.new(0,6,0)
thirdNotify("บินไป Plate"..i)
travelTo(run,CFrame.new(pos),function()return not AutoThirdSeaEnabled end)
local root=getCharacterRoot()
if not AutoThirdSeaEnabled or run~=AutoThirdSeaRun or not root or(root.Position-pos).Magnitude>10 then return end
local touch=plate:FindFirstChild("TouchInterest",true)
local part=touch and touch.Parent or plate
if not part:IsA("BasePart")then return thirdNotify("Plate"..i.." ไม่มีชิ้นให้แตะ")end
ensureHoverVelocity(root)
task.wait(0.5) -- ค้างให้นิ่งก่อนค่อยยิง
if not firetouchinterest then return thirdNotify("ตัวรันไม่มี firetouchinterest")end
for _=1,3 do
if not AutoThirdSeaEnabled or run~=AutoThirdSeaRun then return end
for _,limb in ipairs(LocalPlayer.Character:GetChildren())do
if limb:IsA("BasePart")then
firetouchinterest(limb,part,0)
task.wait()
firetouchinterest(limb,part,1)
end
end
task.wait(0.3)
end
end
end
-- ผลสำหรับ Trevor: ราคา 1M ขึ้นไป แต่ห้ามใช้ระดับ Mythical (สีแดง)
local MythicFruits={"T-Rex","Mammoth","Dough","Shadow","Venom","Gas","Control","Spirit","Tiger","Leopard","Yeti","Kitsune","Dragon","Gravity"}
function isMythicFruit(name,rarity)
if (tonumber(rarity)or 0)>=4 then return true end
for _,m in ipairs(MythicFruits)do
if string.find(name,m,1,true)then return true end
end
return false
end
function backpackFruits()
local list={}
for _,c in ipairs({LocalPlayer.Character,LocalPlayer:FindFirstChild("Backpack")})do
for _,t in ipairs(c and c:GetChildren() or {})do
if t:IsA("Tool")and string.sub(t.Name,-6)==" Fruit" then list[#list+1]=t end
end
end
return list
end
FruitFallback={
{"Rocket",5000},
{"Spin",7500},
{"Blade",30000},
{"Spring",60000},
{"Bomb",80000},
{"Smoke",100000},
{"Spike",180000},
{"Flame",250000},
{"Ice",350000},
{"Sand",420000},
{"Dark",500000},
{"Eagle",550000},
{"Diamond",600000},
{"Light",650000},
{"Rubber",750000},
{"Ghost",940000},
{"Magma",960000},
{"Quake",1000000},
{"Buddha",1200000},
{"Love",1300000},
{"Creation",1400000},
{"Spider",1500000},
{"Sound",1700000},
{"Phoenix",1800000},
{"Portal",1900000},
{"Lightning",2100000},
{"Pain",2300000},
{"Blizzard",2400000},
{"Gravity",2500000},
{"Mammoth",2700000},
{"T-Rex",2700000},
{"Dough",2800000},
{"Shadow",2900000},
{"Venom",3000000},
{"Gas",3200000},
{"Control",3200000},
{"Spirit",3400000},
{"Tiger",5000000},
{"Yeti",5000000},
{"Kitsune",8000000},
{"Dragon",15000000},
}
-- ชื่อเก่า/ชื่อภายในที่เกมอาจใช้
FruitAlias={Blade={"Chop"},Eagle={"Falcon"},Creation={"Barrier"},Spider={"String"},Portal={"Door"},Lightning={"Rumble"},Pain={"Paw"},Tiger={"Leopard"}}
function getFruitList()
local ok,res=invoke(5,"GetFruits",false)
if ok and type(res)=="table" and next(res)~=nil then return res end
ok,res=invoke(5,"GetFruits")
if ok and type(res)=="table" and next(res)~=nil then return res end
if not FruitListWarned then
FruitListWarned=true
warn("[Crystal] GetFruits ไม่ตอบข้อมูล:",ok,res)
end
return nil
end
function fruitPrices()
local prices={}
for _,f in ipairs(FruitFallback)do
prices[f[1].."-"..f[1]]=f[2]
for _,a in ipairs(FruitAlias[f[1]]or {})do prices[a.."-"..a]=f[2]end
end
for _,f in pairs(getFruitList()or {})do
if type(f)=="table" and f.Name and tonumber(f.Price)then prices[f.Name]=tonumber(f.Price)end
end
return prices
end
function findTrevorTool(prices)
for _,t in ipairs(backpackFruits())do
local name=t:GetAttribute("OriginalName")
local price=name and prices[name]
if price and price>=1000000 and not isMythicFruit(name)then return t,name end
end
return nil
end
function rollFruit()
if os.clock()-(GachaAt or -math.huge)<600 then return false end
GachaAt=os.clock()
local rf=Net:FindFirstChild("RF/GachaNetworkRF")
if not rf then
thirdNotify("ไม่พบ GachaNetworkRF")
return false
end
thirdNotify("ไม่มีผล 1M+ กำลังสุ่มผล")
local ok,res=callTimeout(8,function()return rf:InvokeServer({Context="Purchase",BoxName="ZiolesGacha"})end)
warn("[Crystal] Gacha ->",ok,res)
task.wait(2)
return true
end
StoreTried=setmetatable({},{__mode="k"})
function storeFruits(prices,shouldStore)
for _,t in ipairs(backpackFruits())do
local name=t:GetAttribute("OriginalName")
if name and shouldStore(name,prices[name]or 0)and os.clock()-(StoreTried[t]or -math.huge)>30 then
StoreTried[t]=os.clock()
local ok,res=invoke(5,"StoreFruit",name,t)
warn("[Crystal] StoreFruit",name,"->",ok,res)
end
end
end
function giveTrevor(run)
local prices=fruitPrices()
if not prices then return thirdNotify("อ่านราคาผลไม่ได้")end
-- ผลที่ให้ Trevor ไม่ได้ (ถูกเกินไป/Mythical) เก็บเข้าคลังก่อน
storeFruits(prices,function(name,price)return price<1000000 or isMythicFruit(name)end)
for _,t in ipairs(backpackFruits())do
if isMythicFruit(t:GetAttribute("OriginalName")or t.Name)then
return thirdNotify("มีผล Mythical ในกระเป๋า เก็บเข้าคลังก่อน กันเสียผิดลูก")
end
end
local tool,name=findTrevorTool(prices)
if not tool then
local ok,inv=invoke(5,"getInventory")
if not ok or type(inv)~="table" then return thirdNotify("อ่านคลังผลไม่ได้")end
local pick,best=nil,math.huge
for _,item in pairs(inv)do
if type(item)=="table" and item.Type=="Blox Fruit" and item.Name then
local price=prices[item.Name]or tonumber(item.Value)
if price and price>=1000000 and price<best and not isMythicFruit(item.Name,item.Rarity)then
pick,best=item.Name,price
end
end
end
if not pick then
-- ไม่มีในกระเป๋า: สุ่มก่อน ถ้ายังสุ่มไม่ได้ค่อยบินเก็บ
if rollFruit()then return end
thirdNotify("บินหาผลในแมพ")
collectWorldFruit(prices,run,function()return not AutoThirdSeaEnabled or run~=AutoThirdSeaRun end,1000000)
return
end
if not AutoThirdSeaEnabled or run~=AutoThirdSeaRun then return end
thirdNotify("หยิบผล "..pick.." จากคลัง")
invoke(5,"LoadFruit",pick)
task.wait(1.5)
tool,name=findTrevorTool(prices)
if not tool then return thirdNotify("หยิบผลออกมาไม่สำเร็จ")end
end
local hum=getHumanoid()
if not hum or not AutoThirdSeaEnabled or run~=AutoThirdSeaRun then return end
hum:EquipTool(tool)
task.wait(0.5)
thirdNotify("ให้ผล "..name.." แก่ Trevor")
for _,step in ipairs({"1","2","3"})do
if not AutoThirdSeaEnabled or run~=AutoThirdSeaRun then return end
local _,res=invoke(5,"TalkTrevor",step)
warn("[Crystal] TalkTrevor",step,"->",res)
task.wait(0.5)
end
end
function thirdStep(run)
if FarmEnabled or BossFarmEnabled or AutoSecondSeaEnabled then return thirdNotify("ปิด auto farm / boss / second sea ก่อน")end
if Sea==3 then return thirdNotify("อยู่ Sea 3 แล้ว")end
if Sea~=2 then return thirdNotify("ต้องอยู่ Sea 2")end
if getPlayerLevel()<1500 then return thirdNotify("ต้องเลเวล 1500 ขึ้นไป")end
if thirdFight(run,"rip_indra")then return end
local _,z=invoke(5,"ZQuestProgress","Check")
if z==1 then
thirdNotify("กำลังไป Sea 3")
invoke(5,"TravelZou")
return
end
if z==0 then
if not thirdFight(run,"rip_indra")then
thirdNotify("เริ่มสู้ rip_indra")
invoke(5,"ZQuestProgress","Begin")
end
return
end
local _,b=invoke(5,"BartiloQuestProgress","Bartilo")
if b==0 then
local active=hasActiveQuest(true)
local text=readQuestWindowText()
if not(active and text and string.find(text,"swan pirate",1,true)and string.find(text,"50",1,true))and os.clock()-(BartiloAt or 0)>20 then
thirdNotify("บินไปรับเควสที่ Bartilo")
if not visitBartilo(run)then return end
if active then invoke(3,"AbandonQuest")end
invoke(3,"StartQuest","BartiloQuest",1)
invalidateQuestCache()
BartiloAt=os.clock()
return
end
if not thirdFight(run,"Swan Pirate")then
local pos=getPatrolPos("Swan Pirate")
if pos then travelTo(run,CFrame.new(pos),function()return not AutoThirdSeaEnabled or findThirdMob("Swan Pirate")~=nil end)end
end
elseif b==1 then
if BartiloSeen~=1 then
thirdNotify("กลับไปส่งเควส รับเควส Jeremy")
if visitBartilo(run)then BartiloSeen=1 end
return
end
if not thirdFight(run,"Jeremy")then
thirdNotify("รอบอส Jeremy เกิด")
local pos=getPatrolPos("Jeremy")
if pos then travelTo(run,CFrame.new(pos),function()return not AutoThirdSeaEnabled or findThirdMob("Jeremy")~=nil end)end
end
elseif b==2 then
if BartiloSeen~=2 then
thirdNotify("กลับไปส่งเควส Jeremy")
if visitBartilo(run)then BartiloSeen=2 end
return
end
local goal=Vector3.new(-1836,11,1714)
local root=getCharacterRoot()
if root and(root.Position-goal).Magnitude>8 then
travelTo(run,CFrame.new(goal),function()return not AutoThirdSeaEnabled end)
else
touchPlates(run)
if not AutoThirdSeaEnabled or run~=AutoThirdSeaRun then return end
task.wait(2)
local _,after=invoke(5,"BartiloQuestProgress","Bartilo")
if after==2 then
thirdNotify("ช่วยนักโทษแล้ว กลับไปส่งเควส")
visitBartilo(run)
end
end
elseif b==3 then
local _,u=invoke(5,"GetUnlockables")
if type(u)=="table" and not u.FlamingoAccess then
return giveTrevor(run)
end
if os.clock()-(IndraAt or 0)>20 then
IndraAt=os.clock()
local _,res=invoke(5,"ZQuestProgress","Begin")
warn("[Crystal] ZQuestProgress Begin ->",res,"| Check ->",z)
task.wait(3)
if findThirdMob("rip_indra")then return end
end
if not thirdFight(run,"Don Swan")then
thirdNotify("รอบอส Don Swan เกิด")
end
else
thirdNotify("เช็กสถานะ Bartilo ไม่ได้")
end
end
Logic.AutoThirdSea=function(v)
AutoThirdSeaEnabled=v
AutoThirdSeaRun+=1
BartiloSeen,BartiloAt,IndraAt=nil,nil,nil
local run=AutoThirdSeaRun
if not v then
AttackTarget=nil
if not isAnyAutomationActive()then stopTween()end
return
end
setFlyHighlight(true)
task.spawn(function()
while AutoThirdSeaEnabled and run==AutoThirdSeaRun do
local ok,err=pcall(thirdStep,run)
if not ok then warn("[Crystal] third sea error:",err)end
task.wait(1)
end
end)
end
-- บินเก็บผลในแมพ
AutoFruitEnabled=false
local AutoFruitRun=0
local FruitSkip=setmetatable({},{__mode="k"})
local function fruitPriceByName(prices,name)
local base=string.match(name,"^(.-) Fruit$")
if not base or base=="" then return nil end
for key,price in pairs(prices)do
if string.sub(key,1,#base+1)==base.."-" then return price end
end
return nil
end
local function findWorldFruit(prices,minPrice)
local root=getCharacterRoot()
if not root then return nil end
local best,bestDist=nil,math.huge
for _,obj in ipairs(workspace:GetChildren())do
if (obj:IsA("Tool")or obj:IsA("Model"))and string.find(obj.Name,"Fruit",1,true)
and not(FruitSkip[obj]and FruitSkip[obj]>os.clock())then
local handle=obj:FindFirstChild("Handle")
if handle and handle:IsA("BasePart")then
local price=fruitPriceByName(prices,obj.Name)
if not price or price>=minPrice then
local d=(handle.Position-root.Position).Magnitude
if d<bestDist then best,bestDist=obj,d end
end
end
end
end
return best
end
function collectWorldFruit(prices,runId,stopFn,minPrice)
local fruit=findWorldFruit(prices,minPrice)
local handle=fruit and fruit:FindFirstChild("Handle")
if not handle then return false end
local function gone()
return stopFn()or fruit.Parent~=workspace
end
travelTo(runId,CFrame.new(handle.Position),gone)
local root=getCharacterRoot()
if gone()or not root or(root.Position-handle.Position).Magnitude>10 then return false end
root.CFrame=handle.CFrame
if firetouchinterest then
firetouchinterest(root,handle,0)
task.wait()
firetouchinterest(root,handle,1)
end
task.wait(1)
if fruit.Parent==workspace then FruitSkip[fruit]=os.clock()+30 end
return true
end
Logic.AutoFruit=function(v)
AutoFruitEnabled=v
AutoFruitRun+=1
local run=AutoFruitRun
if not v then
if not isAnyAutomationActive()then stopTween()end
return
end
task.spawn(function()
local prices
local function stopped()return not AutoFruitEnabled or run~=AutoFruitRun end
while not stopped()do
local ok,err=pcall(function()
if FarmEnabled or BossFarmEnabled or AutoSecondSeaEnabled or AutoThirdSeaEnabled then return end
prices=prices or fruitPrices()
if not prices then return end
collectWorldFruit(prices,run,stopped,0)
end)
if not ok then warn("[Crystal] auto fruit error:",err)end
task.wait(1)
end
end)
end
local FruitTab=Window:Tab({Title="Fruit",Icon="shopping-cart"})
FruitTab:Section({Title="Fruit"})
FruitTab:Toggle({
Title="Auto Collect Fruit",
Desc="บินเก็บทุกผลในแมพ",
Default=false,
Flag="AutoCollectFruit",
Callback=function(v)Logic.AutoFruit(v)end,
})
AutoStoreEnabled=false
AutoStoreRun=0
Logic.AutoStore=function(v)
AutoStoreEnabled=v
AutoStoreRun+=1
local run=AutoStoreRun
if not v then return end
task.spawn(function()
while AutoStoreEnabled and run==AutoStoreRun do
local ok,err=pcall(function()
-- ระหว่าง Auto Third Sea ไม่เก็บ กันแย่งผลที่กำลังจะให้ Trevor
if not AutoThirdSeaEnabled then storeFruits({},function()return true end)end
end)
if not ok then warn("[Crystal] auto store error:",err)end
task.wait(1)
end
end)
end
FruitTab:Toggle({
Title="Auto Store",
Desc="เก็บผลในกระเป๋าเข้าคลังอัตโนมัติ",
Default=false,
Flag="AutoStoreFruit",
Callback=function(v)Logic.AutoStore(v)end,
})
-- ซื้อผลจากร้านเมื่อมีผลที่เลือกเข้าสต็อก
SnipeSelected={}
AutoSnipeEnabled=false
AutoSnipeRun=0
function snipeFruitNames()
local list={}
for _,f in ipairs(FruitFallback)do list[#list+1]=f[1] end
return list
end
function isSnipeTarget(name)
for display in pairs(SnipeSelected)do
local keys={display}
for _,a in ipairs(FruitAlias[display]or {})do keys[#keys+1]=a end
for _,k in ipairs(keys)do
if string.sub(name,1,#k+1)==k.."-" or string.find(name,": "..k,1,true)then return true end
end
end
return false
end
Logic.AutoSnipe=function(v)
AutoSnipeEnabled=v
AutoSnipeRun+=1
local run=AutoSnipeRun
if not v then return end
task.spawn(function()
local function active()return AutoSnipeEnabled and run==AutoSnipeRun end
while active()do
local bought=false
local ok,err=pcall(function()
local stock=getFruitList()
if not stock or not active()then return end
for _,f in pairs(stock)do
if type(f)=="table" and f.OnSale and f.Name and isSnipeTarget(f.Name)then
local replied,res=invoke(5,"PurchaseRawFruit",f.Name)
warn("[Crystal] PurchaseRawFruit",f.Name,"->",replied,res)
-- ซื้อได้ครั้งเดียวต่อการเปิด กันซื้อทับผลเดิมซ้ำ
if replied and res~=false and res~=nil then
bought=true
CrystalUI:Notify({Title="Auto Snipe",Content="ส่งคำสั่งซื้อ "..f.Name.." แล้ว หยุด snipe (ปิดแล้วเปิดใหม่ถ้าจะซื้ออีก)",Duration=8})
return
end
end
end
end)
if not ok then warn("[Crystal] auto snipe error:",err)end
if bought then
AutoSnipeEnabled=false
break
end
local t0=os.clock()
while active()and os.clock()-t0<30 do task.wait(0.5)end
end
end)
end
FruitTab:Section({Title="Snipe"})
FruitTab:Dropdown({
Title="Select Snipe",
Values=snipeFruitNames(),
Value={},
Multi=true,
Flag="SnipeFruit",
Callback=function(v)
SnipeSelected={}
for _,name in ipairs(normalizeMultiSelection(v))do SnipeSelected[name]=true end
end,
})
FruitTab:Toggle({
Title="Auto Snipe",
Desc="ซื้อเมื่อผลที่เลือกเข้าสต็อก (ผลที่ซื้ออาจแทนผลที่ใช้อยู่)",
Default=false,
Flag="AutoSnipeFruit",
Callback=function(v)Logic.AutoSnipe(v)end,
})
-- การ์ดสรุป toggle ที่เปิดอยู่
StatusTab:Section({Title="Active Toggles"})
makeCard("Toggles")
local toggleLoopId=env.CrystalStatusLoop
task.spawn(function()
while env.CrystalStatusLoop==toggleLoopId do
pcall(function()
local on={}
local function add(state,name)if state then on[#on+1]="✓ "..name end end
add(FarmEnabled,"auto farm ("..FarmCfg.Mode..")")
add(BossFarmEnabled,"Auto Farm Boss")
add(BringMobEnabled,"Bring Mob")
add(AttackCfg.Fast,"Fast Attack")
add(AttackCfg.Players,"Attack Players")
add(AutoHakiEnabled,"Auto Use Aura Haki")
add(FxConn~=nil,"Disable Fx")
add(AutoSecondSeaEnabled,"Auto Second Sea")
add(AutoThirdSeaEnabled,"Auto Third Sea")
add(AutoStatsEnabled,"Auto Stats")
add(TeleportActive and TeleportMode=="npc","Go To NPC")
add(TeleportActive and TeleportMode=="island","Go To Island")
add(AutoFruitEnabled,"Auto Collect Fruit")
add(AutoStoreEnabled,"Auto Store")
add(AutoSnipeEnabled,"Auto Snipe")
setCard("Toggles",#on>0 and table.concat(on,"\n")or "ยังไม่ได้เปิดอะไร")
end)
task.wait(0.5)
end
end)
for name,a in pairs(Pending)do
local fn=Logic[name]
if fn then pcall(fn,table.unpack(a,1,a.n))end
end
table.clear(Pending)
local Stopped=false
function StopAll()
if Stopped then return end
Stopped=true
AutoFruitEnabled=false
AutoStoreEnabled=false
AutoSnipeEnabled=false
FarmEnabled=false
FarmRun+=1
BossFarmEnabled=false
BossRun+=1
TeleportActive=false
TeleportRun=(TeleportRun or 0)+1
AutoSecondSeaEnabled=false
AutoSecondSeaRun+=1
AutoThirdSeaEnabled=false
AutoThirdSeaRun+=1
AutoStatsEnabled=false
AutoStatsRun+=1
AutoHakiEnabled=false
AutoHakiRun+=1
BringMobEnabled=false
SecondSeaBusyKey=false
AttackTarget=nil
NameM=nil
PosMon=nil
clearPullState()
env.CrystalAttackLoop=(env.CrystalAttackLoop or 0)+1
env.CrystalBringLoop=(env.CrystalBringLoop or 0)+1
env.CrystalStatusLoop=(env.CrystalStatusLoop or 0)+1
if AntiAfkConn then AntiAfkConn:Disconnect()AntiAfkConn=nil end
pcall(setFlyHighlight,false)
pcall(stopTween)
pcall(setNoclip,false)
pcall(setDisableFx,false)
if CharAddedConn then CharAddedConn:Disconnect()end
if PartAddedConn then
PartAddedConn:Disconnect()
PartAddedConn=nil
end
end
pcall(function()
local origDestroy=Window.Destroy
if type(origDestroy)=="function" then
Window.Destroy=function(self,...)
StopAll()
return origDestroy(self,...)
end
end
end)
env.CrystalHubCleanup=function()
StopAll()
pcall(function()Window:Destroy()end)
end
function watchGui(g)
g.Destroying:Connect(StopAll)
g.AncestryChanged:Connect(function(_,newParent)
if newParent==nil then StopAll()end
end)
end
task.spawn(function()
local best,bestCount,foundAt=nil,0,nil
for _=1,24 do
task.wait(0.5)
if Stopped then return end
for _,parent in ipairs(guiParents())do
local ok,kids=pcall(function()return parent:GetChildren()end)
if ok then
for _,g in ipairs(kids)do
if g:IsA("ScreenGui")and not GuiBefore[g] then
pcall(function()
local descendants=g:GetDescendants()
local ours=false
for _,d in ipairs(descendants)do
if d:IsA("TextLabel")and string.find(d.Text,"Crystal Hub",1,true)then
ours=true
break
end
end
if ours and #descendants>bestCount then
best,bestCount=g,#descendants
foundAt=foundAt or os.clock()
end
end)
end
end
end
end
if foundAt and os.clock()- foundAt>=2 then break end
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
Title="Crystal Hub",
Content=("Loaded | Sea %d | %d quests"):format(Sea,#QuestList),
Duration=4,
Type="success",
})
