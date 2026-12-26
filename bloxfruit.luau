local L = {}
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
L.env=getgenv()
if type(L.env.CrystalHubCleanup)=="function" then
	pcall(L.env.CrystalHubCleanup)
	L.env.CrystalHubCleanup=nil
	task.wait(0.3)
end
function logOnly(info)
end
function guiParents()
	local list={}
	pcall(function()if gethui then list[#list+1]=gethui()end end)
	pcall(function()list[#list+1]=game:GetService("CoreGui")end)
	pcall(function()list[#list+1]=game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")end)
	return list
end
L.GuiBefore={}
for _,parent in ipairs(guiParents())do
	pcall(function()
		for _,g in ipairs(parent:GetChildren())do L.GuiBefore[g]=true end
	end)
end
L.Kaitun=L.env.Script_Mode=="Kaitun" or L.env.Mode=="Kaitun"
L.okUI,L.CrystalUI=pcall(function()
	if L.Kaitun then
		-- UI จำลอง: ทุกเมธอดไม่สร้างอะไรบนหน้าจอ
		local stub
		stub=setmetatable({},{__index=function()return function()return stub end end})
		return stub
	end
	return loadstring(game:HttpGet("https://raw.githubusercontent.com/CrystalHub001/scripts/main/CrystalUI.luau"))()
end)
if not L.okUI or type(L.CrystalUI)~="table" then
	return
end
pcall(function()L.CrystalUI:SetFont("Fredoka")end)
ShopPrice={
	["Geppo"]={10000,0},["Soru"]={100000,0},["Aura Haki"]={25000,0},
	["Dark Step"]={150000,0},["Electro"]={500000,0},["Water Kung Fu"]={750000,0},["Dragon Breath"]={0,1500},
	["Superhuman"]={3000000,0},["Death Step"]={2500000,5000},["Sharkman Karate"]={2500000,5000},
	["Electric Claw"]={3000000,5000},["Dragon Talon"]={3000000,5000},["Godhuman"]={5000000,5000},["Sanguine Art"]={5000000,5000},
	["Slingshot"]={5000,0},["Musket"]={8000,0},["Flintlock"]={10500,0},["Refined Slingshot"]={30000,0},
	["Dual Flintlock"]={65000,0},["Cannon"]={100000,0},["Kabucha"]={0,1500},
	["Observation Haki"]={750000,0},["Cutlass"]={1000,0},["Katana"]={1000,0},["Dual Katana"]={12000,0},
	["Iron Mace"]={25000,0},["Triple Katana"]={60000,0},["Pipe"]={100000,0},["Dual-Headed Blade"]={400000,0},
	["Soul Cane"]={750000,0},["Bisento"]={1200000,0},["Legendary Sword"]={2000000,0},
	["Black Cape"]={50000,0},["Swordsman Hat"]={150000,0},["Tomoe Ring"]={500000,0},
	["Race Reroll"]={0,3000},["Reset Stats"]={0,2500},["Cyborg Race"]={0,2500},
}
L.shortAt={}
function notEnoughMoney(name,auto)
	local price=ShopPrice[name]
	local data=game:GetService("Players").LocalPlayer:FindFirstChild("Data")
	if not price or not data then return false end
	local lack={}
	for i,key in ipairs({"Beli","Fragments"})do
		local v=data:FindFirstChild(key)
		local have=v and tonumber(v.Value)
		if have and have<price[i]then lack[#lack+1]=key.." ขาด "..(price[i]-have)end
	end
	if #lack==0 then return false end
	if not auto or os.clock()-(L.shortAt[name]or -math.huge)>=60 then
		L.shortAt[name]=os.clock()

	end
	return true
end
function isLockedFruit(name)
	local cfg=L.Kaitun and _G.OneClickSettings
	if not cfg or type(name)~="string" then return false end
	name=name:gsub(" Fruit$","")
	for _,id in ipairs(cfg.LockFruits or{})do
		local half=id:sub(1,(#id-1)/2)
		if name==id or name==half then return true end
	end
	return false
end
L.Options={
	autoconfig="Bloxfruit", -- ชื่อ config ที่ออโต้เซฟ&โหลด (เว้นว่าง = ปิด)
	Title="Crystal Hub",
	Author="Premium",
	Icon="103653520682670",
	Folder="CrystalHub",
	Theme="Purple",
	Size=UDim2.fromOffset(560,340),
	Columns=2,
	ToggleKey=Enum.KeyCode.RightShift,
	InfoKey=Enum.KeyCode.RightControl,
	KeepPill=true,
	Loading=true,
	Sound=true,
	ConfirmClose=true,
}
L.Window=L.CrystalUI:CreateWindow(L.Options)
-- Config: เก็บทุกปุ่ม/ค่าที่สร้างในแท็บ
CfgSaved={}
do
	local makeTab=L.Window.Tab
	L.Window.Tab=function(self,...)
		local tab=makeTab(self,...)
		for _,kind in ipairs({"Toggle","Slider","Dropdown","Input","Keybind","Colorpicker","ColorPicker"})do
			local make=tab[kind]
			if type(make)=="function"then
				tab[kind]=function(t,opt,...)
					local obj=make(t,opt,...)
					local key=type(opt)=="table"and(opt.Flag or opt.Title)
					if key and obj then CfgSaved[key]=obj end
					return obj
				end
			end
		end
		return tab
	end
end
L.FlySpeed=200
L.StatusTab=L.Window:Tab({Title="Status",Icon="chart-bar"})
L.FarmSettings=L.Window:Tab({Title="Farm Settings",Icon="settings"})
L.FarmSettings:Section({Title="Weapon"})
L.Main=L.Window:Tab({Title="Main",Icon="house"})
L.Main:Section({Title="Farming"})
MultiTab=L.Window:Tab({Title="Multi Farm",Icon="swords"})
L.QuestTab=L.Window:Tab({Title="Quest",Icon="scroll"})
L.QuestTab:Section({Title="Sea Progression"})
ItemsTab=L.Window:Tab({Title="Items",Icon="package"})
L.ShopTab=L.Window:Tab({Title="Shop",Icon="shopping-cart"})
L.ShopTab:Section({Title="Ability"})
L.TeleportTab=L.Window:Tab({Title="Teleport",Icon="map-pin"})
PvpTab=L.Window:Tab({Title="PvP",Icon="swords"})
PvpTab:Section({Title="Bounty"})
BountyEnabled,BountyRun=false,0
BountySkills={"Z"}
BountySkillIndex,BountySkillAt,BountySwingAt=0,0,0
DungeonTab=L.Window:Tab({Title="Raid",Icon="swords"})
DungeonTab:Section({Title="Raid"})
RaidChip="Flame"
RaidBuyEnabled,KillAuraEnabled,RaidEnabled=false,false,false
RaidBuyRun,KillAuraRun,RaidRun=0,0,0
L.SelectedToolTip="Melee"
L.LastEquip=0
L.FarmHeightOffset=30
L.FarmOffsetX=0
L.FarmOffsetZ=0
L.BringMobEnabled=true
L.AutoSecondSeaEnabled=false
L.AutoSecondSeaRun=0
L.FarmCfg={
	Mode="Level",
}
L.AttackCfg={
	Fast=true,
	DelayMs=30,
	Players=false,
}
L.SelectedStats={"Melee"}
L.Logic={}
L.Pending={}
function fire(name,...)
	local fn=L.Logic[name]
	if fn then return fn(...)end
	L.Pending[name]=table.pack(...)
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
EventWant={}
MultiTab:Section({Title="Main World2"})
AutoFactoryEnabled,AutoFactoryRun=false,0
FactoryBusy,FactoryThread,FactoryActive=false,nil,false
MultiTab:Toggle({
	Title="Auto Farm Factory",
	Default=false,
	Flag="AutoFactory",
	Callback=function(v)if fire then fire("AutoFactory",v)end end,
})
MultiTab:Section({Title="Darkbeard"})
MultiTab:Toggle({Title="Auto Farm Darkbeard",Default=false,Flag="DarkFarm",Callback=function(v)EventWant.DarkFarm=v or nil end})
MultiTab:Toggle({Title="Find Chest Farm Darkbeard",Default=false,Flag="DarkChest",Callback=function(v)EventWant.DarkChest=v or nil end})
MultiTab:Toggle({Title="Hop Farm Darkbeard",Default=false,Flag="DarkHop",Callback=function(v)EventWant.DarkHop=v or nil end})
MultiTab:Section({Title="Main World3"})
MultiTab:Toggle({Title="Auto Castle Raid",Default=false,Flag="CastleRaid",Callback=function(v)EventWant.CastleRaid=v or nil end})
MultiTab:Section({Title="Elite Quest"})
MultiTab:Toggle({Title="Auto Farm Elite Hunter",Default=false,Flag="EliteFarm",Callback=function(v)EventWant.EliteFarm=v or nil end})
MultiTab:Toggle({Title="Hop Farm Elite Hunter",Default=false,Flag="EliteHop",Callback=function(v)EventWant.EliteHop=v or nil end})
MultiTab:Toggle({Title="Stop Hop While Have God's Chalice",Default=false,Flag="StopChalice",Callback=function(v)EventWant.StopChalice=v or nil end})
MultiTab:Section({Title="Stats"})
MultiTab:Dropdown({
	Title="Select Stats",
	Values={"Melee","Defense","Sword","Gun","Blox Fruit"},
	Value={"Melee"},
	Multi=true,
	Flag="SelectStat",
	Callback=function(v)L.SelectedStats=normalizeMultiSelection(v)end,
})
MultiTab:Toggle({
	Title="Auto Stats",
	Default=false,
	Flag="AutoStats",
	Callback=function(v)fire("AutoStats",v)end,
})
MultiTab:Section({Title="Soul Reaper"})
MultiTab:Toggle({Title="Auto Farm Soul Reaper",Default=false,Flag="ReaperFarm",Callback=function(v)EventWant.ReaperFarm=v or nil end})
MultiTab:Toggle({Title="Auto Spawn Soul Reaper",Default=false,Flag="ReaperSpawn",Callback=function(v)EventWant.ReaperSpawn=v or nil end})
MultiTab:Toggle({Title="Hop Farm Soul Reaper",Default=false,Flag="ReaperHop",Callback=function(v)EventWant.ReaperHop=v or nil end})
ItemsTab:Section({Title="Auto Get Sword"})
SwordWant={}
SwordList={
	{"Shark Anchor",3,{"Anchored Terrorshark"},"โลก 3 · ตี Terrorshark"},
	{"Cursed Dual Katana",3,{"Cursed Skeleton Boss"},"โลก 3 · ตีบอส เควสทำเอง"},
	{"True Triple Katana",2,nil,"โลก 2 · ซื้อจากคนขายดาบ"},
	{"Hallow Scythe",3,{"Soul Reaper"},"โลก 3 · ตี Soul Reaper"},
	{"Spikey Trident",3,{"Cake Prince","Dough King"},"โลก 3 · ตี Cake Prince / Dough King"},
	{"Tushita",3,{"Longma"},"โลก 3 · ตี Longma"},
	{"Yama",3,nil,"โลก 3 · Elite Hunter 30 ครั้ง"},
	{"Buddy Sword",3,{"Cake Queen"},"โลก 3 · ตี Cake Queen"},
	{"Gravity Blade",2,{"Fajita","Orbitus"},"โลก 2 · ตี Orbitus"},
}
for _,sw in ipairs(SwordList)do
	ItemsTab:Toggle({Title="Auto Get "..sw[1],Default=false,
		Flag="AutoSword"..(sw[1]:gsub(" ","")),
		Callback=function(v)SwordWant[sw[1]]=v or nil end})
end
ItemsTab:Toggle({Title="Hop Find Sword Boss",Default=false,Flag="SwordHop",
	Callback=function(v)SwordHop=v end})
ItemsTab:Section({Title="Auto Get Melee"})
StyleWant={}
StyleList={"Superhuman","Death Step","Sharkman Karate","Electric Claw","Dragon Talon","Godhuman","Sanguine Art"}
for _,name in ipairs(StyleList)do
	ItemsTab:Toggle({
		Title="Auto Get "..name,
		Default=false,
		Flag="AutoGet"..(name:gsub(" ","")),
		Callback=function(v)StyleWant[name]=v StyleKick=(StyleKick or 0)+1 end,
	})
end
ItemsTab:Section({Title="Rengoku"})
ItemsTab:Toggle({
	Title="Auto Rengoku",
	Default=false,
	Flag="AutoRengoku",
	Callback=function(v)fire("AutoRengoku",v)end,
})
ItemsTab:Section({Title="Mastery"})
MasteryType="Blox Fruit"
MasteryHealth=30
MasteryEnabled=false
L.FarmSettings:Dropdown({
	Title="Select Weapon",
	Values={"Melee","Sword","Blox Fruit","Gun"},
	Value="Melee",
	Flag="SelectWeapon",
	Callback=function(v)
		L.SelectedToolTip=v
		L.LastEquip=0
	end,
})
L.FarmSettings:Section({Title="Movement"})
L.FarmSettings:Slider({
	Title="Fly Speed",
	Min=50,
	Max=500,
	Default=L.FlySpeed,
	Increment=10,
	Flag="TweenSpeed",
	Callback=function(v)
		L.FlySpeed=tonumber(v)or 200
	end,
})
L.FarmSettings:Section({Title="Position Offset"})
L.FarmSettings:Slider({
	Title="Offset X",
	Min=-100,
	Max=100,
	Default=0,
	Increment=1,
	Flag="FarmOffsetX",
	Callback=function(v)L.FarmOffsetX=v end,
})
L.FarmSettings:Slider({
	Title="Offset Y",
	Min=-50,
	Max=150,
	Default=L.FarmHeightOffset,
	Increment=1,
	Flag="FarmOffsetY",
	Callback=function(v)L.FarmHeightOffset=v end,
})
L.FarmSettings:Slider({
	Title="Offset Z",
	Min=-100,
	Max=100,
	Default=0,
	Increment=1,
	Flag="FarmOffsetZ",
	Callback=function(v)L.FarmOffsetZ=v end,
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
L.FarmSettings:Section({Title="Bring Mob"})
L.FarmSettings:Toggle({
	Title="Bring Mob",
	Default=true,
	Flag="BringMob",
	Callback=function(v)L.BringMobEnabled=v end,
})
L.FarmSettings:Section({Title="Attack"})
L.FarmSettings:Toggle({
	Title="Fast Attack",
	Default=L.AttackCfg.Fast,
	Flag="FastAttack",
	Callback=function(v)L.AttackCfg.Fast=v end,
})
L.FarmSettings:Toggle({
	Title="Auto Use Aura Haki",
	Default=true,
	Flag="AutoAuraHaki",
	Callback=function(v)HakiTouched=true fire("AutoHaki",v)end,
})
L.FarmSettings:Section({Title="Optimization"})
L.FarmSettings:Toggle({
	Title="Disable Fx",
	Default=false,
	Flag="DisableFx",
	Callback=function(v)setDisableFx(v)end,
})
L.Main:Dropdown({
	Title="Farm Mode",
	Values={"Level","Bone","Cake Mobs","Nearest"},
	Value="Level",
	Flag="FarmMode",
	Callback=function(v)
		if type(v)=="table" then v=v[1] end
		if type(v)=="string" then L.FarmCfg.Mode=v end
	end,
})
L.Main:Toggle({
	Title="Auto Farm",
	Default=false,
	Flag="AutoQuestTweenFarm",
	Callback=function(v)fire("FarmToggle",v)end,
})
DungeonTab:Dropdown({
	Title="Select Chip",
	Values={"Flame","Ice","Quake","Light","Dark","Spider","Rumble","Magma","Buddha","Sand","Phoenix","Dough"},
	Value="Flame",
	Flag="RaidChip",
	Callback=function(v)
		if type(v)=="table" then v=v[1] end
		if type(v)=="string" then RaidChip=v end
	end,
})
PvpTab:Section({Title="Team"})
PvpTab:Button({Title="Join Marines",Callback=function()fire("JoinTeam","Marines")end})
PvpTab:Button({Title="Join Pirates",Callback=function()fire("JoinTeam","Pirates")end})
BountyWeapons={"Melee"}
BountyWeaponIndex,BountyWeaponAt=1,0
ChipRarity={"Common"}
DungeonTab:Dropdown({Title="Fruit Rarity For Chip",Values={"Common","Uncommon","Rare","Legendary","Mythical"},Value={"Common"},Multi=true,Flag="ChipRarity",
	Callback=function(v)ChipRarity=normalizeMultiSelection(v)end})
DungeonTab:Toggle({Title="Auto Buy Chip",Default=false,Flag="AutoBuyChip",Callback=function(v)fire("AutoBuyChip",v)end})
DungeonTab:Toggle({Title="Kill Aura",Default=false,Flag="KillAura",Callback=function(v)fire("KillAura",v)end})
DungeonTab:Toggle({Title="Auto Farm Raid",Default=false,Flag="AutoFarmRaid",Callback=function(v)fire("AutoRaid",v)end})
ItemsTab:Dropdown({
	Title="Select Mastery Farm",
	Values={"Blox Fruit","Gun"},
	Value="Blox Fruit",
	Flag="MasteryType",
	Callback=function(v)
		if type(v)=="table" then v=v[1] end
		if type(v)=="string" then MasteryType=v end
	end,
})
ItemsTab:Slider({
	Title="Health Mon At (%)",
	Min=1,
	Max=100,
	Default=30,
	Increment=1,
	Flag="MasteryHealth",
	Callback=function(v)MasteryHealth=tonumber(v)or 30 end,
})
ItemsTab:Toggle({
	Title="Auto Farm Mastery",
	Default=false,
	Flag="AutoFarmMastery",
	Callback=function(v)fire("AutoMastery",v)end,
})
L.QuestTab:Toggle({
	Title="Auto Second Sea",
	Default=false,
	Flag="AutoSecondSea",
	Callback=function(v)fire("AutoSecondSea",v)end,
})
L.QuestTab:Toggle({
	Title="Auto Third Sea",
	Default=false,
	Flag="AutoThirdSea",
	Callback=function(v)fire("AutoThirdSea",v)end,
})
L.QuestTab:Toggle({Title="Auto Saber",Default=false,Flag="AutoSaber",
	Callback=function(v)fire("AutoSaber",v)end})
L.ShopTab:Button({
	Title="Buy Geppo (10,000 Beli)",
	Callback=function()fire("BuyHaki","Geppo","Geppo")end,
})
L.ShopTab:Button({
	Title="Buy Soru (100,000 Beli)",
	Callback=function()fire("BuyHaki","Soru","Soru")end,
})
L.ShopTab:Button({
	Title="Buy Aura Haki (25,000 Beli)",
	Callback=function()fire("BuyHaki","Aura Haki","Buso")end,
})
L.ShopTab:Button({
	Title="Buy Observation Haki (750,000 Beli)",
	Callback=function()fire("BuyKen")end,
})
ItemsTab:Section({Title="Ken Haki"})
ItemsTab:Toggle({Title="Auto Farm Ken",Default=false,Flag="AutoFarmKen",
	Callback=function(v)fire("AutoKen",v)end})
ItemsTab:Toggle({Title="Hop Ken",Default=false,Flag="HopKen",
	Callback=function(v)HopKenEnabled=v end})
L.ShopTab:Section({Title="Fighting Style"})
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
	L.ShopTab:Button({
		Title="Buy " .. name .. " (" .. price .. ")",
		Callback=function()
			task.spawn(function()L.Logic.BuyStyle(name,buy,check)end)
		end,
	})
end
L.Players=game:GetService("Players")
L.RunService=game:GetService("RunService")
L.ReplicatedStorage=game:GetService("ReplicatedStorage")
L.LocalPlayer=L.Players.LocalPlayer
do
	local Codes={
		"SUB2GAMERROBOT_EXP1","EASTEREXP","LIGHTNINGABUSE","1LOSTADMIN",
		"Axiore","Bluxxy","Enyu_is_Pro","JCWK","kittgaming","Magicbus",
		"Starcodeheo","StrawHatMaine","Sub2CaptainMaui","Sub2Daigrock",
		"Sub2Fer999","Sub2NoobMaster123","Sub2OfficialNoobie","TantaiGaming",
		"TheGreatAce","Bignews",
	}
	local busy=false
	local function tell(text)Notify("Redeem Code",text,6)end
	local function redeemAll()
		if busy then return end
		busy=true
		task.spawn(function()
			local remotes=game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
			local redeem=remotes and remotes:FindFirstChild("Redeem")
			if not redeem then
				busy=false
				return tell("ไม่พบ Remote สำหรับกรอกโค้ด")
			end
			tell("กำลังกรอก "..#Codes.." โค้ด")
			for _,code in ipairs(Codes)do
				local ok,res=pcall(function()return redeem:InvokeServer(code)end)
				print("[Redeem]",code,ok,tostring(res))
				task.wait(0.5)
			end
			busy=false
			tell("กรอกครบแล้ว ดูผลแต่ละโค้ดได้ใน console (F9)")
		end)
	end
	L.ShopTab:Section({Title="Code"})
	L.ShopTab:Button({Title="Redeem All Codes",Callback=redeemAll})
	-- ไก่ตัน: กรอกโค้ดทันทีเมื่อเริ่มรัน
	if L.Kaitun then redeemAll()end
end
L.ShopTab:Section({Title="Gun"})
for _,g in ipairs({
	{"Slingshot","$5,000"},{"Musket","$8,000"},{"Flintlock","$10,500"},
	{"Refined Slingshot","$30,000"},{"Dual Flintlock","$65,000"},
	{"Cannon","$100,000"},{"Kabucha","1,500 F"},{"Bizarre Rifle","Ectoplasm"},{"Skull Guitar","คราฟต์"},
})do
	L.ShopTab:Button({Title="Buy "..g[1].." ("..g[2]..")",Callback=function()fire("BuyGun",g[1])end})
end
for _,group in ipairs({
	{"Sword",{
		{"Cutlass","$1,000",{"BuyItem","Cutlass"}},{"Katana","$1,000",{"BuyItem","Katana"}},
		{"Dual Katana","$12,000",{"BuyItem","Dual Katana"}},{"Iron Mace","$25,000",{"BuyItem","Iron Mace"}},
		{"Triple Katana","$60,000",{"BuyItem","Triple Katana"}},{"Pipe","$100,000",{"BuyItem","Pipe"}},
		{"Dual-Headed Blade","$400,000",{"BuyItem","Dual-Headed Blade"}},{"Soul Cane","$750,000",{"BuyItem","Soul Cane"}},
		{"Bisento","$1,200,000",{"BuyItem","Bisento"}},
		{"Legendary Sword","$2,000,000 ตอนคนขายเกิด",{"LegendarySwordDealer","2"}},
	}},
	{"Accessory",{
		{"Black Cape","$50,000",{"BuyItem","Black Cape"}},{"Swordsman Hat","$150,000",{"BuyItem","Swordsman Hat"}},
		{"Tomoe Ring","$500,000",{"BuyItem","Tomoe Ring"}},
	}},
	{"Race / Stats",{
		{"Race Reroll","3,000 F",{"BlackbeardReward","Reroll","2"}},
		{"Reset Stats","2,500 F",{"BlackbeardReward","Refund","2"}},
		{"Ghoul Race","Ectoplasm",{"Ectoplasm","Change",4}},
		{"Cyborg Race","2,500 F",{"CyborgTrainer","Buy"}},
	}},
})do
	L.ShopTab:Section({Title=group[1]})
	for _,item in ipairs(group[2])do
		local name,price,args=item[1],item[2],item[3]
		L.ShopTab:Button({Title="Buy "..name.." ("..price..")",Callback=function()fire("BuyExtra",name,args)end})
	end
end
function waitFor(parent,name)
	local obj=parent:WaitForChild(name,20)
	if not obj then
		pcall(function()L.Window:Destroy()end)
		error("Crystal: missing " .. name,0)
	end
	return obj
end
L.Net=waitFor(waitFor(L.ReplicatedStorage,"Modules"),"Net")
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
L.RegisterAttack=waitFor(L.Net,"RE/RegisterAttack")
L.RegisterHit=waitFor(L.Net,"RE/RegisterHit")
L.HitToken="21193a3f"
L.CommF=waitFor(waitFor(L.ReplicatedStorage,"Remotes"),"CommF_")
L.AntiAfkConn=L.LocalPlayer.Idled:Connect(function()
	pcall(function()
		local vu=game:GetService("VirtualUser")
		vu:CaptureController()
		vu:ClickButton2(Vector2.new(0,0))
	end)
end)
L.MaxStat=3000
L.QuestGrace=1
L.QuestRetryDelay=0.6
L.FarmEnabled=false
L.BossFarmEnabled=false
L.BossRun=0
L.FarmRun=0
L.AttackRange=60
L.AutoStatsEnabled=false
L.AutoStatsRun=0
L.AutoHakiEnabled=false
L.AutoHakiRun=0
L.FarmMobName=nil
L.AttackTarget=nil
L.LastQuestAttempt=0
L.HoverBV=nil
L.IsFlying=false
-- ล็อกการเคลื่อนที่: ใครมีสิทธิ์เขียนตำแหน่งตัวละครตอนนี้ (เรียงตามลำดับความสำคัญ)
-- "zone" ตรึงหลังผ่านประตู > "fly" กำลังบิน > "follow" เกาะมอนตัวแรก > "hold" ลอยค้าง
ZoneLocked,FollowFirstAt,FlyToken=false,-math.huge,0
-- แจ้งเตือนบนจอจุดเดียว (ข้อความที่ต้องการเงียบใช้ logOnly)
function Notify(title,text,duration)
	local info={Title=title,Content=text,Duration=duration or 6,Type="info"}
	return pcall(function()L.Window:Notify(info)end)or pcall(function()L.CrystalUI:Notify(info)end)
end
-- หยิบอาวุธจุดเดียว
Equip={}
function Equip.tool(tool)
	local hum=getHumanoid()
	if not hum or not tool then return false end
	return(pcall(function()hum:EquipTool(tool)end))
end
function Equip.find(match)
	local player=game:GetService("Players").LocalPlayer
	for _,box in ipairs({player.Character,player:FindFirstChild("Backpack")})do
		for _,t in ipairs(box and box:GetChildren()or{})do
			if t:IsA("Tool")and match(t)then return t end
		end
	end
end
function Equip.hold(tool)
	if tool and tool.Parent~=game:GetService("Players").LocalPlayer.Character then Equip.tool(tool)end
	return tool
end
function Equip.byName(name)return Equip.hold(Equip.find(function(t)return t.Name==name end))end
function Equip.byTooltip(tip)return Equip.hold(Equip.find(function(t)return t.ToolTip==tip end))end

-- ลอยตีจุดเดียว
Combat={}
-- ไกลกว่า range จะบินเข้าไป (คืน false) ถึงแล้วลอยค้าง (คืน true)
function Combat.approach(cf,range,abortFn,fly)
	local root=getCharacterRoot()
	if not root then return false end
	if(root.Position-cf.Position).Magnitude>range then
		(fly or Move.to)(cf,abortFn)
		return false
	end
	if moveOwner()=="hold" then
		root.AssemblyLinearVelocity=Vector3.zero
		root.AssemblyAngularVelocity=Vector3.zero
		Move.hold(cf.Position)
	end
	return true
end
-- ตีเฉพาะมอนตัวที่ระบุ
function Combat.strike(mob)
	local mine={}
	for _,t in ipairs(collectTargets(nil,true)or{})do
		if t.mob==mob then mine[#mine+1]=t end
	end
	if #mine>0 then swing(mine)end
end

-- จุดเรียกใช้การเคลื่อนที่จุดเดียว
Move={}
function Move.to(cf,abortFn,speed)return travelTo(0,cf,abortFn,speed)end -- บินไป (ข้ามโซน/ประตูให้เอง)
function Move.direct(cf,abortFn,speed)return flyTo(0,cf,abortFn,speed)end -- บินตรง ไม่ใช้ประตู
function Move.hold(pos)local root=getCharacterRoot()if root then flyHold(root,pos)end end -- ลอยค้างที่จุด
function Move.snap(cf) -- วาร์ปทันที และยกเลิกเที่ยวบินที่ค้างอยู่
	local root=getCharacterRoot()
	if not root then return false end
	FlyToken+=1
	L.IsFlying=false
	HoldGoal=nil
	root.CFrame=cf
	return true
end
function Move.stop()stopFly()end
function moveOwner()
	if ZoneLocked then return "zone" end
	if L.IsFlying then return "fly" end
	if os.clock()-FollowFirstAt<0.1 then return "follow" end
	return "hold"
end
L.ActiveQuestKey=nil
L.QuestStartFails=0
L.QuestNpcVisited={}
L.QuestIslandSince={}
L.QuestMismatchCount={}
L.LastMismatchCheck=0
L.QuestDetectBroken=false
L.SecondSeaBusyKey=false
L.SecondSeaDone=false
L.LastProgressCheck=0
L.CachedProgress=nil
L.MultiAttack={
	Interval=0.12,
	Burst=1,
	BatchSize=10,
}
function getBurstCount()
	if not L.AttackCfg.Fast then return 1 end
	return math.clamp(math.floor(tonumber(L.MultiAttack.Burst) or 1),1,10)
end
L.StatMap={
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
			return L.CommF:InvokeServer(table.unpack(args,1,args.n))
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
	local data=L.LocalPlayer:FindFirstChild("Data")
	local level=data and data:FindFirstChild("Level")
	return level and tonumber(level.Value)or 1
end
function getStatPoints()
	local data=L.LocalPlayer:FindFirstChild("Data")
	local points=data and data:FindFirstChild("Points")
	return points and tonumber(points.Value)or 0
end
function getStatLevel(statArg)
	local data=L.LocalPlayer:FindFirstChild("Data")
	local stats=data and data:FindFirstChild("Stats")
	local stat=stats and stats:FindFirstChild(statArg)
	local level=stat and stat:FindFirstChild("Level")
	return level and tonumber(level.Value)or nil
end
function getCharacterRoot()
	local char=L.LocalPlayer.Character
	return char and char:FindFirstChild("HumanoidRootPart")
end
function getHumanoid()
	local char=L.LocalPlayer.Character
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
L.Sea1Quests={
	BanditQuest1={lvl={1,9},Npc="Bandit Quest Giver",Fixed=true,Pos=Vector3.new(1051.8,14.5,1557.7)},
	JungleQuest={lvl={10,29},Npc="Adventurer",Fixed=true,Pos=Vector3.new(-1679.8,48.7,175.6)},
	BuggyQuest1={lvl={30,59},Npc="Pirate Adventurer",Fixed=true,Pos=Vector3.new(-1151.6,16.6,3863.1)},
	DesertQuest={lvl={60,89},Npc="Desert Adventurer",Fixed=true,Pos=Vector3.new(920.7,4.9,4203.3)},
	SnowQuest={lvl={90,119},Npc="Villager",Fixed=true,Pos=Vector3.new(1400.6,77.4,-1311.3)},
	MarineQuest2={lvl={120,149},Npc="Marine Quest Giver",Fixed=true,Pos=Vector3.new(-4699.3,4.7,4227.6)},
	SkyQuest={lvl={150,189},Npc="Mole",Fixed=true,Pos=Vector3.new(-4309.4,1085.8,-556.3)},
	ImpelQuest={lvl={225,249},Npc="Head Jailer",Fixed=true,Pos=Vector3.new(5320.7,18.9,856.3)},
	PrisonerQuest={lvl={190,224},Npc="Jailor",Alt={"Jail Keeper"},Fixed=true,Pos=Vector3.new(5208.3,18.9,736.6)},
	ColosseumQuest={lvl={250,299},Npc="Colosseum Quest Giver",Fixed=true,Pos=Vector3.new(-1342.3,11.2,-2928.6)},
	MagmaQuest={lvl={300,374},Npc="The Mayor",Alt={"Magma Quest Giver"},Fixed=true,Pos=Vector3.new(-5308.9,17,8482.7)},
	FishmanQuest={lvl={375,449},Npc="King Neptune",Fixed=true,Pos=Vector3.new(61406.2,24.5,1626.8)},
	SkyExp1Quest={lvl={450,524},Npc="Mole",Alt={"Wysper"},Main=true,Fixed=true,Pos=Vector3.new(-5949.1,5467.9,2086.5)},
	SkyExp2Quest={lvl={525,624},Npc="Sky Quest Giver 2",Fixed=true,Pos=Vector3.new(-7033.1,5590.6,1353.1)},
	FountainQuest={lvl={625,699},Npc="Freezeburg",Alt={"Freezeburg Quest Giver"},Fixed=true,Pos=Vector3.new(5263.5,74.9,4087.6)},
	MarineQuest={lvl={1,9},Npc="Marine Leader",Fixed=true,Pos=Vector3.new(-2655.3,30.6,2113.7)},
}
L.Sea2Quests={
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
L.Sea3Quests={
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
L.QuestBySea={
	[1]=L.Sea1Quests,
	[2]=L.Sea2Quests,
	[3]=L.Sea3Quests,
}
L.SeaByPlace={
	[85211729168715]=1,
	[79091703265657]=2,
	[100117331123089]=3,
}
L.SeaLevelRange={
	[1]={0,699},
	[2]={700,1499},
	[3]={1500,9999},
}
L.SeaTravelRemote={
	[1]="TravelMain",
	[2]="TravelDressrosa",
	[3]="TravelZou",
}
L.LastSeaTravelAttempt=0
L.SeaTravelCooldown=20
function resolveSeaFromPlaceId()
	local mapped=L.SeaByPlace[game.PlaceId]
	if mapped then
		return mapped,false
	end
	local lv=getPlayerLevel()
	local guessed=lv>=1500 and 3 or(lv>=700 and 2 or 1)
	return guessed,true
end
L.Sea,L.SeaIsFallback=resolveSeaFromPlaceId()
function travelToSea(target)
	if L.Sea==target then return true end
	if L.SeaIsFallback then return false end
	local remoteArg=L.SeaTravelRemote[target]
	if not remoteArg then return false end
	if os.clock()-L.LastSeaTravelAttempt>=L.SeaTravelCooldown then
		L.LastSeaTravelAttempt=os.clock()
		L.AttackTarget=nil
		Move.stop()
		task.spawn(invoke,5,remoteArg)
	end
	return false
end
function getExpectedSeaForLevel(lv)
	lv=tonumber(lv)or getPlayerLevel()
	if lv>=1500 then return 3 end
	if lv>=700 then return 2 end
	return 1
end
function getQuestTableForSea(seaNum)
	return L.QuestBySea[seaNum] or L.Sea1Quests
end
function getQuestEntry(questName)
	local tbl=getQuestTableForSea(L.Sea)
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
		return require(L.ReplicatedStorage:WaitForChild("Quests",10))
	end)
	if not ok or type(mod)~="table" then
		return list
	end
	local seaQuests=getQuestTableForSea(L.Sea)
	local lo,hi=L.SeaLevelRange[L.Sea][1],L.SeaLevelRange[L.Sea][2]
	for questName,tiers in pairs(mod)do
		local known=seaQuests[questName] ~=nil
		local unlisted=not(L.Sea1Quests[questName] or L.Sea2Quests[questName] or L.Sea3Quests[questName])
		if(known or(unlisted and not L.SeaIsFallback))and type(tiers)=="table" then
			for questId,q in pairs(tiers)do
				if type(q)=="table" and type(q.Task)=="table" and tonumber(q.LevelReq)then
					local mob,count=next(q.Task)
					local lv=tonumber(q.LevelReq)
					local inRange=(known and L.SeaIsFallback)or(lv>=lo and lv<=hi)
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
L.QuestList=buildQuestList()
L.SpawnCache={}
function getSpawnPos(mobName)
	if not mobName then return nil end
	local cached=L.SpawnCache[mobName]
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
	L.SpawnCache[mobName]={pos=pos,t=os.clock()}
	return pos
end
SpawnPatrol={}
SeenPoints={}
SeenMobs=setmetatable({},{__mode="k"})
BackupSpawns={["Water Fighter"]={Vector3.new(-3352.9,285,-10534.8)}}
function learnSpawn(mobName,mob)
	if SeenMobs[mob] or (OrigCF and OrigCF[mob]) then return end
	SeenMobs[mob]=true
	local pos=getHitPart(mob).Position
	local list=SeenPoints[mobName] or{}
	SeenPoints[mobName]=list
	for _,p in ipairs(list)do
		if(p - pos).Magnitude<40 then return end
	end
	if #list<12 then list[#list+1]=pos end
end
function getPatrolPos(mobName,hold)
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
	-- ตัดจุดที่อยู่นอกเขตเควสออก กันบินไปไกลผิดที่
	for i=#points,1,-1 do
		if mobName==NameM and not inQuestArea(points[i])then table.remove(points,i)end
	end
	if SpawnPatrol.logged ~=mobName then
		SpawnPatrol.logged=mobName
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
		if now - state.since>=(hold or 1.5) then
			state.index,state.since=index % #points+1,nil
		end
	end
	return goal
end
L.LastNpcStream={}
function requestNpcStream(pos)
	if not pos then return end
	local key=string.format("%.0f,%.0f",pos.X,pos.Z)
	local now=os.clock()
	if L.LastNpcStream[key] and now - L.LastNpcStream[key]<3 then return end
	L.LastNpcStream[key]=now
	task.spawn(function()
		pcall(function()
			L.LocalPlayer:RequestStreamAroundAsync(pos,2)
		end)
	end)
end
function findNpcPos(info)
	if not info then return nil end
	local names={info.Npc}
	for _,alt in ipairs(info.Alt or{})do names[#names+1]=alt end
	for _,root in ipairs({workspace,L.ReplicatedStorage})do
		local folder=root:FindFirstChild("NPCs")
		for _,name in ipairs(names)do
			local npc=folder and folder:FindFirstChild(name)
			if npc and npc:IsA("Model")and npc:GetPivot().Position.Y>-10000 then return npc:GetPivot().Position end
		end
	end
	return nil
end
function isBossAvailable(mobName)
	for _,root in ipairs({workspace:FindFirstChild("Enemies"),L.ReplicatedStorage})do
		for _,m in ipairs(root and root:GetChildren()or{})do
			if m:IsA("Model")and sameMobName(m.Name,mobName)and isAlive(m)then return true end
		end
	end
	return false
end
function findQuestNpcNear(anchor)
	if not anchor then return nil end
	local best,bestDist,bestName=nil,1000,nil
	for _,root in ipairs({workspace,L.ReplicatedStorage})do
		local folder=root:FindFirstChild("NPCs")
		for _,npc in ipairs(folder and folder:GetChildren()or{})do
			if npc:IsA("Model")and string.find(string.lower(npc.Name),"quest",1,true)then
				local pos=npc:GetPivot().Position
				local d=(pos-anchor).Magnitude
				if pos.Y>-10000 and d<bestDist then best,bestDist,bestName=pos,d,npc.Name end
			end
		end
	end
	return best,bestName
end
L.LastGoalLog=0
L.QuestGoalCache={}
L.LastDeepScan={}
function findLiveNpc(info)
	if not info or not info.Npc then return nil end
	local names={[string.lower(info.Npc)]=true}
	for _,alt in ipairs(info.Alt or{})do names[string.lower(alt)]=true end
	local function posOf(list)
		for _,d in ipairs(list)do
			if d:IsA("Model")and names[string.lower(cleanMobName(d.Name))]then
				local part=d:FindFirstChild("HumanoidRootPart")or d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart",true)
				if part and part.Position.Magnitude>5 and part.Position.Y>-10000 then return part.Position end
			end
		end
		return nil
	end
	for _,root in ipairs({workspace,L.ReplicatedStorage})do
		local folder=root:FindFirstChild("NPCs")
		local pos=folder and posOf(folder:GetDescendants())
		if pos then return pos end
	end
	if os.clock()-(L.LastDeepScan[info.Npc]or -math.huge)<5 then return nil end
	L.LastDeepScan[info.Npc]=os.clock()
	return posOf(workspace:GetDescendants())or posOf(L.ReplicatedStorage:GetDescendants())
end
function getQuestNpcDirectGoal(quest)
	local info=getQuestEntry(quest.QuestName)
	-- พิกัดที่กำหนดเอง ใช้ก่อนเสมอ (Mole มี 2 ตัว ค้นชื่ออาจได้ผิดตัว)
	if info and info.Fixed then
		requestNpcStream(info.Pos)
		return info.Pos+Vector3.new(0,4,0),true
	end
	local pos,from
	local live=findLiveNpc(info)
	if live then
		pos,from=live+Vector3.new(0,4,0),"ตัว NPC"
		L.QuestGoalCache[quest.QuestName]=pos
	elseif L.QuestGoalCache[quest.QuestName]then
		pos,from=L.QuestGoalCache[quest.QuestName],"จุดเดิม"
	else
		local spawn=getSpawnPos(quest.MobName)
		local base=findQuestNpcNear((info and info.Pos)or spawn)
		from="NPC ใกล้สุด"
		if not base then base,from=info and info.Pos,"พิกัดในตาราง" end
		if not base then base,from=spawn,"จุดเกิดมอน (ไม่เจอ NPC)" end
		pos=base and base+Vector3.new(0,4,0)
	end
	if os.clock()-L.LastGoalLog>10 then
		L.LastGoalLog=os.clock()
		warn(("[Crystal] Quest: Sea %s | %s | NPC=%s | ใช้ %s | พิกัด %s"):format(
			tostring(L.Sea),quest.QuestName,tostring(info and info.Npc),tostring(from),tostring(pos)))
	end
	if pos then
		requestNpcStream(pos)
		return pos,true
	end
	return nil,false
end
-- จุดเกิดที่ชื่อมอนตรงกันเป๊ะ และใกล้ NPC เควสที่สุด (ไม่เจอ = nil ให้ลอยอยู่กับที่)
function getExactSpawnPos(quest)
	local origin=workspace:FindFirstChild("_WorldOrigin")
	local spawns=origin and origin:FindFirstChild("EnemySpawns")
	if not spawns then return nil end
	local info=getQuestEntry(quest.QuestName)
	local root=getCharacterRoot()
	local anchor=(info and info.Pos)or(root and root.Position)
	if not anchor then return nil end
	local want=string.lower(quest.MobName)
	local best,bestDist=nil,math.huge
	for _,sp in ipairs(spawns:GetDescendants())do
		if sp:IsA("BasePart")and string.lower(cleanMobName(sp.Name))==want then
			local d=(sp.Position-anchor).Magnitude
			if d<bestDist then best,bestDist=sp.Position,d end
		end
	end
	return best and best+Vector3.new(0,20,0)
end
-- พิมพ์ปลายทางเมื่อเปลี่ยน ใช้หาสาเหตุบินผิดที่ (ดูใน F9)
function logDest(why,pos)
	local root=getCharacterRoot()
	local key=why..tostring(pos and Vector3.new(pos.X//50,pos.Y//50,pos.Z//50))
	if key==LastDestKey then return end
	LastDestKey=key
	print(("[Crystal] fly: %s | ไป %s | ห่าง %s"):format(why,tostring(pos),
		tostring(pos and root and math.floor((pos-root.Position).Magnitude))))
end
function getWaitPos(quest)
	local info=getQuestEntry(quest.QuestName)
	if info and info.WaitPos then
		return info.WaitPos
	end
	return getSpawnPos(quest.MobName)
end
L.QuestChoiceLevel,L.QuestChoice,L.QuestChoiceMode=nil,nil,nil
L.QuestChoiceAt=0
L.LastQuestListTry=0
L.LastModeWarn=0
L.FarmModeMobs={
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
	if #L.QuestList==0 and os.clock()- L.LastQuestListTry>5 then
		L.LastQuestListTry=os.clock()
		L.QuestList=buildQuestList()
		L.QuestChoice=nil
	end
	local lv=getPlayerLevel()
	local mode=L.FarmCfg.Mode
	if L.QuestChoice and L.QuestChoiceLevel==lv and L.QuestChoiceMode==mode and os.clock()- L.QuestChoiceAt<3 then return L.QuestChoice end
	local chosen
	local modeMobs=L.FarmModeMobs[mode]
	if MasteryEnabled then
		modeMobs=nil
		local lowest
		for _,q in ipairs(L.QuestList)do
			if (tonumber(q.Count)or 0)~=1 then
				if not lowest or q.MinLevel<lowest.MinLevel then lowest=q end
				if lv>=q.MinLevel and(not chosen or q.MinLevel>chosen.MinLevel)then chosen=q end
			end
		end
		chosen=chosen or lowest
	end
	if modeMobs then
		for _,q in ipairs(L.QuestList)do
			if modeMobs[q.MobName] and lv>=q.MinLevel then chosen=q end
		end
		if not chosen and os.clock()- L.LastModeWarn>60 then
			L.LastModeWarn=os.clock()
			Notify("Farm Mode",mode.." ใช้ได้ในโลก 3 เมื่อเลเวลถึง ตอนนี้ฟาร์มตามเลเวลแทน",6)
		end
	end
	if not chosen then
		for _,q in ipairs(L.QuestList)do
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
		for _,q in ipairs(L.QuestList)do
			local isBoss=(tonumber(q.Count)or 0)==1
			if not isBoss or isBossAvailable(q.MobName)then
				if not chosen or lv>=q.MinLevel then chosen=q end
			end
		end
	end
	if not chosen then return nil end
	local info=getQuestEntry(chosen.QuestName)
	chosen.NpcName=info and info.Npc or nil
	L.QuestChoiceLevel,L.QuestChoice,L.QuestChoiceMode=lv,chosen,mode
	L.QuestChoiceAt=os.clock()
	return chosen
end
L.QuestWindowPaths={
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
	local pg=L.LocalPlayer:FindFirstChild("PlayerGui")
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
	local pg=L.LocalPlayer:FindFirstChild("PlayerGui")
	if not pg then return nil end
	for _,path in ipairs(L.QuestWindowPaths)do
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
L.ActiveQuestCache={value=false,t=0}
function invalidateQuestCache()
	L.ActiveQuestCache.t=0
end
function readQuestWindowText()
	local pg=L.LocalPlayer:FindFirstChild("PlayerGui")
	if not pg then return nil end
	for _,path in ipairs(L.QuestWindowPaths)do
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
L.GuideDataRef,L.GuideDataTriedAt=nil,-math.huge
function getQuestData()
	if not L.GuideDataRef and os.clock()- L.GuideDataTriedAt>5 then
		L.GuideDataTriedAt=os.clock()
		local gm=L.ReplicatedStorage:FindFirstChild("GuideModule")
		local gd=gm and gm:FindFirstChild("GuideData")
		local mod=gd and needModule(gd)
		if type(mod)=="table" and type(mod.Data)=="table" then
			L.GuideDataRef=mod.Data
		end
	end
	if not L.GuideDataRef then return nil,false end
	return L.GuideDataRef.QuestData,true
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
L.QuestWin={seen=false,hiddenAt=nil,logAt=0}
function questWindowState()
	local pg=L.LocalPlayer:FindFirstChild("PlayerGui")
	if not pg then return nil end
	for _,path in ipairs(L.QuestWindowPaths)do
		local w=findPath(pg,path)
		if w then
			if isGuiChainVisible(w)then
				L.QuestWin.seen,L.QuestWin.hiddenAt=true,nil
				return true
			end
			if not L.QuestWin.seen then return nil end -- ยังไม่เคยเห็นว่าใช้งานได้
			L.QuestWin.hiddenAt=L.QuestWin.hiddenAt or os.clock()
			return os.clock()-L.QuestWin.hiddenAt<1.5
		end
	end
	return nil
end
function hasActiveQuest(force)
	local now=os.clock()
	if not force and now - L.ActiveQuestCache.t<0 then
		return L.ActiveQuestCache.value
	end
	local qd,available=getQuestData()
	if available then
		L.QuestStartFails=0
		L.QuestDetectBroken=false
		local v=qd ~=nil
		local shown=questWindowState()
		if shown~=nil and not(not v and L.QuestWin.hiddenAt)then -- ข้อมูล+หน้าต่างบอกว่าจบแล้ว ไม่ต้องหน่วง
			if shown~=v and os.clock()-L.QuestWin.logAt>15 then
				L.QuestWin.logAt=os.clock()
				warn("[Crystal] Quest: ข้อมูลเควส="..tostring(v).." แต่หน้าต่างเควส="..tostring(shown).." (ใช้หน้าต่าง)")
			end
			v=shown
		end
		if not v and L.ActiveQuestKey and now - L.LastQuestAttempt<L.QuestGrace then
			v=true
		end
		L.ActiveQuestCache.value=v
		L.ActiveQuestCache.t=now
		return v
	end
	local seen=readQuestWindow()
	if seen then
		L.QuestStartFails=0
		L.QuestDetectBroken=false
	end
	local value
	if L.QuestDetectBroken and not seen then
		value=L.ActiveQuestKey ~=nil and now - L.LastQuestAttempt<90
	else
		value=seen
	end
	if not value and L.ActiveQuestKey and now - L.LastQuestAttempt<L.QuestGrace then
		value=true
	end
	L.ActiveQuestCache.value=value
	L.ActiveQuestCache.t=now
	return value
end
L.CharParts=setmetatable({},{__mode="k"})
L.OrigCollide=setmetatable({},{__mode="k"})
L.NoclipOn=false
L.NoclipConn=nil
L.PartAddedConn=nil
function rebuildCharParts(char)
	L.CharParts=setmetatable({},{__mode="k"})
	if L.PartAddedConn then
		L.PartAddedConn:Disconnect()
		L.PartAddedConn=nil
	end
	if not char then return end
	for _,d in ipairs(char:GetDescendants())do
		if d:IsA("BasePart")then L.CharParts[d]=true end
	end
	L.PartAddedConn=char.DescendantAdded:Connect(function(d)
		if d:IsA("BasePart")then L.CharParts[d]=true end
	end)
end
function setNoclip(state)
	state=state and true or false
	if state==L.NoclipOn then return end
	L.NoclipOn=state
	if state then
		L.NoclipConn=L.RunService.Stepped:Connect(function()
			for part in pairs(L.CharParts)do
				if part.Parent then
					if L.OrigCollide[part]==nil then L.OrigCollide[part]=part.CanCollide end
					if part.CanCollide then part.CanCollide=false end
				end
			end
		end)
	else
		if L.NoclipConn then
			L.NoclipConn:Disconnect()
			L.NoclipConn=nil
		end
		for part,original in pairs(L.OrigCollide)do
			if part.Parent then part.CanCollide=original end
		end
		table.clear(L.OrigCollide)
	end
end
L.FlyHighlight=nil
function setFlyHighlight(state)
	if L.FlyHighlight then
		L.FlyHighlight:Destroy()
		L.FlyHighlight=nil
	end
	local char=L.LocalPlayer.Character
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
	L.FlyHighlight=h
end
function lockAnim(state)
	if not state then return end
	local char=L.LocalPlayer.Character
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
	if L.HoverBV then
		L.HoverBV:Destroy()
		L.HoverBV=nil
	end
	local root=getCharacterRoot()
	if root then
		local old=root:FindFirstChild("CrystalHoverBV")
		if old then old:Destroy()end
		local oldBG=root:FindFirstChild("CrystalHoverBG")
		if oldBG then oldBG:Destroy()end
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
function farmOffset()
	return Vector3.new(L.FarmOffsetX,L.FarmHeightOffset,L.FarmOffsetZ)
end
function getHoverOffset(target)
	if target and game:GetService("Players"):GetPlayerFromCharacter(target)then
		local part=getHitPart(target)
		if part then
			return part.CFrame:VectorToWorldSpace(Vector3.new(0,0,3))
		end
		return Vector3.new(0,0,3)
	end
	return farmOffset()
end
function updateHoverPosition(root)
	local bg=root:FindFirstChild("CrystalHoverBG")
	if not bg then
		bg=Instance.new("BodyGyro")
		bg.Name="CrystalHoverBG"
		bg.MaxTorque=Vector3.new(math.huge,math.huge,math.huge)
		bg.P=10000
		bg.D=500
		bg.Parent=root
	end
	local look=root.CFrame.LookVector
	local flat=Vector3.new(look.X,0,look.Z)
	if flat.Magnitude>0.01 then
		bg.CFrame=CFrame.lookAt(root.Position,root.Position+flat)
	end
end
if L.env.CrystalSitConn then
	L.env.CrystalSitConn:Disconnect()
	L.env.CrystalSitConn=nil
end
do
	local alive=true
	L.env.CrystalSitConn={Disconnect=function()alive=false end}
	local function step()
		if not(L.IsFlying or isAnyAutomationActive())then return end
		local hum=getHumanoid()
		if hum and hum.Health>0 and hum.Sit then
			hum.Sit=false
			hum.Jump=true
			pcall(function()hum:ChangeState(Enum.HumanoidStateType.Jumping)end)
		end
	end
	task.spawn(function()
		while alive do
			pcall(step)
			task.wait(0.2)
		end
	end)
end
if L.env.CrystalFollowConn then
	L.env.CrystalFollowConn:Disconnect()
	L.env.CrystalFollowConn=nil
end
L.env.CrystalFollowConn=game:GetService("RunService").Heartbeat:Connect(function()
	local target=L.AttackTarget
	if not target or not isAnyAutomationActive()then return end
	local root=getCharacterRoot()
	local hum=getHumanoid()
	local part=target.Parent and isAlive(target)and getHitPart(target)
	if not(root and part and hum and hum.Health>0 and L.HoverBV and L.HoverBV.Parent==root)then return end
	local okPing,ping=pcall(function()return L.LocalPlayer:GetNetworkPing()end)
	local lead=math.min(okPing and ping or 0.1,0.3)
	local goal=part.Position+part.AssemblyLinearVelocity*lead+getHoverOffset(target)
	if(root.Position - goal).Magnitude>15 then return end
	if moveOwner()~="hold" then return end
	HoldGoal,HoldAt=goal,os.clock()
	L.HoverBV.Velocity=holdVelocity(root)
	updateHoverPosition(root)
end)
HoldGoal,HoldAt=nil,0
function holdVelocity(root)
	if moveOwner()~="hold" then return Vector3.zero end
	if HoldGoal and os.clock()-HoldAt<0.5 then
		local d=HoldGoal-root.Position
		if d.Magnitude>0.2 then return d.Unit*math.min(L.FlySpeed,d.Magnitude*20)end
	end
	return Vector3.zero
end
function ensureHoverVelocity(root)
	if not root then return end
	if not L.FlyHighlight or L.FlyHighlight.Parent ~=L.LocalPlayer.Character then
		setFlyHighlight(true)
	end
	local hum=getHumanoid()
	if hum then
		hum.PlatformStand=false
		hum.Sit=false
		hum.AutoRotate=false
	end
	if L.HoverBV and L.HoverBV.Parent==root then
		L.HoverBV.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
		L.HoverBV.Velocity=holdVelocity(root)
		updateHoverPosition(root)
		return
	end
	clearHoverVelocity()
	local bv=Instance.new("BodyVelocity")
	bv.Name="CrystalHoverBV"
	bv.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
	bv.Velocity=Vector3.zero
	bv.Parent=root
	L.HoverBV=bv
	updateHoverPosition(root)
end
function flyHold(root,pos)
	if moveOwner()=="hold" then HoldGoal,HoldAt=pos,os.clock()end
	ensureHoverVelocity(root)
	updateHoverPosition(root)
end
function stopFly()
	L.IsFlying=false
	HoldGoal=nil
	clearHoverVelocity()
	setFlyHighlight(false)
	setNoclip(false)
end
function isAnyAutomationActive()
	return FactoryBusy==true or BountyEnabled==true or L.FarmEnabled or L.AutoSecondSeaEnabled or AutoThirdSeaEnabled or L.BossFarmEnabled or AutoFruitEnabled==true or AutoChestEnabled==true or HopFruitEnabled==true or RaidEnabled==true or TeleportActive==true or AutoRengokuEnabled==true or AutoKenEnabled==true or AutoSaberEnabled==true or SwordActive==true or EventActive==true
end
if L.env.CrystalFlyUiConn then
	L.env.CrystalFlyUiConn:Disconnect()
	L.env.CrystalFlyUiConn=nil
end
function isFlyToggleOn()
	if isAnyAutomationActive()or AutoFactoryEnabled==true then return true end
	for _,on in pairs(StyleWant or{})do
		if on then return true end
	end
	if next(EventWant or{})or next(SwordWant or{})then return true end
	return false
end
L.env.CrystalFlyUiConn=game:GetService("RunService").Heartbeat:Connect(function()
	local active=isFlyToggleOn()
	local char=L.LocalPlayer.Character
	if active then
		if char and(not L.FlyHighlight or L.FlyHighlight.Parent~=char)then setFlyHighlight(true)end
	elseif L.FlyHighlight then
		setFlyHighlight(false)
	end
	if not active and FlyHeld then
		FlyHeld=false
		Move.stop()
	end
	if active and not L.IsFlying then
		local root=getCharacterRoot()
		local hum=getHumanoid()
		if root and hum and hum.Health>0 then
			FlyHeld=true
			setNoclip(true)
			pcall(ensureHoverVelocity,root)
		end
	end
end)

WaterPlaneRef,WaterPlaneAt=nil,-math.huge
function getMinFlyY(pos)
	if pos.X>30000 or pos.Z>30000 then return nil end
	if not(WaterPlaneRef and WaterPlaneRef.Parent)and os.clock()-WaterPlaneAt>2 then
		WaterPlaneAt=os.clock()
		local map=workspace:FindFirstChild("Map")
		local water=map and map:FindFirstChild("WaterBase-Plane")
		WaterPlaneRef=water and water:IsA("BasePart")and water or nil
	end
	local water=WaterPlaneRef
	if not water or not water.Parent then return nil end
	return water.Position.Y+water.Size.Y/2+20
end
function flyTo(runId,targetCFrame,abortFn,speedOverride)
	if not isAnyAutomationActive()or isFactoryBlocked()then return false end
	local root=getCharacterRoot()
	if not root then return false end
	FlyToken+=1
	local token=FlyToken
	L.IsFlying=true
	HoldGoal=nil
	setNoclip(true)
	ensureHoverVelocity(root)
	local goal=targetCFrame.Position
	local followMob,followOffset=nil,getHoverOffset(L.AttackTarget)
	local targetPart=L.AttackTarget and L.AttackTarget.Parent and getHitPart(L.AttackTarget)
	if targetPart and(targetPart.Position+followOffset-goal).Magnitude<1 then
		followMob=L.AttackTarget
	end
	local finished=false
	local startT=os.clock()
	local moveSpeed=speedOverride or L.FlySpeed
	local timeout=(root.Position - goal).Magnitude/math.max(moveSpeed,1)*2+5
	local startChar=L.LocalPlayer.Character
	local lastPos=root.Position
	local lastAnimLock=0
	while isAnyAutomationActive()do
		if token~=FlyToken or ZoneLocked then break end
		if L.LocalPlayer.Character ~=startChar then break end
		root=getCharacterRoot()
		if not root then break end
		if(root.Position - lastPos).Magnitude>1000 then break end
		lastPos=root.Position
		local flyHum=getHumanoid()
		if not flyHum or flyHum.Health<=0 then break end
		if isFactoryBlocked()or(abortFn and abortFn())then break end
		ensureHoverVelocity(root)
		if os.clock()-lastAnimLock>0.25 then
			lastAnimLock=os.clock()
			lockAnim(true)
		end
		if followMob then
			local part=followMob.Parent and isAlive(followMob)and getHitPart(followMob)
			if part then goal=part.Position+followOffset end
		end
		local dist=(goal - root.Position).Magnitude
		local spd=speedOverride or L.FlySpeed
		if dist<=math.max(3,spd/30)then
			if L.HoverBV then L.HoverBV.Velocity=Vector3.zero end
			root.CFrame=root.CFrame.Rotation+goal
			root.AssemblyLinearVelocity=Vector3.zero
			finished=true
			break
		end
		if os.clock()- startT>timeout then break end
		updateHoverPosition(root)
		if L.HoverBV then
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
			local dir=aim - pos
			if dir.Magnitude>0.01 then
				L.HoverBV.Velocity=dir.Unit*spd
			else
				L.HoverBV.Velocity=Vector3.zero
			end
		end
		task.wait()
	end
	if token~=FlyToken then return false end -- มีเที่ยวบินใหม่คุมอยู่
	if L.HoverBV then L.HoverBV.Velocity=Vector3.zero end
	local r=getCharacterRoot()
	if r then
		r.AssemblyLinearVelocity=Vector3.zero
		r.AssemblyAngularVelocity=Vector3.zero
	end
	L.IsFlying=false
	if r and isAnyAutomationActive()then ensureHoverVelocity(r)end
	return finished
end
rebuildCharParts(L.LocalPlayer.Character)
L.Zone={cooldown=0}
L.Zone.portals={
	underwater={
		enter={door="Entrance"},
		leave={door="Exit"},
	},
	ship={
		enter={at=Vector3.new(-6508.56,89.03,-132.84),dest=Vector3.new(923.21,126.98,32852.83)},
		leave={at=Vector3.new(923.21,126.98,32852.83),dest=Vector3.new(-6508.56,89.03,-132.84)},
	},
}
function L.Zone.of(pos)
	if pos.X>30000 then return "underwater" end
	if pos.Z>30000 and math.abs(pos.X)<5000 then return "ship" end
	return "surface"
end
function L.Zone.doorParts(name)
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
function L.Zone.waitArrive(zone,seconds,char)
	local t0=os.clock()
	while os.clock()- t0<seconds do
		local r=getCharacterRoot()
		if not r or L.LocalPlayer.Character ~=char then return false end
		if L.Zone.of(r.Position)==zone then
			r.AssemblyLinearVelocity=Vector3.zero
			task.wait(0.15)
			return true
		end
		task.wait()
	end
	return false
end
function L.Zone.useDoor(runId,name,zone,abortFn)
	local char=L.LocalPlayer.Character
	local function cancelled()
		return not isAnyAutomationActive()or L.LocalPlayer.Character ~=char or(abortFn and abortFn())
	end
	if cancelled()then return false end
	local exitDest=Vector3.new(3864.69,6.74,-1926.21)
	if name=="Exit" then
		task.spawn(invoke,4,"requestEntrance",exitDest)
		if L.Zone.waitArrive(zone,1.5,char)then return true end
		if cancelled()then return false end
	end
	local map=workspace:FindFirstChild("Map")
	local spawns=map and map:FindFirstChild("TeleportSpawn")
	local door=spawns and spawns:FindFirstChild(name)
	if not door then
		return false
	end
	local parts=L.Zone.doorParts(name)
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
		return false
	end
	local function arrived()
		local r=getCharacterRoot()
		return r ~=nil and L.LocalPlayer.Character==char and L.Zone.of(r.Position)==zone
	end
	local dest=name=="Entrance" and Vector3.new(61163.85,5.02,1819.79)or exitDest
	local reached=flyTo(runId,CFrame.new(doorPos+Vector3.new(0,5,0)),abortFn)
	if arrived()then return L.Zone.waitArrive(zone,1,char)end
	if not reached or cancelled()then return false end
	task.spawn(invoke,4,"requestEntrance",dest)
	return L.Zone.waitArrive(zone,4,char)
end
function L.Zone.use(runId,portal,zone,abortFn)
	if portal.door then return L.Zone.useDoor(runId,portal.door,zone,abortFn)end
	local char=L.LocalPlayer.Character
	local function cancelled()
		return not isAnyAutomationActive()or L.LocalPlayer.Character ~=char or(abortFn and abortFn())
	end
	if cancelled()then return false end
	task.spawn(invoke,2,"requestEntrance",portal.dest)
	if L.Zone.waitArrive(zone,0.8,char)then return true end
	if cancelled()then return false end
	pcall(function()L.LocalPlayer:RequestStreamAroundAsync(portal.at,2)end)
	if not flyTo(runId,CFrame.new(portal.at),abortFn)or cancelled()then return false end
	task.spawn(invoke,4,"requestEntrance",portal.dest)
	return L.Zone.waitArrive(zone,4,char)
end
function L.Zone.hold()
	local r=getCharacterRoot()
	if not r then return end
	r.CFrame=CFrame.new(61163.85,5.02,1819.79)
	L.Zone.lock,L.Zone.lockChar=r.CFrame,L.LocalPlayer.Character
end
if L.env.CrystalZoneConn then L.env.CrystalZoneConn:Disconnect()end
L.env.CrystalZoneConn=L.RunService.Heartbeat:Connect(function()
	local r=getCharacterRoot()
	local char=L.LocalPlayer.Character
	local now=r and L.Zone.of(r.Position)
	if RaidEnabled then L.Zone.lock=nil end
	if not L.Zone.lock and not RaidEnabled and now=="underwater" and L.Zone.last=="surface" and L.Zone.lastChar==char and isAnyAutomationActive()
	and(r.Position-Vector3.new(61163.85,5.02,1819.79)).Magnitude<3000 then
		L.Zone.hold()
	end
	L.Zone.last,L.Zone.lastChar=now,char
	ZoneLocked=false
	if not L.Zone.lock then return end
	if not r or not isAnyAutomationActive()or L.LocalPlayer.Character ~=L.Zone.lockChar or L.Zone.of(r.Position)~="underwater" then
		L.Zone.lock=nil
		return
	end
	ZoneLocked=true
	r.CFrame=L.Zone.lock
	r.AssemblyLinearVelocity=Vector3.zero
	if L.HoverBV then L.HoverBV.Velocity=Vector3.zero end
end)
function L.Zone.reset()
	local old=L.LocalPlayer.Character
	local hum=getHumanoid()
	if not hum or hum.Health<=0 then return false end
	hum.Health=0
	local t0=os.clock()
	while isAnyAutomationActive()and os.clock()- t0<15 do
		local r=getCharacterRoot()
		if L.LocalPlayer.Character ~=old and r and L.Zone.of(r.Position)~="underwater" then return true end
		task.wait(0.3)
	end
	return false
end
function isFactoryBlocked()
	return FactoryBusy and coroutine.running()~=FactoryThread
end
function travelTo(runId,goalCF,abortFn,speedOverride)
	if isFactoryBlocked()then task.wait(0.2)return false end
	local root=getCharacterRoot()
	if not root then return false end
	local from,to=L.Zone.of(root.Position),L.Zone.of(goalCF.Position)
	if L.Zone.lock then
		if to=="underwater" then
			task.wait(0.2)
			return false
		end
		L.Zone.lock=nil
		ZoneLocked=false
	end
	if from ~=to then
		if os.clock()<L.Zone.cooldown then
			task.wait(0.2)
			return false
		end
		if from ~="surface" then
			local ok=L.Zone.use(runId,L.Zone.portals[from].leave,"surface",abortFn)
			if not ok and from=="underwater" and isAnyAutomationActive()and not(abortFn and abortFn())then
				ok=L.Zone.reset()
			end
			if not ok then
				L.Zone.cooldown=os.clock()+2
				return false
			end
		end
		if to ~="surface" then
			if not L.Zone.use(runId,L.Zone.portals[to].enter,to,abortFn)then
				L.Zone.cooldown=os.clock()+2
				return false
			end
			if to=="underwater" then
				L.Zone.hold()
				if TeleportActive and TeleportMode=="island" and not(L.FarmEnabled or L.BossFarmEnabled or L.AutoSecondSeaEnabled)then
					TeleportActive=false
					stopFly()
					return true
				end
				return false
			end
		end
	end
	if to=="underwater" and TeleportActive and TeleportMode=="island" and not(L.FarmEnabled or L.BossFarmEnabled or L.AutoSecondSeaEnabled)then
		TeleportActive=false
		stopFly()
		return true
	end
	return flyTo(runId,goalCF,abortFn,speedOverride)
end
function zoneContinue(goalPos)
	if L.Zone.lock and L.Zone.of(goalPos)=="underwater" then
		local r=getCharacterRoot()
		if r and L.Zone.of(r.Position)=="underwater" then
			L.Zone.lock=nil
			return true
		end
	end
	return false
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
	local activeTarget=target or L.AttackTarget
	if not hasValidCombatTarget(activeTarget)then
		return false
	end
	local myRoot,targetPart=getCharacterRoot(),getHitPart(activeTarget)
	if not myRoot or not targetPart then return false end
	local hoverDist=Vector3.new(L.FarmOffsetX,L.FarmHeightOffset,L.FarmOffsetZ).Magnitude
	if(myRoot.Position - targetPart.Position).Magnitude>hoverDist+10 then return false end
	local char=L.LocalPlayer.Character
	local backpack=L.LocalPlayer:FindFirstChild("Backpack")
	if not char or not backpack then return false end
	local hum=char:FindFirstChildOfClass("Humanoid")
	if not hum then return false end
	local wanted=string.lower(MasteryEnabled and L.FarmEnabled and masteryWeapon() or L.SelectedToolTip)
	for _,tool in ipairs(char:GetChildren())do
		if tool:IsA("Tool")and string.lower(tostring(tool.ToolTip))==wanted then
			return true
		end
	end
	local now=os.clock()
	if now - L.LastEquip<0.2 then return false end
	L.LastEquip=now
	for _,tool in ipairs(backpack:GetChildren())do
		if tool:IsA("Tool")and string.lower(tostring(tool.ToolTip))==wanted then
			Equip.tool(tool)
			return true
		end
	end
	return false
end
L.PosMon=nil
L.NameM=nil
L.lastBringErr=0
L.BringRange=math.huge -- ดึงเฉพาะมอนที่ห่างจุดรวมไม่เกินนี้ (studs)
SimRadius=5000 -- รัศมีใหญ่ช่วยลดการหลุดสิทธิ์
EverOwned=setmetatable({},{__mode="k"})
ClaimedOnce=setmetatable({},{__mode="k"}) -- เคยขอสิทธิ์ครั้งแรกแล้ว
SimAsked=setmetatable({},{__mode="k"}) -- เวลาที่ขอคืนล่าสุดต่อตัว
LastSimRequest=0
SimConfig={
	Radius=5000,
	RequestCooldown=0.12,
	ReclaimCooldown=0.45,
	MaxBringPerTick=12,
	BringSnapDist=2.5,
}
OwnedCache=setmetatable({},{__mode="k"})
ClaimCooldown=setmetatable({},{__mode="k"})
if L.env.CrystalSimConn then L.env.CrystalSimConn:Disconnect()end
function getMobRoot(mob)
	if not mob or not mob.Parent then return nil end
	return mob:FindFirstChild("HumanoidRootPart")or getHitPart(mob)
end
function isMobBlacklisted(mob)
	local untilT=Blacklist and Blacklist[mob]
	return untilT~=nil and untilT>os.clock()
end
function setMobCollision(mob,enabled)
	for _,p in ipairs(mob:GetDescendants())do
		if p:IsA("BasePart")and p.Name~="HumanoidRootPart"then
			p.CanCollide=enabled
		end
	end
end
function requestSim(force)
	local now=os.clock()
	if not force and(now-LastSimRequest)<SimConfig.RequestCooldown then return end
	LastSimRequest=now
	local me=L.LocalPlayer
	if not me then return end
	if sethiddenproperty then
		pcall(sethiddenproperty,me,"SimulationRadius",SimConfig.Radius)
		pcall(sethiddenproperty,me,"MaxSimulationRadius",SimConfig.Radius)
	end
	pcall(function()
		me.SimulationRadius=SimConfig.Radius
		me.MaxSimulationRadius=SimConfig.Radius
	end)
end
function trySetNetworkOwner(part)
	if not part or not part.Parent then return false end
	if setnetworkowner then
		if pcall(setnetworkowner,part,L.LocalPlayer)then return true end
		if pcall(setnetworkowner,part,true)then return true end
	end
	if sethiddenproperty then
		pcall(sethiddenproperty,part,"NetworkIsSleeping",false)
	end
	return false
end
function claimMob(mob)
	local part=getMobRoot(mob)
	if not part then return end
	requestSim(true)
	trySetNetworkOwner(part)
end
L.env.CrystalSimLoop=(L.env.CrystalSimLoop or 0)+1
L.simLoopId=L.env.CrystalSimLoop
task.spawn(function()
	local enemies=workspace:WaitForChild("Enemies",60)
	if not enemies or L.env.CrystalSimLoop~=L.simLoopId then return end
	L.env.CrystalSimConn=enemies.ChildAdded:Connect(function(mob)
		if L.env.CrystalSimLoop~=L.simLoopId or not mob:IsA("Model")then return end
		task.defer(function()
			if mob.Parent then ownsMob(mob)end
		end)
	end)
	for _,mob in ipairs(enemies:GetChildren())do
		if mob:IsA("Model")and ownsMob then ownsMob(mob)end
	end
end)
L.FirstMobPos=nil
L.Gathered=setmetatable({},{__mode="k"})
OrigCF=setmetatable({},{__mode="k"})
Blacklist=setmetatable({},{__mode="k"})
HitWatch=setmetatable({},{__mode="k"})
NoHitTimeout=4
BlacklistTime=10
function isEnemyMob(model)
	if not model or not model:IsA("Model")then return false end
	local enemies=workspace:FindFirstChild("Enemies")
	if not enemies or model.Parent ~=enemies then return false end
	if L.Players:GetPlayerFromCharacter(model)then return false end
	return isAlive(model)
end
function anchorFirst(hrp)
	if AnchoredFirst and AnchoredFirst~=hrp then AnchoredFirst.Anchored=false end
	AnchoredFirst=hrp
	if hrp then hrp.Anchored=true end
end
function clearPullState()
	anchorFirst(nil)
	
	table.clear(L.Gathered)
	FirstMob=nil
	L.FirstMobPos=nil
	HoldCF=nil
end
if L.env.CrystalOwnConn then L.env.CrystalOwnConn:Disconnect()end
-- เฝ้าตัวในกอง: ถ้าหลุดสิทธิ์ ownsMob จะขอคืน 1 ครั้ง
do
	local alive=true
	L.env.CrystalOwnConn={Disconnect=function()alive=false end}
	local function step()
		if not(L.FarmEnabled or L.BossFarmEnabled)then return end
		for mob in pairs(L.Gathered)do
			if mob~=FirstMob and mob.Parent then ownsMob(mob)end -- ตัวแรกเป็นจุดรวม ไม่ต้องเช็ก
		end
	end
	task.spawn(function()
		while alive do
			pcall(step)
			task.wait(0.1)
		end
	end)
end
function ownsMob(mob)
	local hum=mob:FindFirstChildOfClass("Humanoid")
	local part=mob:FindFirstChild("HumanoidRootPart")
	if not part or(hum and hum.Health<=0)then return nil end
	local ok,owned
	if isnetworkowner then ok,owned=pcall(isnetworkowner,part)end
	if ok and owned then
		EverOwned[mob]=true
		ClaimedOnce[mob]=true
		SimAsked[mob]=nil -- ได้คืนแล้ว หลุดรอบหน้าขอใหม่ได้อีก 1 ครั้ง
		return true
	end
	if not ClaimedOnce[mob]then -- เจอครั้งแรก
		ClaimedOnce[mob]=true
		claimMob(mob)
	elseif EverOwned[mob]and not SimAsked[mob]then -- สิทธิ์หลุด
		SimAsked[mob]=true
		claimMob(mob)
	end
	if ok then return false end
	return nil
end
-- ขอสิทธิ์มอนทุกตัวที่มีอยู่ทันทีตอนรันสคริปต์
requestSim(true)
task.defer(function()
	local enemies=workspace:WaitForChild("Enemies",60)
	if not enemies then return end
	for _,mob in ipairs(enemies:GetChildren())do
		if mob:IsA("Model")then pcall(ownsMob,mob)end
	end
end)
function canPull(mob)
	return ownsMob(mob)==true
end
-- ฟาร์มเควส: ข้ามมอนที่พิกัดอยู่ไกลจาก NPC เควสผิดปกติ
function inQuestArea(pos)
	if not(L.FarmEnabled and L.FarmCfg.Mode~="Nearest" and FarmAnchor)then return true end
	return(pos-FarmAnchor).Magnitude<=3000
end
function getAliveMobs(mobName)
	local list={}
	local enemies=workspace:FindFirstChild("Enemies")
	if not enemies then return list end
	for _,mob in ipairs(enemies:GetChildren())do
		if isEnemyMob(mob)and sameMobName(mob.Name,mobName)and getHitPart(mob)
		and(mobName~=L.NameM or inQuestArea(getHitPart(mob).Position))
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
		and inQuestArea(getHitPart(first).Position)
		and not(Blacklist[first] and Blacklist[first]>os.clock()))then
		
		FirstMob=nil
		first=nil
		local pool={}
		for _,mob in ipairs(mobs)do
			if L.Gathered[mob]then pool[#pool+1]=mob end
		end
		if #pool==0 then
			clearPullState()
			BatchStart=os.clock()
			pool=mobs
		end
		local owned={}
		for _,mob in ipairs(pool)do
			if canPull(mob)then owned[#owned+1]=mob end
		end
		if #owned>0 then pool=owned end
		local nearestDist=math.huge
		for _,mob in ipairs(pool)do
			local d=(getHitPart(mob).Position - root.Position).Magnitude
			if d<nearestDist then
				first,nearestDist=mob,d
			end
		end
		if not first then return nil,false end
		FirstMob=first
		L.FirstMobPos=getHitPart(first).Position
		local hrp=first:FindFirstChild("HumanoidRootPart")
		if hrp then
			OrigCF[first]=OrigCF[first] or hrp.CFrame
			HoldCF=hrp.CFrame
			
		end
	end
	L.Gathered[first]=L.Gathered[first] or os.clock()
	for _,mob in ipairs(mobs)do
		if mob ~=first then
			if canPull(mob)and(L.Gathered[mob]or(getHitPart(mob).Position-getHitPart(first).Position).Magnitude<=L.BringRange)then
				L.Gathered[mob]=L.Gathered[mob] or os.clock()
			else
			end
		end
	end
	return first,false
end
function BringMobs(target,names,range)
	local main=target and isEnemyMob(target)and target:FindFirstChild("HumanoidRootPart")
	if not main then return end
	anchorFirst(main) -- แองเคอร์ตัวแรก (จุดรวม)
	local PosMon=main.CFrame
	for _,v in pairs(workspace.Enemies:GetChildren())do
		local hum=v~=target and v:FindFirstChildOfClass("Humanoid")
		local hrp=hum and v:FindFirstChild("HumanoidRootPart")
		if hrp and hum.Health>0 and not(Blacklist[v] and Blacklist[v]>os.clock())
		and(hrp.Position-PosMon.Position).Magnitude<=(range or math.huge)then
			for _,name in ipairs(names)do
				if sameMobName(v.Name,name)then
					if canPull(v)then -- เช็คสิทธิ์ก่อนดึง
						OrigCF[v]=OrigCF[v] or hrp.CFrame
						L.Gathered[v]=L.Gathered[v] or os.clock()
						hrp.CanCollide=false
						hrp.CFrame=PosMon
					end
					break
				end
			end
		end
	end
end
function restoreMob(mob)
	local hrp=mob:FindFirstChild("HumanoidRootPart")
	HitWatch[mob]=nil
	L.Gathered[mob]=nil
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
	for mob in pairs(L.Gathered)do watch[mob]=true end
	if FirstMob then watch[FirstMob]=true end
	if L.AttackTarget then watch[L.AttackTarget]=true end
	for mob in pairs(watch)do
		local hum=isEnemyMob(mob)and mob:FindFirstChildOfClass("Humanoid")
		local part=hum and getHitPart(mob)
		if not part or mob==SkipMob or(part.Position - root.Position).Magnitude>L.AttackRange then -- ตัวที่ตั้งใจข้าม ไม่นับว่าตีไม่โดน
			HitWatch[mob]=nil
		else
			local w=HitWatch[mob]
			if not w or hum.Health<w.hp then
				HitWatch[mob]={hp=hum.Health,since=now}
			elseif now - w.since>NoHitTimeout and not(MasteryEnabled and MasteryFinishing)then
				restoreMob(mob)
			end
		end
	end
end
L.CharAddedConn=L.LocalPlayer.CharacterAdded:Connect(function(char)
	L.HoverBV=nil
	L.IsFlying=false
	L.AttackTarget=nil
	L.NameM=nil
	L.PosMon=nil
	L.SecondSeaBusyKey=false
	clearPullState()
	rebuildCharParts(char)
	L.LastEquip=0
	char:WaitForChild("HumanoidRootPart",10)
	task.wait(0.5)
	if L.FarmEnabled or L.AutoSecondSeaEnabled or AutoThirdSeaEnabled or L.BossFarmEnabled then
		setFlyHighlight(true)
	end
end)
-- ขยับตามมอนตัวแรกจนกว่าจะตาย
if L.env.CrystalFollowFirst then L.env.CrystalFollowFirst:Disconnect()end
L.env.CrystalFollowFirst=game:GetService("RunService").Heartbeat:Connect(function()
	if not(L.FarmEnabled and L.BringMobEnabled)then return end
	if ZoneLocked or L.IsFlying then return end
	if not(L.FarmCfg.Mode=="Nearest" or hasActiveQuest())then return end -- ยังไม่มีเควส ปล่อยให้บินไปรับ
	if not(FirstMob and isEnemyMob(FirstMob))and L.NameM then pickTarget(L.NameM)end -- ตายแล้วเอาตัวใกล้สุดในกลุ่ม
	local first=FirstMob
	if not(first and isEnemyMob(first))then return end
	local root,part=getCharacterRoot(),getHitPart(first)
	if not root or not part then return end
	L.AttackTarget=first -- ล็อกตัวแรกแม้ยังไกล
	local goal=part.Position+farmOffset()
	if(root.Position-goal).Magnitude>100 then return end -- ยังไกล ให้ระบบบินพามาก่อน
	FollowFirstAt,HoldGoal=os.clock(),nil
	if L.HoverBV then L.HoverBV.Velocity=Vector3.zero end
	root.CFrame=root.CFrame.Rotation+goal
	root.AssemblyLinearVelocity=Vector3.zero
end)
L.bringLoopId=(L.env.CrystalBringLoop or 0)+1
L.env.CrystalBringLoop=L.bringLoopId
task.spawn(function()
	local lastErr=0
	while L.env.CrystalBringLoop==L.bringLoopId do
		if L.FarmEnabled and L.BringMobEnabled then
			local ok,err=pcall(function()
				local name,names=L.NameM,{L.NameM}
				if L.FarmCfg.Mode=="Nearest" then -- โหมดใกล้สุด: รวมทุกชนิดที่มีสิทธิ์
					local lead=(FirstMob and isEnemyMob(FirstMob)and FirstMob)
					or(L.AttackTarget and isEnemyMob(L.AttackTarget)and L.AttackTarget)
					or findNearestMob(nil)
					name,names=lead and lead.Name,{}
					local enemies=workspace:FindFirstChild("Enemies")
					for _,mob in ipairs(enemies and enemies:GetChildren()or{})do
						names[#names+1]=mob.Name
					end
				end
				if not name then return end
				pickTarget(name)
				local holder=FirstMob and L.Gathered[FirstMob] and isEnemyMob(FirstMob)
				and FirstMob:FindFirstChild("HumanoidRootPart")
				L.PosMon=holder and holder.CFrame or nil
				if holder then BringMobs(FirstMob,names,L.BringRange)end -- ดึงมาที่ตัวแรก
			end)
			if not ok and os.clock()-lastErr>=5 then
				lastErr=os.clock()
				warn("[Crystal] bring mob error:",err)
			end
		else
			anchorFirst(nil) -- ปิดฟาร์ม/Bring Mob แล้วปลดแองเคอร์
		end
		task.wait()
	end
end)
function hasToolEquipped()
	local char=L.LocalPlayer.Character
	return char ~=nil and char:FindFirstChildOfClass("Tool")~=nil
end
function collectTargets(mobName, includeMobs)
local root = getCharacterRoot()
local enemies = workspace:FindFirstChild("Enemies")
if not root then return nil end
local origin = root.Position
local found = {}
if enemies and includeMobs ~= false then
for _, mob in ipairs(enemies:GetChildren()) do
if mob:IsA("Model") and (not mobName or sameMobName(mob.Name, mobName)) and isAlive(mob) then
local part = getHitPart(mob)
if part then
local d = (part.Position - origin).Magnitude
if d <= L.AttackRange then
local hum = mob:FindFirstChildOfClass("Humanoid")
found[#found + 1] = { mob = mob, part = part, dist = d, hp = hum and hum.Health or math.huge }
end
end
end
end
end
if #found == 0 then return nil end
table.sort(found, function(a, b) return a.dist < b.dist end)
-- หมุนเวียนตัวหลัก (primary) ไปทีละตัวทุกรอบ
TargetRound = (TargetRound or 0) + 1
local rotated = {}
for i = 1, #found do
rotated[i] = found[(TargetRound + i - 2) % #found + 1]
end
return rotated
end
L.ComboIndex=0
GunLastShot=0
GunLastDebug=0
function gunAttackRemotes(part,force)
	if not part or not part.Parent then return false end
	if not force and os.clock()-GunLastShot<0.25 then return false end
	local shoot=L.Net:FindFirstChild("RE/ShootGunEvent")
	if not shoot then return false end
	GunLastShot=os.clock()
	return(pcall(function()shoot:FireServer(part.Position,{part})end))
end
MaxHitsPerCall=10 -- จำนวนเป้าสูงสุดต่อแพ็กเก็ต RegisterHit (ตัวหลัก + อีก 9) เป้ารวมไม่จำกัด
HitSender,HitSenderTriedAt=nil,-math.huge
L.ComboIndex,PrimaryIndex=0,0
function getHitSender()
	if HitSender or os.clock()-HitSenderTriedAt<5 then return HitSender end
	HitSenderTriedAt=os.clock()
	local inst=L.ReplicatedStorage:FindFirstChild("Global")
	local mod=inst and needModule(inst)
	if type(mod)=="table" and type(mod.SendHitsToServer)=="function" then
		HitSender=mod.SendHitsToServer
	else
		local ok,fn=pcall(function()return(getsenv or getmenv)(L.Net)._G.SendHitsToServer end)
		if ok and type(fn)=="function" then HitSender=fn end
	end
	return HitSender
end
function toExtra(list,skip)
	local extra={}
	for i,t in ipairs(list)do
		if i~=skip then extra[#extra+1]={t.mob,t.part}end
	end
	return extra
end
LastSwingAt,LastPlayerSwingAt=-math.huge,-math.huge
function swing(targets)
if not targets then return false end
local valid = {}
for _, t in ipairs(targets) do
if t.part and t.part:IsDescendantOf(workspace) and isAlive(t.mob) then
valid[#valid + 1] = t
end
end
if #valid == 0 then return false end
-- จำกัดจังหวะตีรวมทุกลูป กันส่งซ้อนกันจนเซิร์ฟหน่วง
if os.clock() - LastSwingAt < L.AttackCfg.DelayMs / 1000 * 0.9 then return true end
LastSwingAt = os.clock()
local sender = getHitSender()
L.ComboIndex = L.ComboIndex % 3 + 1
local ok = false
for from = 1, #valid, MaxHitsPerCall do
local primary = valid[from].part
local extra = {}
for j = from + 1, math.min(from + MaxHitsPerCall - 1, #valid) do
extra[#extra + 1] = { valid[j].mob, valid[j].part }
end
local sent = pcall(function()
L.RegisterAttack:FireServer(0.5, L.ComboIndex)
if not (sender and pcall(sender, primary, extra)) then
L.RegisterHit:FireServer(primary, extra, nil, L.HitToken)
end
end)
ok = ok or sent
end
return ok
end
function FastAttack()
local char = L.LocalPlayer.Character
local root = getCharacterRoot()
if not char or not root then return false end
if not char:FindFirstChildOfClass("Tool") then return false end
if os.clock() - (NetCheckedAt or -math.huge) > 5 then
NetCheckedAt = os.clock()
local modules = L.ReplicatedStorage:FindFirstChild("Modules")
NetOk = modules ~= nil and modules:FindFirstChild("Net") == L.Net
end
if not NetOk or not workspace:FindFirstChild("Enemies") then return false end
local t = L.AttackTarget
local hasTarget = t ~= nil and t.Parent ~= nil and isAlive(t)
if hasTarget and char:FindFirstChildOfClass("Tool").ToolTip == "Gun" then
return gunAttackRemotes(getHitPart(t))
end
local targets = collectTargets(nil, hasTarget)
if not targets then return false end
local burst = L.AttackCfg.Fast and L.MultiAttack.Burst or 1
for _ = 1, burst do
swing(targets)
end
return true
end
L.attackLoopId = (L.env.CrystalAttackLoop or 0) + 1
L.env.CrystalAttackLoop = L.attackLoopId
task.spawn(function()
	local lastWarn = 0
	while L.env.CrystalAttackLoop == L.attackLoopId do
		local ok, err = pcall(function()
			if HopBusy then return end -- หยุดตอนย้ายเซิร์ฟ
			-- ตีเมื่อเปิดปุ่มออโต้ฟาร์มอย่างใดอย่างหนึ่ง
			if not(L.FarmEnabled or L.BossFarmEnabled or L.AutoSecondSeaEnabled or AutoThirdSeaEnabled
				or AutoSaberEnabled or RaidEnabled or AutoRengokuEnabled or SwordActive or EventActive or FactoryActive)then return end
			-- ตีเฉพาะตอนมาถึงมอนแล้ว ระหว่างบินไม่ตี
			local myRoot = getCharacterRoot()
			local part = hasValidCombatTarget(L.AttackTarget) and getHitPart(L.AttackTarget)
			if not myRoot or not part then return end
			local reach = Vector3.new(L.FarmOffsetX, L.FarmHeightOffset, L.FarmOffsetZ).Magnitude + 20
			if (myRoot.Position - part.Position).Magnitude > reach then return end
			if MasteryEnabled and L.FarmEnabled and hasValidCombatTarget(L.AttackTarget) then
				masteryAttack()
				return
			end
			if L.AttackTarget and not L.SecondSeaBusyKey then equipWeapon(L.AttackTarget) end
			local char = L.LocalPlayer.Character
			local tool = char and char:FindFirstChildOfClass("Tool")
			if not tool then return end
			-- ฟาร์มเควส: ตีเฉพาะมอนในเควส (โหมด Nearest บอส และอีเวนต์ ตีตามปกติ)
			local only = nil
			if L.FarmEnabled and L.FarmCfg.Mode ~= "Nearest" and not (L.BossFarmEnabled or L.AutoSecondSeaEnabled or AutoThirdSeaEnabled
				or AutoSaberEnabled or RaidEnabled or AutoRengokuEnabled or SwordActive or EventActive or FactoryActive) then
				if not L.NameM then return end
				only = L.NameM
			end
			local targets = collectTargets(only, true)
			if not targets then return end
			if tool.ToolTip == "Gun" then
				gunTap()
			else
				for _=1,getBurstCount() do swing(targets) end
			end
		end)
		if not ok and os.clock() - lastWarn > 5 then
			lastWarn = os.clock()
			warn("[Crystal] attack loop error:", err)
		end
		local delay = L.AttackCfg.Fast and math.max(L.AttackCfg.DelayMs / 1000, 0.03) or 0.5
		local t0 = os.clock()
		repeat task.wait() until os.clock() - t0 >= delay
	end
end)
L.SeaLockedUntil={}
function tryTravelToExpectedSea(myRun)
	return false
end
function nearestFarmStep(myRun)
	local root=getCharacterRoot()
	local hum=getHumanoid()
	if not root or not hum or hum.Health<=0 then return end
	L.FarmMobName=nil
	L.NameM=nil
	L.PosMon=nil
	local mob=L.AttackTarget -- ตีตัวเดิมจนตาย ไม่สลับเป้าไปมา
	if not(mob and mob.Parent and isEnemyMob(mob)and getHitPart(mob))
		or(Blacklist[mob] and Blacklist[mob]>os.clock())then
		mob=findNearestMob(nil)
	end
	local part=mob and getHitPart(mob)
	if not part or(Blacklist[mob] and Blacklist[mob]>os.clock())then
		L.AttackTarget=nil
		return
	end
	setNoclip(true)
	ensureHoverVelocity(root)
	L.AttackTarget=mob
	equipWeapon(mob)
	local hoverCF=CFrame.new(part.Position+farmOffset())
	Combat.approach(hoverCF,4,function()
		return not L.FarmEnabled or myRun~=L.FarmRun or not isAlive(mob)or L.FarmCfg.Mode~="Nearest"
	end)
end
function farmLoopInner(myRun)
	while L.FarmEnabled and myRun==L.FarmRun do
		if FactoryBusy or BoltPending then
			if os.clock()-(L.env.CrystalPauseLog or 0)>10 then
				L.env.CrystalPauseLog=os.clock()
				warn("[Crystal] ฟาร์มถูกพัก: "..(BoltPending and "กำลังทำเควส Electro" or "โรงงาน/Auto Get กำลังทำงาน"))
			end
		end
		if FactoryBusy then task.wait(0.3)continue end
		if L.FarmCfg.Mode=="Nearest"then
			nearestFarmStep(myRun)
			task.wait()
			continue
		end
		if tryTravelToExpectedSea(myRun)then
			task.wait(1)
			continue
		end
		local quest=getQuestForLevel()
		L.FarmMobName=quest and quest.MobName or nil
		L.NameM=L.FarmMobName
		local qInfo=quest and getQuestEntry(quest.QuestName)
		FarmAnchor=quest and((qInfo and qInfo.Pos)or L.QuestGoalCache[quest.QuestName])or nil
		if LastPullMobName ~=L.NameM then
			LastPullMobName=L.NameM
			clearPullState()
		end
		local root=getCharacterRoot()
		local hum=getHumanoid()
		if root and hum and hum.Health>0 and quest then
			setNoclip(true)
			ensureHoverVelocity(root)
			local questKey=quest.QuestName .. ":" .. tostring(quest.QuestId)
			local active=hasActiveQuest()
			if L.ActiveQuestKey and L.ActiveQuestKey ~=questKey and active then
				invoke(3,"AbandonQuest")
				L.ActiveQuestKey=nil
				invalidateQuestCache()
				task.wait(0.4)
				active=hasActiveQuest(true)
			end
			if active and quest.QuestName ~="MarineQuest3" and(L.QuestMismatchCount[questKey] or 0)<2 and os.clock()- L.LastMismatchCheck>1
			and(L.ActiveQuestKey ~=questKey or os.clock()- L.LastQuestAttempt>5)then
				L.LastMismatchCheck=os.clock()
				if not questTextMatches(quest)then
					L.QuestMismatchCount[questKey]=(L.QuestMismatchCount[questKey] or 0)+1
					invoke(3,"AbandonQuest")
					L.ActiveQuestKey=nil
					invalidateQuestCache()
					task.wait(0.4)
					active=hasActiveQuest(true)
				end
			end
			if not active then
				L.AttackTarget=nil
				L.PosMon=nil
				L.ActiveQuestKey=nil
				local goal=getQuestNpcDirectGoal(quest)
				logDest("รับเควส "..quest.QuestName,goal)
				if goal then
					while L.FarmEnabled and myRun==L.FarmRun and not hasActiveQuest()do
						local rNow=getCharacterRoot()
						if not rNow then break end
						goal=getQuestNpcDirectGoal(quest)or goal
						local distToGoal=(rNow.Position - goal).Magnitude
						if distToGoal>3 then
							Move.to(CFrame.new(goal),function()
								return not L.FarmEnabled or myRun ~=L.FarmRun or hasActiveQuest()
							end)
						else
							ensureHoverVelocity(rNow)
							rNow.AssemblyLinearVelocity=Vector3.zero
							break
						end
						task.wait()
					end
					local r2=getCharacterRoot()
					local atGoal=r2 and(r2.Position - goal).Magnitude<=30
					if atGoal and not L.QuestIslandSince[questKey] then
						L.QuestIslandSince[questKey]=os.clock()
					end
					local islandTimeout=L.QuestIslandSince[questKey] and os.clock()- L.QuestIslandSince[questKey]>0.5
					if L.FarmEnabled and myRun==L.FarmRun and(atGoal or islandTimeout)and(os.clock()- L.LastQuestAttempt)>L.QuestRetryDelay then
						L.LastQuestAttempt=os.clock()
						L.QuestNpcVisited[questKey]=true
						invoke(3,"StartQuest",quest.QuestName,quest.QuestId)
						L.QuestIslandSince[questKey]=nil
						L.ActiveQuestKey=questKey
						invalidateQuestCache()
						L.QuestStartFails+=1
						if L.QuestStartFails>=3 and not L.QuestDetectBroken then
							L.QuestDetectBroken=true
						end
						task.wait(0.05)
					end
				end
				active=hasActiveQuest(true)
			else
				L.ActiveQuestKey=L.ActiveQuestKey or questKey
			end
			if L.FarmEnabled and myRun==L.FarmRun and not active then
				L.AttackTarget=nil
				L.PosMon=nil
			end
			if L.FarmEnabled and myRun==L.FarmRun and active then
				local mob=pickTarget(quest.MobName)
				local mobRoot=mob and getHitPart(mob)
				if mob and mobRoot then
					root=getCharacterRoot()
					if root then
						-- กันบินไปกลับ: เป้าเดิมเด้งออกไปชั่วครู่ ไม่ต้องบินตาม
						local aim,now=mobRoot.Position,os.clock()
						if HoverMob==mob and(aim-HoverAim).Magnitude>15 then
							AwaySince=AwaySince or now
							if now-AwaySince<1.5 then aim=HoverAim else HoverAim,AwaySince=aim,nil end
						else
							HoverMob,HoverAim,AwaySince=mob,aim,nil
						end
						local hoverPos=aim+farmOffset()
						logDest("ตีมอน "..mob.Name,hoverPos)
						local _,yaw,_=root.CFrame:ToEulerAnglesYXZ()
						local hoverCF=CFrame.new(hoverPos)*CFrame.Angles(0,yaw,0)
						local dist=(root.Position - hoverPos).Magnitude
						L.AttackTarget=mob
						LastMobSeen=LastMobSeen or{}
						LastMobSeen[quest.MobName]={pos=mobRoot.Position,t=os.clock()}
						local holder=FirstMob and L.Gathered[FirstMob] and isEnemyMob(FirstMob)
						and FirstMob:FindFirstChild("HumanoidRootPart")
						L.PosMon=holder and holder.CFrame or nil
						equipWeapon(mob)
						Combat.approach(hoverCF,4,function()
							return not isAlive(mob)or(FirstMob ~=nil and FirstMob ~=mob)or not hasActiveQuest()
						end)
					end
				else
					L.AttackTarget=nil
					L.PosMon=nil
					-- บินวนรอมอนตามจุดเกิดในเขตเควส (แวะจุดละ 1 วินาที)
					local waitPos=getPatrolPos(quest.MobName,1)or getExactSpawnPos(quest)
					logDest("รอมอน "..quest.MobName,waitPos)
					root=getCharacterRoot()
					if waitPos and root then
						if(root.Position - waitPos).Magnitude>8 then
							local lastLook=0
							Move.to(CFrame.new(waitPos),function()
								local t=os.clock()
								if t - lastLook<0.2 then return false end
								lastLook=t
								return not hasActiveQuest()or #getAliveMobs(quest.MobName)>0
							end)
						else
							ensureHoverVelocity(root)
						end
					end
				end
			end
		end
		task.wait()
	end
	if myRun==L.FarmRun then
		L.FarmMobName=nil
		L.AttackTarget=nil
		L.NameM=nil
		L.PosMon=nil
		clearPullState()
		if not L.AutoSecondSeaEnabled then
			setFlyHighlight(false)
			Move.stop()
		end
	end
end
function farmLoop(myRun)
	local lastWarn=0
	while L.FarmEnabled and myRun==L.FarmRun do
		local ok,err=pcall(farmLoopInner,myRun)
		if ok then return end
		if os.clock()- lastWarn>5 then
			lastWarn=os.clock()
		end
		L.IsFlying=false
		task.wait(0.5)
	end
end
L.DetectiveFallbackPos=Vector3.new(4850.5,7.2,716.8)
L.IceAdmiralFallbackPos=Vector3.new(1347.0,38.0,-1325.0)
L.IceDoorCFrame=CFrame.new(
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
	local char=L.LocalPlayer.Character
	local backpack=L.LocalPlayer:FindFirstChild("Backpack")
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
	local char=L.LocalPlayer.Character
	local keyTool=findKeyTool()
	if not hum or not char or not keyTool then return false end
	if keyTool.Parent ~=char then
		Equip.tool(keyTool)
	end
	return true
end
function isSecondSeaQuestCompleted(force)
	if L.Sea ~=1 then
		L.SecondSeaDone=true
		return true
	end
	if L.SecondSeaDone and not force then
		return true
	end
	local now=os.clock()
	if not force and now - L.LastProgressCheck<5 then
		return L.CachedProgress==2 or L.CachedProgress==true
	end
	L.LastProgressCheck=now
	local ok,res=invoke(4,"DressrosaQuestProgress","Detective")
	if ok then
		L.CachedProgress=res
		if res==2 or res==true or(type(res)=="string" and(string.lower(res)=="done" or string.lower(res)=="completed"))then
			L.SecondSeaDone=true
			return true
		end
	end
	return false
end
function travelToDetective(runId)
	local detPos=L.DetectiveFallbackPos
	local root=getCharacterRoot()
	if root and(root.Position - detPos).Magnitude>10 then
		Move.to(CFrame.new(detPos+Vector3.new(0,3,0)),function()
			return not L.AutoSecondSeaEnabled or runId ~=L.AutoSecondSeaRun or isSecondSeaQuestCompleted(false)
		end)
	end
end
function unlockIceDoorWithKey(runId)
	local keyTool=findKeyTool()
	local door=getIceDoor()
	if not keyTool and isDoorOpen(door)then
		return true
	end
	L.SecondSeaBusyKey=true
	local tStart=os.clock()
	local lastReEquip=0
	local unlocked=false
	while L.AutoSecondSeaEnabled and runId==L.AutoSecondSeaRun and os.clock()- tStart<45 do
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
			if(root.Position - L.IceDoorCFrame.Position).Magnitude>5 then
				if keyTool then
					equipKey()
				end
				Move.to(L.IceDoorCFrame,function()
					local d=getIceDoor()
					return not L.AutoSecondSeaEnabled or runId ~=L.AutoSecondSeaRun or(isDoorOpen(d)and not findKeyTool())
				end)
			else
				ensureHoverVelocity(root)
				root.AssemblyLinearVelocity=Vector3.zero
				Move.snap(L.IceDoorCFrame)
				updateHoverPosition(root)
				if keyTool and os.clock()- lastReEquip>=3 then
					lastReEquip=os.clock()
					local hum=getHumanoid()
					if hum then
						pcall(function()hum:UnequipTools()end)
						task.wait(0.25)
						keyTool=findKeyTool()
						if keyTool then
							Equip.tool(keyTool)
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
	L.SecondSeaBusyKey=false
	return unlocked or isDoorOpen(getIceDoor())
end
function doSecondSeaQuest(runId)
	if L.Sea ~=1 or getPlayerLevel()<700 then return end
	if isSecondSeaQuestCompleted(false)then return end
	L.SecondSeaBusyKey=false
	local progress=L.CachedProgress
	if progress==nil then
		local ok,res=invoke(4,"DressrosaQuestProgress","Detective")
		if ok then
			progress=res
			L.CachedProgress=res
		end
	end
	if progress==2 then
		L.SecondSeaDone=true
		return
	end
	if progress ~=1 then
		travelToDetective(runId)
		if not L.AutoSecondSeaEnabled or runId ~=L.AutoSecondSeaRun then return end
		invoke(4,"DressrosaQuestProgress","Detective")
		task.wait(0.6)
	end
	if isSecondSeaQuestCompleted(false)then return end
	if findKeyTool()or not isDoorOpen(getIceDoor())then
		unlockIceDoorWithKey(runId)
		task.wait(0.4)
	end
	if not L.AutoSecondSeaEnabled or runId ~=L.AutoSecondSeaRun or isSecondSeaQuestCompleted(false)then return end
	local tStart=os.clock()
	local defeatedBoss=false
	while L.AutoSecondSeaEnabled and runId==L.AutoSecondSeaRun and os.clock()- tStart<180 do
		local boss=findIceAdmiral()
		local root=getCharacterRoot()
		if not boss then
			L.AttackTarget=nil
			local waitCF=CFrame.new(L.IceAdmiralFallbackPos+Vector3.new(0,L.FarmHeightOffset,0))
			if root and(root.Position - waitCF.Position).Magnitude>16 then
				Move.to(waitCF,function()
					return not L.AutoSecondSeaEnabled or runId ~=L.AutoSecondSeaRun or findIceAdmiral()~=nil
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
				local hoverCF=CFrame.new(part.Position+farmOffset())
				Combat.approach(hoverCF,6,function()
					return not L.AutoSecondSeaEnabled or runId ~=L.AutoSecondSeaRun or not isAlive(boss)
				end)
				L.AttackTarget=boss
				equipWeapon(boss)
				local targets=collectTargets("Ice Admiral",true)
				if targets then
					swing(targets)
				end
				local hum=boss:FindFirstChildOfClass("Humanoid")
				if not hum or hum.Health<=0 then
					defeatedBoss=true
				end
			end
			task.wait()
		end
	end
	L.AttackTarget=nil
	if not L.AutoSecondSeaEnabled or runId ~=L.AutoSecondSeaRun then return end
	travelToDetective(runId)
	if not L.AutoSecondSeaEnabled or runId ~=L.AutoSecondSeaRun then return end
	invoke(4,"DressrosaQuestProgress","Detective")
	L.SecondSeaDone=true
	task.wait(0.8)
	invoke(5,"TravelDressrosa")
end
L.Logic.AutoHaki=function(v)
	L.AutoHakiEnabled=v
	L.AutoHakiRun+=1
	local myRun=L.AutoHakiRun
	if not v then return end
	task.spawn(function()
		while L.AutoHakiEnabled and myRun==L.AutoHakiRun do
			pcall(function() -- error รอบเดียวไม่ทำให้ลูปตาย
			local char=L.LocalPlayer.Character
			if char and char:FindFirstChild("HumanoidRootPart")and not char:FindFirstChild("HasBuso")then
				invoke(3,"Buso")
			end
			end)
			task.wait(1)
		end
	end)
end
L.Logic.FarmToggle=function(v)
	PreGatherRun=nil
	L.FarmEnabled=v
	L.FarmRun+=1
	local myRun=L.FarmRun
	if not v then
		L.FarmMobName=nil
		L.AttackTarget=nil
		L.NameM=nil
		L.PosMon=nil
		local pulled={}
		for mob in pairs(OrigCF)do pulled[#pulled+1]=mob end
		for _,mob in ipairs(pulled)do
			pcall(restoreMob,mob)
			Blacklist[mob]=nil
		end
		clearPullState()
		if not L.AutoSecondSeaEnabled then
			setFlyHighlight(false)
			Move.stop()
		end
		return
	end
	L.QuestNpcVisited={}
	L.QuestIslandSince={}
	L.QuestMismatchCount={}
	task.spawn(function()
		tryTravelToExpectedSea(myRun)
		if L.FarmEnabled and myRun==L.FarmRun then
			farmLoop(myRun)
		end
	end)
end
function masteryHighTargets()
	local t=L.AttackTarget
	if not hasValidCombatTarget(t)then return nil,nil end
	local all=collectTargets(t.Name,true)
	local high={}
	for _,e in ipairs(all or {})do
		local hum=e.mob:FindFirstChildOfClass("Humanoid")
		if hum and hum.Health/hum.MaxHealth*100>MasteryHealth then high[#high+1]=e end
	end
	return high,all
end
function masteryWeapon()
	local high,all=masteryHighTargets()
	MasteryFinishing=all~=nil and #high==0
	if MasteryFinishing then return MasteryType end
	return L.SelectedToolTip=="Sword" and "Sword" or "Melee"
end
L.MasteryLastLog=0
-- ยิงปืนด้วยรีโมทอย่างเดียว
function gunTap()
	local part=L.AttackTarget and getHitPart(L.AttackTarget)
	if not part then return end
	local sent=gunAttackRemotes(part)
	if sent and os.clock()-GunLastDebug>5 then
		GunLastDebug=os.clock()
		print("[Crystal] gun: ส่งรีโมทยิง "..L.AttackTarget.Name)
	end
end
function masteryAttack()
	local equipped=equipWeapon(L.AttackTarget)
	if os.clock()-L.MasteryLastLog>5 then
		L.MasteryLastLog=os.clock()
		local c=L.LocalPlayer.Character
		local held=c and c:FindFirstChildOfClass("Tool")
		local h=L.AttackTarget and L.AttackTarget:FindFirstChildOfClass("Humanoid")
	end
	if not equipped then return end
	local high=masteryHighTargets()
	if not high then return end
	if not MasteryFinishing then
		if #high>0 then
			for _=1,getBurstCount() do swing(high)end
		end
		return
	end
	local char=L.LocalPlayer.Character
	local root=getCharacterRoot()
	local tool=char and char:FindFirstChildOfClass("Tool")
	local part=getHitPart(L.AttackTarget)
	if not root or not tool or tool.ToolTip~=MasteryType or not part then return end
	local ok,err=pcall(function()
		if MasteryType=="Gun" then
			gunTap()
		else
			local click=tool:FindFirstChild("LeftClickRemote")
			if click then click:FireServer((part.Position-root.Position).Unit,1)else swing(high)end
		end
	end)
	if not ok then end
end
L.MasteryStartedFarm=false
L.Logic.AutoMastery=function(v)
	MasteryEnabled=v
	MasteryFinishing=false
	L.QuestChoice=nil
	L.LastEquip=0
	if v then
		task.defer(function()
			if MasteryEnabled and not L.FarmEnabled then
				L.MasteryStartedFarm=true
				L.Logic.FarmToggle(true)
			end
		end)
	elseif L.MasteryStartedFarm then
		L.MasteryStartedFarm=false
		L.Logic.FarmToggle(false)
	end
end
function hasRaidChip()
	for _,c in ipairs({L.LocalPlayer.Character,L.LocalPlayer:FindFirstChild("Backpack")})do
		if c and c:FindFirstChild("Special Microchip")then return true end
	end
	return false
end
function raidIsland()
	local root=getCharacterRoot()
	local origin=workspace:FindFirstChild("_WorldOrigin")
	local locations=origin and origin:FindFirstChild("Locations")
	if not root or not locations then return nil end
	local best,bestNum=nil,0
	for _,loc in ipairs(locations:GetChildren())do
		local n=tonumber(string.match(loc.Name,"^Island (%d)$"))
		if n and n>bestNum and loc:IsA("BasePart")and(loc.Position-root.Position).Magnitude<3000 then
			best,bestNum=loc,n
		end
	end
	return best
end
function auraAttack()
	local targets=collectTargets(nil,true)
	local char=L.LocalPlayer.Character
	local hum=getHumanoid()
	if not targets or not char or not hum then return end
	local wanted=L.SelectedToolTip=="Sword" and "Sword" or "Melee"
	local held=char:FindFirstChildOfClass("Tool")
	if not held or held.ToolTip~=wanted then
		Equip.byTooltip(wanted)
	end
	for _=1,getBurstCount() do swing(targets)end
end
function killAuraMobs()
	local enemies=workspace:FindFirstChild("Enemies")
	if not enemies then return end
	for _,mob in ipairs(enemies:GetChildren())do
		local hum=mob:FindFirstChildOfClass("Humanoid")
		local part=hum and getHitPart(mob)
		if part and hum.Health>0 and not L.Players:GetPlayerFromCharacter(mob)
		and(not isnetworkowner or isnetworkowner(part))then
			hum.Health=0
		end
	end
end
L.Logic.KillAura=function(v)
	KillAuraEnabled=v
	KillAuraRun+=1
	local run=KillAuraRun
	if not v then return end
	task.spawn(function()
		while KillAuraEnabled and run==KillAuraRun do
			local ok,err=pcall(function()
				if FactoryBusy or HopBusy then return end
				if not(L.FarmEnabled or L.BossFarmEnabled or L.AutoSecondSeaEnabled or AutoThirdSeaEnabled or RaidEnabled)then
					auraAttack()
				end
				local island=raidIsland()
				local early=island and(tonumber(string.match(island.Name,"%d+"))or 0)<3
				if not(MasteryEnabled and L.FarmEnabled)and not RaidEnabled and not early then killAuraMobs()end
			end)
			if not ok then task.wait(2)end
			task.wait(0.1)
		end
	end)
end
BountyKenCache={}
BountyKenLogged={}
function hasKen(char)
	if not char then return false end
	local now=os.clock()
	local c=BountyKenCache[char]
	if c and now-c.at<0.25 then return c.on end
	local function isKenName(name)
		return name=="Ken" or name=="KenActive" or name=="KenHighlight" or name=="KenOn"
			or string.find(string.lower(name),"observation",1,true)~=nil
	end
	local found=nil
	for name,value in pairs(char:GetAttributes())do
		if isKenName(name)and value==true then found="attr:"..name break end
	end
	if not found then
		for _,child in ipairs(char:GetChildren())do
			if isKenName(child.Name)and(not child:IsA("ValueBase")or child.Value==true)then found="child:"..child.Name break end
		end
	end
	BountyKenCache[char]={at=now,on=found~=nil}
	if found and not BountyKenLogged[found]then
		BountyKenLogged[found]=true
	end
	return found~=nil
end
BountySpawnAt=setmetatable({},{__mode="k"})
if L.env.CrystalSpawnConns then
	for _,c in ipairs(L.env.CrystalSpawnConns)do pcall(function()c:Disconnect()end)end
end
L.env.CrystalSpawnConns={}
function trackSpawn(plr)
	if plr==L.LocalPlayer then return end
	if plr.Character then BountySpawnAt[plr]=os.clock()-60 end
	table.insert(L.env.CrystalSpawnConns,plr.CharacterAdded:Connect(function()BountySpawnAt[plr]=os.clock()end))
end
for _,plr in ipairs(L.Players:GetPlayers())do trackSpawn(plr)end
table.insert(L.env.CrystalSpawnConns,L.Players.PlayerAdded:Connect(trackSpawn))
BountyPvpLogged={}
function isPvpOff(plr,char)
	for _,holder in ipairs({plr,char})do
		for name,value in pairs(holder:GetAttributes())do
			local l=string.lower(name)
			if string.find(l,"pvp",1,true)then
				local off=(string.find(l,"disabled",1,true)and value==true)or(string.find(l,"enabled",1,true)and value==false)
				if off then
					if not BountyPvpLogged[name]then BountyPvpLogged[name]=true end
					return true
				end
			end
		end
		for _,child in ipairs(holder:GetChildren())do
			local l=string.lower(child.Name)
			if child:IsA("BoolValue")and string.find(l,"pvp",1,true)then
				local off=(string.find(l,"disabled",1,true)and child.Value==true)or(string.find(l,"enabled",1,true)and child.Value==false)
				if off then
					if not BountyPvpLogged[child.Name]then BountyPvpLogged[child.Name]=true end
					return true
				end
			end
		end
	end
	return false
end
BountyLevelRatio=0.77
function levelOutOfRange(plr)
	local data=plr:FindFirstChild("Data")
	local lv=data and data:FindFirstChild("Level")
	local theirs=lv and tonumber(lv.Value)
	if not theirs or theirs<=0 then return false end
	local mine=getPlayerLevel()
	return math.min(mine,theirs)/math.max(mine,theirs)<BountyLevelRatio
end
function isBountyBlocked(plr,char)
	return(os.clock()-(BountySpawnAt[plr]or -math.huge))<8 or levelOutOfRange(plr)or isInSafeZone(char)or isPvpOff(plr,char)
end
BountySafeWarned=false
function isInSafeZone(char)
	local part=char and getHitPart(char)
	if not part then return false end
	local origin=workspace:FindFirstChild("_WorldOrigin")
	local zones=origin and origin:FindFirstChild("SafeZones")
	if not zones then
		if not BountySafeWarned then
			BountySafeWarned=true
		end
		return false
	end
	local pos=part.Position
	for _,zone in ipairs(zones:GetChildren())do
		if zone:IsA("BasePart")then
			local rel=zone.CFrame:PointToObjectSpace(pos)
			local h=zone.Size/2
			if math.abs(rel.X)<=h.X and math.abs(rel.Y)<=h.Y and math.abs(rel.Z)<=h.Z then
				return true
			end
		end
	end
	return false
end
L.Logic.JoinTeam=function(team)
	task.spawn(function()invoke(5,"SetTeam",team)end)
end
FactoryPos=Vector3.new(448.47,199.36,-441.39)
function findFactoryCore()
	for _,folder in ipairs({workspace:FindFirstChild("Enemies"),L.ReplicatedStorage})do
		local core=folder and folder:FindFirstChild("Core")
		if core and core:IsA("Model")and isAlive(core)then return core end
	end
	return nil
end
function endFactory()
	if not FactoryActive then return end
	FactoryActive,FactoryBusy=false,false
	L.AttackTarget=nil
	L.LastEquip=0
	if not isAnyAutomationActive()then Move.stop()end
end
function strikeBoss(mob,part,root,hum)
	local char=L.LocalPlayer.Character
	local tool=char:FindFirstChildOfClass("Tool")
	if not tool or tool.ToolTip~=L.SelectedToolTip then
		tool=Equip.byTooltip(L.SelectedToolTip)or tool
	end
	if not tool then return end
	if tool.ToolTip=="Blox Fruit" then
		local click=tool:FindFirstChild("LeftClickRemote")
		if click then click:FireServer((part.Position-root.Position).Unit,1)end
	end
	for _=1,getBurstCount()do swing({{mob=mob,part=part,dist=0}})end
end
function factoryStep(run)
	local function stopped()return not AutoFactoryEnabled or run~=AutoFactoryRun end
	local core=L.Sea==2 and not RaidEnabled and findFactoryCore()
	if not core then return endFactory()end
	local root,hum=getCharacterRoot(),getHumanoid()
	if not root or not hum or hum.Health<=0 then return end
	if not FactoryActive then
		FactoryActive,FactoryBusy=true,true
		FactoryThread=coroutine.running()
		L.AttackTarget,L.NameM,L.PosMon=nil,nil,nil
		clearPullState()
		task.wait(0.3) -- รอให้ระบบอื่นหยุดบินก่อน
		return
	end
	setNoclip(true)
	ensureHoverVelocity(root)
	local part=core.Parent==workspace:FindFirstChild("Enemies")and(getHitPart(core)or core:FindFirstChildWhichIsA("BasePart",true))
	L.AttackTarget=part and core or nil
	local goal=part and part.Position+farmOffset()or FactoryPos
	if not Combat.approach(CFrame.new(goal),6,function()return stopped()or not isAlive(core)end)then return end
	if not part then return end
	strikeBoss(core,part,root,hum)
end
;(function() -- แยก scope กันเกินลิมิต local
local RengokuRun=0
local function rengokuKey()
	for _,box in ipairs({L.LocalPlayer.Character,L.LocalPlayer:FindFirstChild("Backpack")})do
		local key=box and box:FindFirstChild("Hidden Key")
		if key then return key end
	end
end
local ownedAt,owned=-math.huge,false
local function hasRengoku()
	for _,box in ipairs({L.LocalPlayer.Character,L.LocalPlayer:FindFirstChild("Backpack")})do
		if box and box:FindFirstChild("Rengoku")then return true end
	end
	if not owned and os.clock()-ownedAt>=10 then
		ownedAt=os.clock()
		local ok,inv=invoke(5,"getInventory")
		if ok and type(inv)=="table" then
			for _,item in pairs(inv)do
				if type(item)=="table" and item.Name=="Rengoku" then owned=true end
			end
		end
	end
	return owned
end
local KEY_MOBS={"Snow Lurker","Arctic Warrior"}
local PULL_RANGE=350
local rengokuTarget=nil
local function isKeyMob(m)
	for _,name in ipairs(KEY_MOBS)do
		if sameMobName(m.Name,name)then return isEnemyMob(m)and getHitPart(m)~=nil end
	end
	return false
end
local function releaseTarget()
	if rengokuTarget then end
	rengokuTarget=nil
end
local function rengokuStep(run,stopped)
	local root,hum=getCharacterRoot(),getHumanoid()
	if not root or not hum or hum.Health<=0 then return end
	local key=rengokuKey()
	if key then
		releaseTarget()
		L.AttackTarget=nil
		local door=CFrame.new(6571.12,299.23,-6967.84)
		Move.to(door,stopped)
		if not stopped()and(getCharacterRoot().Position-door.Position).Magnitude<15 then
			Equip.tool(key)
			task.wait(1)
		end
		return
	end
	local mob=rengokuTarget
	if not(mob and isKeyMob(mob))then
		releaseTarget()
		mob=nil
		local best=math.huge
		for _,m in ipairs(workspace.Enemies:GetChildren())do
			local d=isKeyMob(m)and(getHitPart(m).Position-root.Position).Magnitude
			if d and d<best then mob,best=m,d end
		end
		rengokuTarget=mob
	end
	if not mob then
		L.AttackTarget=nil
		Move.to(CFrame.new(5439.72,84.42,-6715.16),stopped)
		return task.wait(0.5)
	end
	L.AttackTarget=mob
	equipWeapon(mob)
	local goal=CFrame.new(getHitPart(mob).Position+farmOffset())
	Move.to(goal,function()return stopped()or not isAlive(mob)end)
	if stopped()or not isKeyMob(mob)then return end
	local targets={}
	for _,t in ipairs(collectTargets(nil,true)or{})do
		if isKeyMob(t.mob)then targets[#targets+1]=t end
	end
	swing(targets)
end
L.Logic.AutoRengoku=function(v)
	AutoRengokuEnabled=v
	RengokuRun+=1
	local run=RengokuRun
	releaseTarget()
	if not v then
		L.AttackTarget=nil
		Move.stop()
		return
	end
	if L.Sea~=2 then return end
	local function stopped()return run~=RengokuRun or FactoryBusy==true end
	task.spawn(function()
		while run==RengokuRun do
			local target=rengokuTarget
			if target and not stopped()and not(L.FarmEnabled or L.BossFarmEnabled or RaidEnabled)and isKeyMob(target)then
				local ok,err=pcall(BringMobs,target,KEY_MOBS,PULL_RANGE)
				if not ok then task.wait(2)end
			end
			task.wait()
		end
	end)
	task.spawn(function()
		while run==RengokuRun do
			if L.Sea==2 and not stopped()and not(L.FarmEnabled or L.BossFarmEnabled or RaidEnabled)then
				if hasRengoku()then
					AutoRengokuEnabled=false
					releaseTarget()
					L.AttackTarget=nil
					Move.stop()
					break
				end
				local ok,err=pcall(rengokuStep,run,stopped)
				if not ok then task.wait(2)end
				task.wait()
			else
				releaseTarget()
				task.wait(0.5)
			end
		end
	end)
end
end)()
;(function()
local KenRun=0
local say=logOnly
L.Logic.BuyKen=function()
	if notEnoughMoney("Observation Haki")then return say("เงินไม่พอ (750,000)")end
	task.spawn(function()
		local done,res=invoke(5,"KenTalk","Buy")
		say("เกมตอบ: "..tostring(done and res))
	end)
end
local function nearestMob(root)
	local mob,best=nil,math.huge
	local enemies=workspace:FindFirstChild("Enemies")
	for _,m in ipairs(enemies and enemies:GetChildren()or{})do
		local part=isAlive(m)and getHitPart(m)
		local d=part and(part.Position-root.Position).Magnitude
		if d and d<best then mob,best=m,d end
	end
	return mob
end
L.Logic.AutoKen=function(v)
	AutoKenEnabled=v
	KenRun+=1
	local run=KenRun
	if not v then
		if not isAnyAutomationActive()then Move.stop()end
		return
	end
	local function stopped()return run~=KenRun end
	task.spawn(function()
		local lastHealth,lastOn,joined=nil,0,os.clock()
		while not stopped()do
			local ok=pcall(function()
				local root,hum=getCharacterRoot(),getHumanoid()
				if not root or not hum or hum.Health<=0 then lastHealth=nil return end
				if L.FarmEnabled or L.BossFarmEnabled or RaidEnabled or TeleportActive or FactoryBusy then return end
				if os.clock()-lastOn>3 then
					lastOn=os.clock()
					L.ReplicatedStorage.Remotes.CommE:FireServer("Ken",true)
				end
				local mob=nearestMob(root)
				if not mob then lastHealth=nil return end
				local goal=getHitPart(mob).Position+Vector3.new(3,1,0)
				if not Combat.approach(CFrame.new(goal),12,function()return stopped()or not isAlive(mob)end)then lastHealth=nil return end
				L.AttackTarget=nil
				local hit=lastHealth and hum.Health<lastHealth-1
				lastHealth=hum.Health
				if hit or hum.Health<hum.MaxHealth*0.4 then
					lastHealth=nil
					Move.snap(CFrame.new(goal+Vector3.new(0,150,0)))
					if HopKenEnabled and os.clock()-joined>20 then
						hopServer()
						task.wait(10)
					else
						local untilTime=os.clock()+30
						while not stopped()and os.clock()<untilTime do task.wait(0.5)end
					end
				end
			end)
			task.wait(ok and 0.1 or 2)
		end
	end)
end
end)()
;(function()
local SaberRun=0
local said,saidAt="",0
local say=logOnly
local function stopped(run)return run~=SaberRun end
local function tool(name)
	local char,bag=L.LocalPlayer.Character,L.LocalPlayer:FindFirstChild("Backpack")
	return char and char:FindFirstChild(name)or bag and bag:FindFirstChild(name)
end
local function equip(name)
	local t,hum=tool(name),getHumanoid()
	if t and hum then Equip.tool(t)task.wait(0.5)end
	return t
end
local function quest(...)
	local done,res=invoke(5,"ProQuestProgress",...)
	return res,done
end
local function go(run,pos)
	local root=getCharacterRoot()
	if root and(root.Position-pos).Magnitude>6 then
		Move.to(CFrame.new(pos),function()return stopped(run)end)
		root=getCharacterRoot()
	end
	return not stopped(run)and root~=nil and(root.Position-pos).Magnitude<=15
end
local function touch(run,part)
	if not part or not go(run,part.Position)then return end
	Move.stop()
	local root=getCharacterRoot()
	Move.snap(part.CFrame+Vector3.new(0,3,0))
	task.wait(0.3)
	Move.snap(part.CFrame)
	if firetouchinterest then
		firetouchinterest(root,part,0)
		task.wait(0.1)
		firetouchinterest(root,part,1)
	end
	task.wait(0.7)
end
local function fight(run,name,fallback)
	local mob=findThirdMob(name)
	if not mob then
		say("รอบอส "..name.." เกิด")
		go(run,fallback)
		return
	end
	say("กำลังตี "..name)
	while not stopped(run)and isAlive(mob)do
		local root,part=getCharacterRoot(),getHitPart(mob)
		if not root or not part then break end
		local goal=part.Position+farmOffset()
		local near=(root.Position-goal).Magnitude<=6
		L.AttackTarget=near and mob or nil
		Combat.approach(CFrame.new(goal),6,function()return stopped(run)or not isAlive(mob)end)
		if near then equipWeapon(mob)end
		task.wait(0.1)
	end
	L.AttackTarget=nil
end
local function gone(btn)
	return not btn.Parent or not btn:FindFirstChild("TouchInterest")
end
local function touchPlate(run,btn)
	local root=getCharacterRoot()
	if not root then return end
	if(root.Position-btn.Position).Magnitude>6 then
		Move.to(CFrame.new(btn.Position+Vector3.new(0,3,0)),function()return stopped(run)or gone(btn)end)
		root=getCharacterRoot()
	end
	if stopped(run)or gone(btn)or not root then return end
	Move.stop()
	Move.snap(btn.CFrame+Vector3.new(0,3,0))
	if firetouchinterest then
		firetouchinterest(root,btn,0)
		firetouchinterest(root,btn,1)
	end
	local t0=os.clock()
	while not gone(btn)and not stopped(run)and os.clock()-t0<1 do
		task.wait()
	end
end
local function npcPosLike(keyword)
	for _,rootFolder in ipairs({workspace,L.ReplicatedStorage})do
		local folder=rootFolder:FindFirstChild("NPCs")
		for _,npc in ipairs(folder and folder:GetChildren()or{})do
			if string.find(string.lower(npc.Name),keyword,1,true)then
				if npc:IsA("Model")then return npc:GetPivot().Position end
				if npc:IsA("BasePart")then return npc.Position end
			end
		end
	end
	return nil
end
local CupPickup
local function findCupPickup()
	if CupPickup and CupPickup.Parent then return CupPickup end
	local best,bestScore
	local skip={L.LocalPlayer.Character,workspace:FindFirstChild("Enemies"),workspace:FindFirstChild("Characters")}
	for _,d in ipairs(workspace:GetDescendants())do
		local lname=string.lower(d.Name)
		if(string.find(lname,"cup",1,true)or string.find(lname,"goblet",1,true))and(d:IsA("BasePart")or d:IsA("Model"))then
			local bad=false
			for _,f in ipairs(skip)do if f and d:IsDescendantOf(f)then bad=true break end end
			if not bad then
				local part=d:IsA("Model")and(d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart",true))or d
				if part then
					local score=(d.Name=="Cup"and 0 or 5)
					if d:FindFirstAncestor("Desert")then score=score-2 end
					if not(d:FindFirstChildWhichIsA("ClickDetector",true)or d:FindFirstChildWhichIsA("ProximityPrompt",true)or d:FindFirstChildWhichIsA("TouchTransmitter",true))then score=score+3 end
					if not bestScore or score<bestScore then best,bestScore=part,score end
				end
			end
		end
	end
	CupPickup=best
	warn("[Saber] ที่เก็บถ้วย:",best and best:GetFullName()or"ไม่พบ")
	return best
end
local function grabCup(pickup)
	local root=getCharacterRoot()
	if not pickup or not root then return end
	local holder=pickup:FindFirstAncestorOfClass("Model")or pickup
	for _,d in ipairs(holder:GetDescendants())do
		if d:IsA("ClickDetector")and fireclickdetector then pcall(fireclickdetector,d)
		elseif d:IsA("ProximityPrompt")and fireproximityprompt then pcall(fireproximityprompt,d)
		elseif d:IsA("TouchTransmitter")and firetouchinterest then
			pcall(function()
				firetouchinterest(root,d.Parent,0)
				firetouchinterest(root,d.Parent,1)
			end)
		end
	end
end
local function activate(part)
	local root=getCharacterRoot()
	if not part or not root then return end
	local holder=part:FindFirstAncestorOfClass("Model")or part
	for _,d in ipairs(holder:GetDescendants())do
		if d:IsA("ClickDetector")and fireclickdetector then pcall(fireclickdetector,d)
		elseif d:IsA("ProximityPrompt")and fireproximityprompt then pcall(fireproximityprompt,d)
		elseif d:IsA("TouchTransmitter")and firetouchinterest then
			pcall(function()
				firetouchinterest(root,d.Parent,0)
				firetouchinterest(root,d.Parent,1)
			end)
		end
	end
end
local function findWaterSpot(near)
	local map=workspace:FindFirstChild("Map")
	local best,bestD
	for _,d in ipairs(map and map:GetDescendants()or{})do
		if d:IsA("BasePart")then
			local n=string.lower(d.Name)
			if string.find(n,"drip",1,true)or string.find(n,"water",1,true)then
				local dist=near and(d.Position-near).Magnitude or 0
				if(not near or dist<500)and(not bestD or dist<bestD)then best,bestD=d,dist end
			end
		end
	end
	return best
end
local function ramPart(run,part)
	if not part or not part.Parent then return end
	requestNpcStream(part.Position)
	local root=getCharacterRoot()
	if root and(root.Position-part.Position).Magnitude>8 then
		Move.to(CFrame.new(part.Position+Vector3.new(0,4,0)),function()return stopped(run)or tool("Torch")~=nil end)
	end
	local t0=os.clock()
	while not stopped(run)and part.Parent and not tool("Torch")and os.clock()-t0<2 do
		root=getCharacterRoot()
		if not root then break end
		Move.snap(part.CFrame)
		if firetouchinterest then
			firetouchinterest(root,part,0)
			firetouchinterest(root,part,1)
		end
		task.wait()
	end
end
local function jabBurn(run,burn,burnPart)
	local t0=os.clock()
	while not stopped(run)and burnPart.Parent and burnPart.CanCollide and os.clock()-t0<3 do
		local root=getCharacterRoot()
		local held=tool("Torch")
		local hum=getHumanoid()
		if not root then break end
		if held and held.Parent~=L.LocalPlayer.Character and hum then Equip.tool(held)end
		local handle=held and held:FindFirstChild("Handle")
		Move.snap(burnPart.CFrame)
		if handle then
			pcall(function()handle.CFrame=burnPart.CFrame end)
			if firetouchinterest then
				firetouchinterest(handle,burnPart,0)
				firetouchinterest(handle,burnPart,1)
				for _,d in ipairs(burn:GetDescendants())do
					if d:IsA("BasePart")and d~=burnPart then
						firetouchinterest(handle,d,0)
						firetouchinterest(handle,d,1)
					end
				end
			end
		end
		task.wait()
	end
end
local CupFilled=false
local function step(run)
	if L.FarmEnabled or L.BossFarmEnabled or RaidEnabled then return say("ปิด auto farm ก่อน")end
	if L.Sea~=1 then return say("ต้องอยู่ Sea 1")end
	if getPlayerLevel()<200 then return say("ต้องเลเวล 200 ขึ้นไป")end
	local map=workspace:FindFirstChild("Map")
	local jungle=map and map:FindFirstChild("Jungle")
	local final=jungle and jungle:FindFirstChild("Final")
	local gate=final and final:FindFirstChild("Part")
	if not gate then
		say("กำลังไปเกาะ Jungle")
		return go(run,Vector3.new(-1612,40,150))
	end
	if gate.Transparency>0 then return fight(run,"Saber Expert",Vector3.new(-1461,45,-51))end
	local plates=jungle:FindFirstChild("QuestPlates")
	local door=plates and plates:FindFirstChild("Door")
	if door and door.CanCollide then
		local pressed=false
		for i=1,5 do
			local plate=plates:FindFirstChild("Plate"..i)
			local btn=plate and plate:FindFirstChild("Button")
			if btn and btn:FindFirstChild("TouchInterest")then
				pressed=true
				touchPlate(run,btn)
				if stopped(run)then return end
			end
		end
		if not pressed then task.wait(0.2)end
		return
	end
	local desert=map:FindFirstChild("Desert")
	local burn=desert and desert:FindFirstChild("Burn")
	local burnPart=burn and(burn:IsA("BasePart")and burn or burn:FindFirstChild("Part")or burn:FindFirstChildWhichIsA("BasePart",true))
	if burnPart and burnPart.CanCollide then
		if not equip("Torch")then
			say("กำลังไปเก็บคบเพลิง")
			local torch=jungle:FindFirstChild("Torch")or jungle:FindFirstChild("Torch",true)
			local part=torch and(torch:IsA("BasePart")and torch or torch:FindFirstChildWhichIsA("BasePart",true))
			if not part then return go(run,Vector3.new(-1610,12,163))end
			ramPart(run,part)
			return
		end
		say("กำลังจุดไฟที่ Desert")
		if go(run,burnPart.Position)then
			equip("Torch")
			jabBurn(run,burn,burnPart)
		end
		return
	end
	local sick,done=quest("SickMan")
	if not done then return say("เกมไม่ตอบ")end
	if sick~=0 then
		if not tool("Cup")then
			CupFilled=false
			local pickup=findCupPickup()
			local pos=pickup and pickup.Position or npcPosLike("sick")
			if pos then
				requestNpcStream(pos)
				go(run,pos+Vector3.new(0,3,0))
				if stopped(run)then return end
			end
			activate(pickup)
			local getRes,getDone=quest("GetCup")
			warn("[Saber] GetCup ->",getDone,getRes)
			local t0=os.clock()
			while not tool("Cup")and not stopped(run)and os.clock()-t0<3 do task.wait(0.1)end
			return
		end
		local cup=equip("Cup")
		if not cup then return end
		if not CupFilled then
			local village=getIslandPosByName("Frozen Village")or npcPosLike("sick")
			local spot=findWaterSpot(village)
			local target=spot and spot.Position or village
			if target then
				requestNpcStream(target)
				go(run,target+Vector3.new(0,3,0))
				if stopped(run)then return end
			end
			activate(spot)
			equip("Cup")
			local fillRes,fillDone=quest("FillCup",cup)
			warn("[Saber] FillCup ->",fillDone,fillRes)
			task.wait(0.3)
			CupFilled=true
		end
		local sp=npcPosLike("sick")
		if sp then
			requestNpcStream(sp)
			go(run,sp+Vector3.new(0,3,0))
			if stopped(run)then return end
		end
		local sickRes=quest("SickMan")
		warn("[Saber] SickMan ->",sickRes)
		return task.wait(0.3)
	end
	local son=quest("RichSon")
	if son==nil then
		quest("RichSon")
	elseif son==0 then
		return fight(run,"Mob Leader",Vector3.new(-2850,25,5355))
	elseif son==1 then
		say("กำลังเอา Relic ไปเปิดห้อง")
		quest("RichSon")
		task.wait(0.5)
		if equip("Relic")and go(run,Vector3.new(-1404.9,30,3.8))then
			equip("Relic")
			task.wait(1)
		end
	end
end
local SaberOwned,SaberCheckAt=false,-math.huge
local function hasSaber()
	if SaberOwned or tool("Saber")then SaberOwned=true return true end
	if os.clock()-SaberCheckAt>=5 then
		SaberCheckAt=os.clock()
		local ok,inv=invoke(5,"getInventory")
		if ok and type(inv)=="table" then
			for _,item in pairs(inv)do
				if type(item)=="table" and item.Name=="Saber" then SaberOwned=true end
			end
		end
	end
	return SaberOwned
end
local function waitFight(run,name,fallback,timeout)
	local t0=os.clock()
	while not stopped(run)and os.clock()-t0<timeout do
		if findThirdMob(name)then
			fight(run,name,fallback)
			return true
		end
		go(run,fallback)
		task.wait(1)
	end
	return false
end
local function jungleParts()
	local m=workspace:FindFirstChild("Map")
	local j=m and m:FindFirstChild("Jungle")
	local f=j and j:FindFirstChild("Final")
	local gate=f and(f:FindFirstChild("Part")or f:FindFirstChildWhichIsA("BasePart",true))
	local opened=f~=nil and f:FindFirstChild("Handle")~=nil
	return m,j,gate,opened
end
local function findBurn()
	local m=workspace:FindFirstChild("Map")
	local d=m and m:FindFirstChild("Desert")
	local b=d and d:FindFirstChild("Burn")
	local p=b and(b:IsA("BasePart")and b or b:FindFirstChild("Part")or b:FindFirstChildWhichIsA("BasePart",true))
	return b,p
end
local function runAll(run)
	if hasSaber()then return end
	if L.FarmEnabled or L.BossFarmEnabled or RaidEnabled then return end
	if L.Sea~=1 then
		if getPlayerLevel()>=200 then travelToSea(1)end
		return
	end
	if getPlayerLevel()<200 then return end
	local map,jungle,gate,opened=jungleParts()
	if not jungle then
		go(run,Vector3.new(-1612,40,150))
		return
	end
	if not opened then
		local plates=jungle:FindFirstChild("QuestPlates")
		local door=plates and plates:FindFirstChild("Door")
		if door and door.CanCollide then
			for i=1,5 do
				local plate=plates:FindFirstChild("Plate"..i)
				local btn=plate and plate:FindFirstChild("Button")
				if btn and btn:FindFirstChild("TouchInterest")then
					touchPlate(run,btn)
					if stopped(run)then return end
				end
			end
			return
		end
		local burn,burnPart=findBurn()
		if not burnPart and not tool("Torch")then
			local dpos=getIslandPosByName("Desert")
			if dpos then
				requestNpcStream(dpos)
				go(run,dpos)
			end
			local t0=os.clock()
			while not burnPart and not stopped(run)and os.clock()-t0<8 do
				task.wait(0.2)
				burn,burnPart=findBurn()
			end
			if stopped(run)then return end
		end
		if burnPart and burnPart.CanCollide then
			if not tool("Torch")then
				local torch=jungle:FindFirstChild("Torch")or jungle:FindFirstChild("Torch",true)
				local part=torch and(torch:IsA("BasePart")and torch or torch:FindFirstChildWhichIsA("BasePart",true))
				if part then ramPart(run,part)else go(run,Vector3.new(-1610,12,163))end
				return
			end
			requestNpcStream(burnPart.Position)
			if go(run,burnPart.Position)then
				equip("Torch")
				jabBurn(run,burn,burnPart)
			end
			return
		end
		local sick,done=quest("SickMan")
		if not done then return end
		if sick~=0 then
			if not tool("Cup")then
				local pickup=findCupPickup()
				local pos=pickup and pickup.Position or npcPosLike("sick")
				if pos then
					requestNpcStream(pos)
					go(run,pos+Vector3.new(0,3,0))
					if stopped(run)then return end
				end
				activate(pickup)
				local getRes,getDone=quest("GetCup")
				warn("[Saber] GetCup ->",getDone,getRes)
				local t0=os.clock()
				while not tool("Cup")and not stopped(run)and os.clock()-t0<3 do task.wait(0.1)end
			end
			local cup=equip("Cup")
			if not cup then return end
			if not CupFilled then
				local village=getIslandPosByName("Frozen Village")or npcPosLike("sick")
				local spot=findWaterSpot(village)
				local target=spot and spot.Position or village
				if target then
					requestNpcStream(target)
					go(run,target+Vector3.new(0,3,0))
					if stopped(run)then return end
				end
				if not spot then
					task.wait(0.5)
					spot=findWaterSpot(village)
					if spot then go(run,spot.Position+Vector3.new(0,3,0))end
				end
				activate(spot)
				equip("Cup")
				local fillRes,fillDone=quest("FillCup",cup)
				warn("[Saber] FillCup ->",fillDone,fillRes)
				task.wait(0.3)
				CupFilled=true
			end
			local sp=npcPosLike("sick")
			if sp then
				requestNpcStream(sp)
				go(run,sp+Vector3.new(0,3,0))
				if stopped(run)then return end
			end
			warn("[Saber] SickMan ->",quest("SickMan"))
			return
		end
		CupFilled=false
		local son=quest("RichSon")
		if son==nil then
			quest("RichSon")
			return
		elseif son==0 then
			waitFight(run,"Mob Leader",Vector3.new(-2850,25,5355),120)
			return
		elseif son==1 then
			quest("RichSon")
			task.wait(0.5)
			local gatePos=gate and gate.Position or Vector3.new(-1404.9,30,3.8)
			requestNpcStream(gatePos)
			if equip("Relic")and go(run,gatePos)then
				equip("Relic")
				local t0=os.clock()
				while not stopped(run)and os.clock()-t0<6 do
					local _,_,_,isOpen=jungleParts()
					if isOpen then break end
					task.wait(0.2)
				end
			end
			return
		end
		return
	end
	waitFight(run,"Saber Expert",Vector3.new(-1461,45,-51),120)
end
L.Logic.AutoSaber=function(v)
	AutoSaberEnabled=v
	SaberRun+=1
	local run=SaberRun
	if not v then
		L.AttackTarget=nil
		if not isAnyAutomationActive()then Move.stop()end
		return
	end
	task.spawn(function()
		while not stopped(run)do
			if hasSaber()then
				say("ได้ดาบ Saber แล้ว")
				AutoSaberEnabled=false
				L.AttackTarget=nil
				Move.stop()
				break
			end
			local ok=pcall(runAll,run)
			task.wait(ok and 1 or 3)
		end
	end)
end
end)()
L.Logic.AutoFactory=function(v)
	AutoFactoryEnabled=v
	AutoFactoryRun+=1
	local run=AutoFactoryRun
	if not v then endFactory()return end
	if L.Sea~=2 then travelToSea(2)return end
	task.spawn(function()
		while AutoFactoryEnabled and run==AutoFactoryRun do
			local ok,err=pcall(factoryStep,run)
			if not ok then task.wait(2)end
			task.wait(FactoryActive and 0 or 1)
		end
	end)
end
L.RarityNames={[0]="Common",[1]="Uncommon",[2]="Rare",[3]="Legendary",[4]="Mythical"}
L.FruitsByRarity={
	Common="Rocket,Spin,Blade,Spring,Bomb,Smoke,Spike",
	Uncommon="Flame,Ice,Sand,Dark,Eagle,Diamond",
	Rare="Light,Rubber,Ghost,Magma",
	Legendary="Quake,Buddha,Love,Creation,Spider,Sound,Phoenix,Portal,Lightning,Pain,Blizzard",
	Mythical="Gravity,Mammoth,T-Rex,Dough,Shadow,Venom,Gas,Spirit,Tiger,Yeti,Magnet,Kitsune,Control,Dragon",
}
function L.rarityOf(item)
	for rarity,names in pairs(L.FruitsByRarity)do
		for name in string.gmatch(names,"[^,]+")do
			if string.sub(item.Name,1,#name+1)==name.."-" then return rarity end
		end
	end
	return L.RarityNames[tonumber(item.Rarity)or -1]
end
function L.heldChipFruit()
	for _,t in ipairs(backpackFruits())do
		local base=string.match(t.Name,"^(.-) Fruit$")
		local name=t:GetAttribute("OriginalName")or(base and base.."-"..base)
		local rarity=name and L.rarityOf({Name=name})
		if rarity and table.find(ChipRarity,rarity)then return t,name end
	end
end
function L.tradeFruitChip(active)
	local tool,pick=L.heldChipFruit()
	if not tool then
		storeFruits(fruitPrices()or{},function()return true end)
		task.wait(0.5)
		if #backpackFruits()>0 then
			return 
		end
		local inv=readStoredFruits()
		if not inv then return end
		local best=math.huge
		for _,item in ipairs(inv)do
			local rarity=L.rarityOf(item)
			local price=tonumber(item.Value)or tonumber(item.Price)or 0
			if rarity and table.find(ChipRarity,rarity)and price<best then
				pick,best=item.Name,price
			end
		end
		if not pick then
			return 
		end
		if not active()then return end
		local done,res=invoke(8,"LoadFruit",pick)
		local t0=os.clock()
		while #backpackFruits()==0 and os.clock()-t0<5 do task.wait(0.2)end
		tool=backpackFruits()[1]
		if not tool then return end
	end
	local hum=getHumanoid()
	if not hum or not active()then return end
	Equip.tool(tool)
	task.wait(0.5)
	local _,res=invoke(5,"RaidsNpc","Select",RaidChip)
end
L.Logic.AutoBuyChip=function(v)
	RaidBuyEnabled=v
	RaidBuyRun+=1
	local run=RaidBuyRun
	if not v then return end
	local function active()return RaidBuyEnabled and run==RaidBuyRun end
	local function tell(text)Notify("Auto Buy Chip",text,8)end
	local function goScientist()
		if L.FarmEnabled or L.BossFarmEnabled or L.AutoSecondSeaEnabled or AutoThirdSeaEnabled then return false end
		local pos=getNpcPosByName("Mysterious Scientist")
		if not pos then
			local map=workspace:FindFirstChild("Map")
			local base=map and map:FindFirstChild(L.Sea==3 and "Boat Castle" or "CircleIsland")
			pos=base and base:GetPivot().Position
		end
		if not pos then return false end
		ChipTravel=true
		pcall(function()
			Move.to(CFrame.new(pos+Vector3.new(0,4,0)),function()return not active()end)
			task.wait(1)
			local npc=getNpcPosByName("Mysterious Scientist")
			if npc then
				Move.to(CFrame.new(npc+Vector3.new(0,4,0)),function()return not active()end)
				task.wait(0.5)
			end
		end)
		ChipTravel=false
		return active()
	end
	task.spawn(function()
		local lastChip=-math.huge
		while active()do
			local delay=1
			if raidIsland()and not hasRaidChip()and not RaidEnabled then
				tell("ระบบเห็นว่าคุณอยู่ใกล้เกาะ Raid เลยยังไม่ซื้อ")
				delay=30
			end
			if hasRaidChip()or raidIsland()then
				lastChip=os.clock()
			elseif os.clock()-lastChip>15 then
				if active()and not hasRaidChip()then
					local ok,res=invoke(5,"RaidsNpc","Select",RaidChip,"Beli")
					task.wait(1)
					if active()and not hasRaidChip()and goScientist()then
						if active()and not hasRaidChip()then
							ok,res=invoke(5,"RaidsNpc","Select",RaidChip,"Beli")
							task.wait(1)
						end
						if not isAnyAutomationActive()then Move.stop()end
					end
					if active()and not hasRaidChip()then
						tell("ซื้อชิป "..tostring(RaidChip).." ไม่ได้ เกมตอบ: "..(ok and tostring(res)or "ไม่ตอบกลับ"))
					end
				end
				delay=8
			end
			task.wait(delay)
		end
	end)
end
function L.raidStep(run)
	if ChipTravel then return end
	if L.FarmEnabled or L.BossFarmEnabled or L.AutoSecondSeaEnabled or AutoThirdSeaEnabled then
		return 
	end
	local root=getCharacterRoot()
	local hum=getHumanoid()
	if not root or not hum or hum.Health<=0 then return end
	local function stopped()return not RaidEnabled or run~=RaidRun end
	local island=raidIsland()
	if not island then
		L.AttackTarget=nil
		
		Move.stop()
		if not hasRaidChip()or os.clock()-(RaidStartAt or -math.huge)<20 then return end
		if not fireclickdetector then
			RaidStartAt=os.clock()
			Notify("Auto Farm Raid","ตัวรันนี้กดปุ่มเริ่มดันให้ไม่ได้ ต้องกดเอง",8)
			return
		end
		local function findButton()
			local map=workspace:FindFirstChild("Map")
			local base=map and map:FindFirstChild(L.Sea==3 and "Boat Castle" or "CircleIsland")
			local summon=base and base:FindFirstChild("RaidSummon2",true)
			local click=summon and summon:FindFirstChildWhichIsA("ClickDetector",true)
			local part=click and click.Parent
			if part and part:IsA("BasePart")then return click,part.Position,base end
			return nil,nil,base
		end
		local function goNear(pos)
			Move.to(CFrame.new(pos+Vector3.new(0,4,0)),stopped)
			task.wait(0.5)
		end
		local click,pos,base=findButton()
		if not click then
			-- ปุ่มยังไม่โหลด: บินไปแถว Scientist ก่อน
			local near=getNpcPosByName("Mysterious Scientist")or(base and base:GetPivot().Position)
			if near then goNear(near)end
			click,pos=findButton()
		end
		if click and not stopped()and(root.Position-pos).Magnitude>12 then goNear(pos)end
		Move.stop()
		if stopped()or not hasRaidChip()then return end
		RaidStartAt=os.clock()
		if click then
			fireclickdetector(click)
		else
			Notify("Auto Farm Raid","หาปุ่มเริ่มดันไม่เจอ",8)
		end
		return
	end
	setNoclip(true)
	ensureHoverVelocity(root)
	local useAura=KillAuraEnabled and(tonumber(string.match(island.Name,"%d+"))or 0)>=4
	if useAura then killAuraMobs()end
	local mob,best=nil,1000
	local keep=L.AttackTarget
	if keep and isEnemyMob(keep)and getHitPart(keep)and(getHitPart(keep).Position-island.Position).Magnitude<best then
		mob,best=keep,0
	end
	local enemies=workspace:FindFirstChild("Enemies")
	for _,m in ipairs(enemies and enemies:GetChildren() or {})do
		local part=isAlive(m)and getHitPart(m)
		if part then
			local d=(part.Position-island.Position).Magnitude
			if d<best then mob,best=m,d end
		end
	end
	L.AttackTarget=mob
	local part=mob and getHitPart(mob)
	local goal=part and part.Position+farmOffset()
		or island.Position+Vector3.new(0,60,0)
	 -- Raid: ไม่รวมมอน
	Combat.approach(CFrame.new(goal),4,function()
		if useAura then killAuraMobs()end
		return stopped()or(mob~=nil and not isAlive(mob))
	end,Move.direct)
end
L.Logic.AutoRaid=function(v)
	RaidEnabled=v
	RaidRun+=1
	local run=RaidRun
	if not v then
		L.AttackTarget=nil
		
		if not isAnyAutomationActive()then Move.stop()setNoclip(false)end
		return
	end
	if L.Sea==1 then travelToSea(2)return end
	task.spawn(function()
		while RaidEnabled and run==RaidRun do
			local ok,err=pcall(L.raidStep,run)
			if not ok then task.wait(2)end
			task.wait() -- ไม่หน่วง: ตีทุกเฟรม
		end
	end)
end
L.Logic.AutoSecondSea=function(v)
	L.AutoSecondSeaEnabled=v
	L.AutoSecondSeaRun+=1
	local myRun=L.AutoSecondSeaRun
	if not v then
		L.AttackTarget=nil
		L.SecondSeaBusyKey=false
		if not L.FarmEnabled then
			setFlyHighlight(false)
			Move.stop()
		end
		return
	end
	if isSecondSeaQuestCompleted(true)then
		L.AutoSecondSeaEnabled=false
		pcall(function()
			logOnly({
				Title="Auto Second Sea",
				Content="ทำเควสไปโลก 2 เสร็จแล้ว ข้ามการทำงาน",
				Duration=3,
				Type="info",
			})
		end)
		return
	end
	task.spawn(function()
		while L.AutoSecondSeaEnabled and myRun==L.AutoSecondSeaRun do
			if isSecondSeaQuestCompleted(false)then
				L.AutoSecondSeaEnabled=false
				break
			end
			if not FactoryBusy and getPlayerLevel()>=700 then
				if L.Sea~=1 then
					travelToSea(1)
				else
					pcall(doSecondSeaQuest,myRun)
				end
			end
			task.wait(3)
		end
	end)
end
L.StatBlock={}
L.Logic.AutoStats=function(v)
	L.AutoStatsEnabled=v
	L.AutoStatsRun+=1
	local myRun=L.AutoStatsRun
	if not v then return end
	task.spawn(function()
		while L.AutoStatsEnabled and myRun==L.AutoStatsRun do
			pcall(function() -- error รอบเดียวไม่ทำให้ลูปตาย
			local points=getStatPoints()
			if points>0 then
				local list={}
				for _,name in ipairs(L.SelectedStats)do
					local arg=L.StatMap[name] or name
					local blockedUntil=L.StatBlock[arg]
					if not blockedUntil or os.clock()>=blockedUntil then
						local lv=getStatLevel(arg)
						if not lv or lv<L.MaxStat then
							list[#list+1]={
								arg=arg,
								level=lv,
								room=lv and(L.MaxStat - lv)or math.huge,
							}
						end
					end
				end
				if #list>0 then
					local per=math.floor(points/#list)
					local remainder=points % #list
					for i,s in ipairs(list)do
						if not L.AutoStatsEnabled or myRun ~=L.AutoStatsRun then break end
						local amount=math.min(per+(i<=remainder and 1 or 0),s.room)
						if amount>0 then
							invoke(3,"AddPoint",s.arg,amount)
							task.wait(0.15)
							local after=getStatLevel(s.arg)
							if s.level and after and after<=s.level then
								L.StatBlock[s.arg]=os.clock()+30
							end
						end
					end
					if getStatPoints()>=points then
						for _,s in ipairs(list)do
							if not s.level then
								L.StatBlock[s.arg]=os.clock()+30
							end
						end
					end
				end
			end
			end)
			task.wait(0.5)
		end
	end)
end
L.StyleInfo={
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
L.StyleInfo["Slingshot"]={"Slingshot",{"Weapon Dealer"}}
L.StyleInfo["Musket"]={"Musket",{"Weapon Dealer"}}
L.StyleInfo["Flintlock"]={"Flintlock",{"Weapon Dealer"}}
L.StyleInfo["Refined Slingshot"]={"Refined Slingshot",{"Advanced Weapon Dealer"}}
L.StyleInfo["Dual Flintlock"]={"Dual Flintlock",{"Advanced Weapon Dealer"}}
L.StyleInfo["Cannon"]={"Cannon",{"Advanced Weapon Dealer"}}
L.BuyingStyle=false
function findStyleTool(name)
	local names=name=="Electro" and{"Electro","Electric"}or{name}
	for _,c in ipairs({L.LocalPlayer.Character,L.LocalPlayer:FindFirstChildOfClass("Backpack")})do
		for _,n in ipairs(names)do
			local t=c and c:FindFirstChild(n)
			if t then return t end
		end
	end
	return nil
end
L.Logic.BuyStyle=function(title,buy,check)
	if L.StyleInfo[title]and not findStyleTool(L.StyleInfo[title][1])and notEnoughMoney(title)then return end
	if title=="Electro" and RequestElectro then return RequestElectro()end
	local notify=logOnly
	if L.BuyingStyle then return notify("กำลังซื้ออยู่ รอสักครู่")end
	L.BuyingStyle=true
	local ok,err=pcall(function()
		local tool,teachers=L.StyleInfo[title][1],L.StyleInfo[title][2]
		local function owned()
			return findStyleTool(tool)
		end
		local lastReply="ไม่มีคำตอบ"
		local function tryBuy(limit)
			local start=os.clock()
			if check then invoke(limit or 5,table.unpack(check))end
			local finished,result=invoke(limit or 5,table.unpack(buy))
			if finished then lastReply=tostring(result)end
			local t0=os.clock()
			if limit then t0=start end
			while not owned()and os.clock()- t0<(limit or 2)do task.wait(0.05)end
			return owned()~=nil
		end
		if owned()then return notify("มีหมัดนี้อยู่แล้ว")end
		if tryBuy(1)then return notify("ซื้อสำเร็จ","success")end
		local npc,pos
		for _,n in ipairs(teachers)do
			pos=getNpcPosByName(n)
			if pos then npc=n break end
		end
		if not npc then
			return notify("ไม่พบครูสอนในทะเลนี้: " .. table.concat(teachers," / "),"error")
		end
		if L.FarmEnabled or L.BossFarmEnabled or L.AutoSecondSeaEnabled then
			return notify("ปิดออโต้ฟาร์มก่อน แล้วกดซื้ออีกครั้ง","error")
		end
		notify("กำลังบินไปหา " .. npc)
		SelectedNpc=npc
		L.Logic.TeleportGo("npc",true)
		local run,arrived=TeleportRun,false
		local t0=os.clock()
		while TeleportActive and TeleportRun==run and os.clock()- t0<180 do
			local root=getCharacterRoot()
			pos=getNpcPosByName(npc)or pos
			if root and(root.Position - pos).Magnitude<=10 then arrived=true break end
			if L.Zone.lock and L.Zone.of(pos)=="underwater" then L.Zone.lock=nil end
			task.wait(0.2)
		end
		if TeleportRun ~=run then return end
		local bought=arrived and tryBuy()
		L.Logic.TeleportGo("npc",false)
		if bought then
			notify("ซื้อสำเร็จ","success")
		elseif not arrived then
			notify("บินไปไม่ถึงครูสอน","error")
		else
			notify("ซื้อไม่ได้: เช็กเงิน / Frag / Mastery / เควส (เกมตอบ: " .. lastReply .. ")","error")
		end
	end)
	L.BuyingStyle=false
	if not ok then end
end
L.GunBuy={
	["Kabucha"]={{"BlackbeardReward","Slingshot","1"},{"BlackbeardReward","Slingshot","2"}},
	["Bizarre Rifle"]={{"Ectoplasm","Check"},{"Ectoplasm","Buy",1}},
	["Skull Guitar"]={{"soulGuitarBuy"}},
}
L.Logic.BuyGun=function(name)
	if notEnoughMoney(name)then return end
	if L.StyleInfo[name]then
		task.spawn(function()
			local tool=L.StyleInfo[name][1]
			local function owned()
				local bag=L.LocalPlayer:FindFirstChildOfClass("Backpack")
				local char=L.LocalPlayer.Character
				return(bag and bag:FindFirstChild(tool))or(char and char:FindFirstChild(tool))
			end
			if owned()then
				return logOnly({Title="Buy "..name,Content="มีปืนนี้อยู่แล้ว"})
			end
			invoke(5,"BuyItem",name)
			local t0=os.clock()
			while not owned()and os.clock()-t0<1.5 do task.wait(0.1)end
			if owned()then
				return logOnly({Title="Buy "..name,Content="ซื้อสำเร็จ"})
			end
			L.Logic.BuyStyle(name,{"BuyItem",name})
		end)
		return
	end
	task.spawn(function()
		local replied,result
		for _,args in ipairs(L.GunBuy[name]or{{"BuyItem",name}})do
			replied,result=invoke(5,table.unpack(args))
		end
		logOnly({Title="Buy "..name,Content=replied and("เกมตอบ: "..tostring(result))or "เซิร์ฟเวอร์ไม่ตอบกลับ"})
	end)
end
L.Logic.BuyExtra=function(name,args)
	if notEnoughMoney(name)then return end
	task.spawn(function()
		local done,res=invoke(5,table.unpack(args))
	end)
end
L.Logic.BuyHaki=function(title,arg)
	if notEnoughMoney(title)then return end
	task.spawn(function()
		local replied=invoke(5,"BuyHaki",arg)
		logOnly({
			Title="Shop",
			Content=replied and("ส่งคำสั่งซื้อ " .. title .. " แล้ว")or "เซิร์ฟเวอร์ไม่ตอบกลับ",
			Duration=3,
			Type=replied and "success" or "error",
		})
	end)
end
;(function()
	local Price={ -- {Beli,Fragments}
		["Electro"]={500000,0},
		["Superhuman"]={3000000,0},["Death Step"]={2500000,5000},["Sharkman Karate"]={2500000,5000},
		["Electric Claw"]={3000000,5000},["Dragon Talon"]={3000000,5000},
		["Godhuman"]={5000000,5000},["Sanguine Art"]={5000000,5000},
	}
	local Need={
		["Electro"]={},
		["Superhuman"]={{"Dark Step",300},{"Electro",300},{"Water Kung Fu",300},{"Dragon Breath",300}},
		["Death Step"]={{"Dark Step",400}},
		["Sharkman Karate"]={{"Water Kung Fu",400}},
		["Electric Claw"]={{"Electro",400}},
		["Dragon Talon"]={{"Dragon Breath",400}},
		["Godhuman"]={{"Superhuman",400},{"Death Step",400},{"Sharkman Karate",400},{"Electric Claw",400},{"Dragon Talon",400}},
		["Sanguine Art"]={},
	}
	local Buy={
		["Dark Step"]={{"BuyBlackLeg"}},
		["Electro"]={{"BuyElectro"}},
		["Water Kung Fu"]={{"BuyFishmanKarate"}},
		["Dragon Breath"]={{"BlackbeardReward","DragonClaw","2"},{"BlackbeardReward","DragonClaw","1"}},
		["Superhuman"]={{"BuySuperhuman"}},
		["Death Step"]={{"BuyDeathStep"}},
		["Sharkman Karate"]={{"BuySharkmanKarate"},{"BuySharkmanKarate",true}},
		["Electric Claw"]={{"BuyElectricClaw"}},
		["Dragon Talon"]={{"BuyDragonTalon"},{"BuyDragonTalon",true}},
		["Godhuman"]={{"BuyGodhuman"}},
		["Sanguine Art"]={{"BuySanguineArt"}},
	}
	local Materials={
		["Godhuman"]={"Dragon Scale","Fish Tail","Mystic Droplet","Magma Ore"},
		["Sanguine Art"]={"Leviathan Heart","Demonic Wisp","Vampire Fang","Dark Fragment"},
	}
	local file="CrystalHub/style_"..L.LocalPlayer.UserId..".json"
	local Http=game:GetService("HttpService")
	local Save={mastery={},got={}}
	pcall(function()
		local d=Http:JSONDecode(readfile(file))
		if type(d.mastery)=="table" and type(d.got)=="table" then Save=d end
	end)
	local function save()pcall(function()writefile(file,Http:JSONEncode(Save))end)end

	local said,saidAt="",0
	local say=logOnly
	local findTool=findStyleTool
	local function record()
		for name in pairs(Buy)do
			local tool=findTool(L.StyleInfo[name][1])
			if tool then
				local lv=tool:FindFirstChild("Level")
				local m=lv and tonumber(lv.Value)
				if m and m>(Save.mastery[name]or 0)then Save.mastery[name]=m save()end
				if Price[name]and not Save.got[name]then Save.got[name]=true save()end
			end
		end
	end
	local function money(key)
		local data=L.LocalPlayer:FindFirstChild("Data")
		local v=data and data:FindFirstChild(key)
		return v and tonumber(v.Value)
	end

	local function lock()
		if FactoryActive then return false end
		if FactoryThread~=coroutine.running()or not FactoryBusy then
			FactoryThread=coroutine.running()
			FactoryBusy=true
			L.AttackTarget,L.NameM,L.PosMon=nil,nil,nil
			clearPullState()
			task.wait(0.3)
		end
		return true
	end
	local function unlock()
		if FactoryActive or FactoryThread~=coroutine.running()or not FactoryBusy then return end
		FactoryBusy=false
		L.AttackTarget=nil
		L.LastEquip=0
		if not isAnyAutomationActive()then Move.stop()end
	end
	local function wanted(name)return(StyleWant[name]==true or(name=="Electro" and Save.boltBuy~=nil))and not FactoryActive end
	local function flyNear(name,pos,speed)
		if not lock()then return false end
		Move.to(CFrame.new(pos),function()return not wanted(name)end,speed)
		local root=getCharacterRoot()
		return root~=nil and(root.Position-pos).Magnitude<=15
	end

	local BuyWait={}
	local function buy(style,current)
		local toolName=L.StyleInfo[style][1]
		if findTool(toolName)then return true end
		if notEnoughMoney(style,true)then return false end
		if os.clock()<(BuyWait[style]or 0)then return false end
		local reply
		local function try(limit)
			local start=os.clock()
			for _,args in ipairs(Buy[style])do
				local done,res=invoke(limit or 5,table.unpack(args))
				if done then reply=res end
			end
			local t0=limit and start or os.clock()
			while not findTool(toolName)and os.clock()-t0<(limit or 1.5)do task.wait(0.05)end
			return findTool(toolName)~=nil
		end
		if try(1)then return true end
		for _,teacher in ipairs(L.StyleInfo[style][2])do
			local pos=getNpcPosByName(teacher)
			if pos then
				if flyNear(current,pos+Vector3.new(0,4,0))and try()then return true end
				break
			end
		end
		BuyWait[style]=os.clock()+60
		say("ซื้อ "..style.." ยังไม่ได้ (เกมตอบ: "..tostring(reply)..") เช็กเงิน/Frag หรืออาจต้องไปโลกที่มีครูสอน")
		return false
	end

	local function findBoss(name)
		for _,folder in ipairs({workspace:FindFirstChild("Enemies"),L.ReplicatedStorage})do
			for _,m in ipairs(folder and folder:GetChildren()or{})do
				if m:IsA("Model")and sameMobName(m.Name,name)and isAlive(m)then return m end
			end
		end
		return nil
	end
	local function fightBoss(current,bossName,keyName)
		local boss=findBoss(bossName)
		if not boss or not lock()then return false end
		say("ไปตี "..bossName.." เอา "..keyName)
		local t0=os.clock()
		while wanted(current)and isAlive(boss)and boss.Parent and os.clock()-t0<180 and not findTool(keyName)do
			local root,hum=getCharacterRoot(),getHumanoid()
			if not root or not hum or hum.Health<=0 then break end
			local loaded=boss.Parent==workspace:FindFirstChild("Enemies")
			local part=loaded and getHitPart(boss)
			L.AttackTarget=part and boss or nil
			local goal=(part and part.Position or boss:GetPivot().Position)+farmOffset()
			if Combat.approach(CFrame.new(goal),6,function()return not wanted(current)or not isAlive(boss)end) and part then strikeBoss(boss,part,root,hum)end
			task.wait() -- ไม่หน่วง: ตีทุกเฟรม
		end
		L.AttackTarget=nil
		return true
	end
	local function useKey(current,keyName,pos)
		local tool,hum=findTool(keyName),getHumanoid()
		if not tool or not hum or not flyNear(current,pos)then return end
		Equip.tool(tool)
		task.wait(2)
	end

	local LastSpecial={}
	local function every(key,sec)
		if os.clock()-(LastSpecial[key]or -math.huge)<sec then return false end
		LastSpecial[key]=os.clock()
		return true
	end
	local function special(name)
		if name=="Death Step" or name=="Sharkman Karate" then
			local ds=name=="Death Step"
			local key=ds and "Library Key" or "Water Key"
			local boss=ds and "Awakened Ice Admiral" or "Tide Keeper"
			if findTool(key)then
				if ds then
					useKey(name,key,Vector3.new(6371.2,296.63,-6841.18))
				else
					local hum=getHumanoid()
					if hum then Equip.tool(findTool(key))task.wait(1)end
				end
				BuyWait[name]=nil
			elseif L.Sea~=2 then
				say(name..": ต้องอยู่ Sea 2")
			elseif not fightBoss(name,boss,key)then
				say("รอบอส "..boss.." เกิด ("..key..")")
			end
		elseif name=="Electric Claw" then
			if L.Sea~=3 then return say(name..": ต้องอยู่ Sea 3")end
			if not every("claw",60)then return end
			local hero=getNpcPosByName("Previous Hero")
			if not hero or not flyNear(name,hero+Vector3.new(0,4,0))then return say("บินไปหา Previous Hero ไม่ถึง")end
			invoke(5,"BuyElectricClaw","Start")
			flyNear(name,Vector3.new(-12550.53,336.22,-7510.42),400)
			task.wait(2)
			BuyWait[name]=nil
		elseif name=="Dragon Talon" then
			if L.Sea~=3 then return say(name..": ต้องอยู่ Sea 3")end
			if every("bones",30)then
				local _,res=invoke(5,"Bones","Buy",1,1)
				say("สุ่ม Bones หา Fire Essence: "..tostring(res))
				BuyWait[name]=nil
			end
		else
			if not every(name,60)then return end
			local count={}
			local done,res=invoke(8,"getInventory")
			if done and type(res)=="table" then
				for _,item in pairs(res)do
					if type(item)=="table" and item.Name then count[item.Name]=tonumber(item.Count)or 1 end
				end
			end
			local parts={}
			for _,m in ipairs(Materials[name]or{})do parts[#parts+1]=m.." "..(count[m]or 0)end
			say(name.." ยังไม่ได้ ของที่มี: "..table.concat(parts,", ").." (วัตถุดิบต้องหาเอง)")
		end
	end

	local SkyAnchor=Vector3.new(-4839.53,716.37,-2619.44)
	local BoltName="Lightning Bolt"
	local cloudList,cloudListAt={},-math.huge
	local cloudColor=setmetatable({},{__mode="k"})
	local cloudFlash=setmetatable({},{__mode="k"})
	local cloudSkip=setmetatable({},{__mode="k"})
	local boltChecked,boltHave,patrol,scientistAt=-math.huge,false,0,-math.huge
	local function endQuest()
		BoltPending=false
		if Save.bolt or Save.boltBuy then Save.bolt,Save.boltBuy=nil,nil save()end
	end
	local travelAt=-math.huge
	local function hasBolt()
		if findTool(BoltName)then return true end
		if os.clock()-boltChecked<5 then return boltHave end
		boltChecked,boltHave=os.clock(),false
		local done,res=invoke(8,"getInventory")
		if done and type(res)=="table" then
			for _,item in pairs(res)do
				if type(item)=="table" and item.Name==BoltName then boltHave=true end
			end
		end
		return boltHave
	end
	local watched=setmetatable({},{__mode="k"})
	local function watchCloud(p)
		if watched[p]then return end
		watched[p]=true
		cloudColor[p]=p.Color
		p:GetPropertyChangedSignal("Color"):Connect(function()
			local c=p.Color
			if math.max(c.R,c.G,c.B)<0.5 then cloudFlash[p]=os.clock()end
		end)
	end
	local function findCloud()
		if os.clock()-cloudListAt>10 then
			cloudListAt,cloudList=os.clock(),{}
			for _,d in ipairs(workspace:GetDescendants())do
				if d:IsA("BasePart")then
					local n=string.lower(d.Name.." "..(d.Parent and d.Parent.Name or ""))
					if(n:find("cloud")or n:find("storm")or n:find("lightning"))
					and(d.Position-(getNpcPosByName("Mad Scientist")or SkyAnchor)).Magnitude<3500 then
						cloudList[#cloudList+1]=d
						watchCloud(d)
					end
				end
			end
		end
		local root=getCharacterRoot()
		local best,bestDist=nil,math.huge
		for _,p in ipairs(cloudList)do
			if p.Parent and(cloudSkip[p]or 0)<os.clock()then
				local c=p.Color
				local old=cloudColor[p]
				cloudColor[p]=c
				local dark=math.max(c.R,c.G,c.B)<0.5
				if old and old~=c then cloudFlash[p]=os.clock()end
				local n=string.lower(p.Name.." "..p.Parent.Name)
				if n:find("storm")or os.clock()-(cloudFlash[p]or -math.huge)<3 then
					local d=root and(p.Position-root.Position).Magnitude or 0
					if d<bestDist then best,bestDist=p,d end
				end
			end
		end
		return best
	end
	local function touch(part)
		local root=getCharacterRoot()
		if root and firetouchinterest then
			firetouchinterest(root,part,0)
			task.wait()
			firetouchinterest(root,part,1)
		end
	end
	local function hitCloud(current,cloud)
		local t0=os.clock()
		local started=t0
		local i=0
		while wanted(current)and cloud.Parent and os.clock()-t0<4 and not hasBolt()do
			local root,hum=getCharacterRoot(),getHumanoid()
			if not root or not hum or hum.Health<=0 then return end
			local gap=cloud.Position-root.Position
			if gap.Magnitude>12 then
				if not lock()then return end
				L.IsFlying=true
				setNoclip(true)
				ensureHoverVelocity(root)
				L.HoverBV.Velocity=gap.Unit*200
				if os.clock()-started>25 then break end
				t0=os.clock() -- เวลาตีเริ่มนับตอนไปถึงเมฆ
				task.wait()
				continue
			else
				L.IsFlying=false
				Move.snap(CFrame.lookAt(cloud.Position+Vector3.new(0,0,3),cloud.Position))
				ensureHoverVelocity(root)
				local tool=L.LocalPlayer.Character:FindFirstChildOfClass("Tool")
				if not tool or tool.ToolTip~="Melee" then
					tool=Equip.byTooltip("Melee")or tool
				end
				touch(cloud)
				pcall(function()L.RegisterAttack:FireServer(0,1)end)
				if tool then pcall(function()tool:Activate()end)end
			end
			task.wait(0.1)
		end
		L.IsFlying=false
		local center=cloud.Position
		for _,p in ipairs(cloudList)do
			if p==cloud or(p.Position-center).Magnitude<60 then cloudSkip[p]=os.clock()+45 end
		end
	end
	local function toScientist(current)
		local pos=getNpcPosByName("Mad Scientist")
		if not pos or not flyNear(current,pos+Vector3.new(0,3,0))then return false end
		for _,root in ipairs({workspace,L.ReplicatedStorage})do
			local folder=root:FindFirstChild("NPCs")
			local npc=folder and folder:FindFirstChild("Mad Scientist")
			for _,d in ipairs(npc and npc:GetDescendants()or{})do
				if d:IsA("ProximityPrompt")and fireproximityprompt then fireproximityprompt(d)
				elseif d:IsA("ClickDetector")and fireclickdetector then fireclickdetector(d)end
			end
		end
		return true
	end
	local function pressChoice(text)
		local gui=L.LocalPlayer:FindFirstChildOfClass("PlayerGui")
		if not gui then return false end
		for _,d in ipairs(gui:GetDescendants())do
			if(d:IsA("TextButton")or d:IsA("TextLabel"))
			and string.find(string.lower((d.Text:gsub("’","'"))),text,1,true)then
				local shown,o=d.AbsoluteSize.X>0,d
				while o and o~=gui do
					if(o:IsA("GuiObject")and not o.Visible)or(o:IsA("ScreenGui")and not o.Enabled)then shown=false break end
					o=o.Parent
				end
				if shown then
					if os.clock()-(ElectroHintAt or -math.huge)>15 then ElectroHintAt=os.clock() Notify("Electro","กดตัวเลือกในบทสนทนาเอง",6) end
					return false
				end
			end
		end
		return false
	end
	local function talk(current,text)
		if not toScientist(current)then return false end
		for try=1,8 do
			task.wait(0.5)
			if pressChoice(text)then task.wait(1)return true end
		end
		return false
	end
	local function buyElectro()
		invoke(5,"BuyElectro")
		task.wait(1.5)
		if findStyleTool("Electro")then
			BuyWait["Electro"]=nil
			endQuest()
			unlock()
			say("ซื้อ Electro สำเร็จ")
			return true
		end
		return false
	end
	local function sweepClouds(current,cloud)
		while cloud and wanted(current)do
			hitCloud(current,cloud)
			task.wait(0.8) -- รอของเข้ากระเป๋า
			boltChecked=-math.huge
			if hasBolt()then
				if toScientist(current)then
					for _=1,2 do -- ครั้งแรกส่งของ ครั้งที่สองซื้อ
						invoke(5,"BuyElectro")
						task.wait(1.5)
						if findTool("Electro")then break end
					end
					BuyWait["Electro"]=nil
					if not findTool("Electro")then say("ส่งของยังไม่สำเร็จ กดคุยกับ Mad Scientist เอง 1 ครั้ง")end
				end
				return
			end
			cloud=findCloud()
		end
	end
	local function electroQuest(current)
		local beli=money("Beli")
		if beli and beli<500000 then
			BoltPending=false
			say("Electro ต้องมี 500,000 Beli")
			return false
		end
		BoltPending=true
		if not Save.bolt then Save.bolt=true save()end
		if findStyleTool("Electro")then endQuest()unlock()return true end
		local got=hasBolt()
		if got or Save.boltDone then
			if L.Sea==1 and got then
				say("ได้ Lightning Bolt แล้ว กลับไปส่งเควส")
				if talk(current,"hand it over")then
					Save.boltDone=true save()
					boltChecked,boltHave=-math.huge,false
					if not buyElectro()then say("ส่งเควสแล้ว กำลังลองซื้อใหม่")end
				elseif not buyElectro()then
					say("หาปุ่ม Hand it over ไม่เจอ กดคุยส่งของเอง 1 ครั้ง")
					task.wait(3)
				end
				return true
			elseif not got then
				if toScientist(current)and not buyElectro()then task.wait(3)end
				return true
			end
		end
		if L.Sea~=1 then
			unlock()
			say("เควส Lightning Bolt ต้องอยู่ Sea 1")
			return true
		end
		local drop=workspace:FindFirstChild(BoltName)
		if drop then
			local part=drop:IsA("BasePart")and drop or drop:FindFirstChildWhichIsA("BasePart",true)
			if part and flyNear(current,part.Position)then touch(part)end
			boltChecked=-math.huge
			return true
		end
		if scientistAt<0 then
			if not talk(current,"get you one")then
				say("ถ้ายังไม่ได้รับงาน ให้กดคุยกับ Mad Scientist เอง")
				task.wait(3)
			end
			scientistAt=os.clock()
			return true
		end
		local cloud=findCloud()
		if cloud then
			sweepClouds(current,cloud)
		else
			say("ยืนรอเมฆดำ")
			local pos=getNpcPosByName("Mad Scientist")
			local root=getCharacterRoot()
			if pos and root then
				if(root.Position-(pos+Vector3.new(0,3,0))).Magnitude>8 then
					flyNear(current,pos+Vector3.new(0,3,0))
				else
					ensureHoverVelocity(root)
				end
			end
			local t0=os.clock()
			while wanted(current)and os.clock()-t0<15 do
				task.wait()
				local found=findCloud()
				if found then
					sweepClouds(current,found)
					break
				end
			end
		end
		return true
	end

	function RequestElectro()
		if findStyleTool("Electro")then return say("มี Electro อยู่แล้ว")end
		if Save.boltBuy then
			endQuest()
			unlock()
			return say("ยกเลิกเควส Electro")
		end
		task.spawn(function()
			local _,res=invoke(5,"BuyElectro")
			task.wait(1.5)
			if findStyleTool("Electro")then return say("ได้ Electro แล้ว")end
			Save.boltBuy=os.time()
			save()
		end)
	end
	if Save.boltBuy and os.time()-Save.boltBuy>1800 then Save.boltBuy=nil end
	BoltPending=Save.bolt==true

	local startedFarm,oldTip=false,nil
	local function farm()
		unlock()
		if oldTip==nil then oldTip=L.SelectedToolTip end
		if L.SelectedToolTip~="Melee" then L.SelectedToolTip="Melee" L.LastEquip=0 end
		if not L.FarmEnabled and not RaidEnabled then
			startedFarm=true
			StyleFarming=true
			L.Logic.FarmToggle(true)
		end
	end
	local function rest()
		unlock()
		if oldTip then L.SelectedToolTip=oldTip oldTip=nil L.LastEquip=0 end
		if startedFarm then
			startedFarm=false
			StyleFarming=false
			L.Logic.FarmToggle(false)
		end
	end

	local function step()
		record()
		if findStyleTool("Electro")and(BoltPending or Save.boltBuy)then
			endQuest()
			unlock()
		end
		if Save.boltBuy then
			if not FactoryActive then electroQuest("Electro")end
			return
		end
		local name
		for _,n in ipairs(StyleList)do
			if StyleWant[n]then
				if not Save.got[n]then name=n break end
				say("มี "..n.." แล้ว")
			end
		end
		StyleSea2=name=="Superhuman"
		if not name then endQuest()return rest()end
		if FactoryActive then return end
		for _,req in ipairs(Need[name])do
			local style,target=req[1],req[2]
			if(Save.mastery[style]or 0)<target then
				if style~="Electro" and BoltPending then endQuest()end
				if buy(style,name)then
					record()
					if(Save.mastery[style]or 0)<target then
						say(name..": ฟาร์ม "..style.." "..(Save.mastery[style]or 0).."/"..target)
						farm()
					end
				elseif not(style=="Electro" and electroQuest(name))then
					farm()
				end
				return
			end
		end
		if notEnoughMoney(name,true)then
			return farm()
		end
		if buy(name,name)then
			record()
			say("ได้ "..name.." แล้ว")
			unlock()
			return
		end
		if name=="Electro" then
			if electroQuest(name)then return end
		else
			special(name)
		end
		if wanted(name)then farm()end
	end

	L.env.CrystalStyleLoop=(L.env.CrystalStyleLoop or 0)+1
	local loopId=L.env.CrystalStyleLoop
	task.spawn(function()
		while L.env.CrystalStyleLoop==loopId do
			local kick=StyleKick
			local ok,err=pcall(step)
			if not ok then task.wait(3)end
			local t0=os.clock()
			while StyleKick==kick and os.clock()-t0<2 do task.wait(0.05)end
			if StyleKick~=kick then
				table.clear(BuyWait)
				L.LastSeaTravelAttempt=0
			end
		end
	end)
end)()
StatusStart=os.time()
StatusCards={}
StatusRemote={Elite="N/A",Cake="N/A",PullLever=false}
function makeCard(title)
	local obj
	for _,kind in ipairs({"Paragraph","Label"})do
		local ok,res=pcall(function()
			return L.StatusTab[kind](L.StatusTab,{Title=title,Desc="..."})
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
L.StatusTab:Section({Title="Server Stats"})
for _,t in ipairs({"Place Id","Session Time","Server Age"})do makeCard(t)end
L.StatusTab:Section({Title="Local Stats"})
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
	local data=L.LocalPlayer:FindFirstChild("Data")
	local race=data and data:FindFirstChild("Race")
	if not race then return "N/A" end
	return tostring(race.Value)..(race:FindFirstChild("Evolved")and " V2+" or " V1")
end
function statusKen()
	local v=L.LocalPlayer:FindFirstChild("VisionRadius")
	return v and tostring(v.Value)or "N/A"
end
function statusIsland(names)
	if L.Sea ~=3 then return "N/A" end
	local map=workspace:FindFirstChild("Map")
	for _,n in ipairs(names)do
		if map and map:FindFirstChild(n)then return "Spawned" end
	end
	return "Not spawned"
end
function pollStatusRemotes()
	if L.Sea ~=3 then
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
L.statusLoopId=(L.env.CrystalStatusLoop or 0)+1
L.env.CrystalStatusLoop=L.statusLoopId
task.spawn(function()
	local lastPoll=-math.huge
	while L.env.CrystalStatusLoop==L.statusLoopId do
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
BossSeaId=({[2753915549]=1,[4442272183]=2,[7449423635]=3})[game.PlaceId] or L.Sea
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
	while L.BossFarmEnabled and myRun==L.BossRun do
		local ok,err=pcall(function()
			if FactoryBusy then task.wait(0.3)return end
			if L.FarmEnabled then
				if os.clock()- lastNotice>15 then
					lastNotice=os.clock()
				end
				task.wait(0.5)
				return
			end
			local boss=findSelectedBoss()
			local root=getCharacterRoot()
			local part=boss and getHitPart(boss)
			if not(boss and part and root)then
				L.AttackTarget=nil
				if root then ensureHoverVelocity(root)end
				task.wait(0.3)
				return
			end
			L.AttackTarget=boss
			L.NameM,L.PosMon=nil,nil
			local hoverPos=part.Position+farmOffset()
			local _,yaw,_=root.CFrame:ToEulerAnglesYXZ()
			local hoverCF=CFrame.new(hoverPos)*CFrame.Angles(0,yaw,0)
			Combat.approach(hoverCF,4,function()
				return not L.BossFarmEnabled or myRun ~=L.BossRun or L.FarmEnabled or not isAlive(boss)
			end)
		end)
		if not ok then task.wait(1)end
		task.wait()
	end
	if myRun==L.BossRun then
		if not L.FarmEnabled then L.AttackTarget=nil end
		if not L.FarmEnabled and not L.AutoSecondSeaEnabled then
			setFlyHighlight(false)
			Move.stop()
		end
	end
end
L.Logic.BossFarm=function(v)
	L.BossFarmEnabled=v
	L.BossRun+=1
	local myRun=L.BossRun
	if not v then
		if not L.FarmEnabled then L.AttackTarget=nil end
		if not L.FarmEnabled and not L.AutoSecondSeaEnabled then
			setFlyHighlight(false)
			Move.stop()
		end
		return
	end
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
	L.Main:Section({Title="Boss (Sea " .. tostring(BossSeaId).. ")"})
	BossDropdown=L.Main:Dropdown({
		Title="Select Boss",
		Values=BossNames,
		Value={},
		Multi=true,
		Flag="SelectBoss",
		Callback=function(v)setBossSelection(normalizeMultiSelection(v))end,
	})
	L.Main:Button({
		Title="Select All",
		Callback=function()
			setBossSelection(BossNames)
			pcall(function()BossDropdown:Set(BossNames)end)
			logOnly({Title="Boss",Content="เลือกบอสทั้งหมด " .. #BossNames .. " ตัว",Duration=2,Type="success"})
		end,
	})
	L.Main:Button({
		Title="Unselect All",
		Callback=function()
			setBossSelection({})
			pcall(function()BossDropdown:Set({})end)
			logOnly({Title="Boss",Content="ยกเลิกการเลือกบอสทั้งหมดแล้ว",Duration=2,Type="success"})
		end,
	})
	L.Main:Toggle({
		Title="Auto Farm Boss",
		Default=false,
		Flag="AutoFarmBoss",
		Callback=function(v)L.Logic.BossFarm(v)end,
	})
end)
TeleportActive=false
TeleportRun=0
TeleportMode=nil
SelectedNpc,SelectedIsland=nil,nil
function listNpcNames()
	local seen,list={},{}
	for _,root in ipairs({workspace,L.ReplicatedStorage})do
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
	for _,root in ipairs({workspace,L.ReplicatedStorage})do
		local folder=root:FindFirstChild("NPCs")
		local npc=folder and folder:FindFirstChild(name)
		if npc and npc:IsA("Model")and npc:GetPivot().Position.Y>-10000 then return npc:GetPivot().Position end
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
			if FactoryBusy then task.wait(0.3)return end
			if L.FarmEnabled or L.BossFarmEnabled or RaidEnabled then
				if os.clock()- lastWarn>15 then
					lastWarn=os.clock()
				end
				task.wait(0.5)
				return
			end
			local goal,root=teleportGoal(),getCharacterRoot()
			if not goal or not root then
				if os.clock()- lastWarn>5 then
					lastWarn=os.clock()
				end
				task.wait(0.5)
				return
			end
			if(root.Position - goal).Magnitude>6 then
				Move.to(CFrame.new(goal),function()
					return not TeleportActive or myRun ~=TeleportRun or L.FarmEnabled or L.BossFarmEnabled
				end)
			else
				ensureHoverVelocity(root)
			end
		end)
		task.wait()
	end
	if myRun==TeleportRun and not(L.FarmEnabled or L.BossFarmEnabled or L.AutoSecondSeaEnabled)then
		Move.stop()
	end
end
L.Logic.TeleportGo=function(mode,v)
	TeleportRun+=1
	local myRun=TeleportRun
	if not v then
		if TeleportMode==mode then
			TeleportActive=false
			if not(L.FarmEnabled or L.BossFarmEnabled or L.AutoSecondSeaEnabled)then Move.stop()end
		end
		return
	end
	TeleportMode=mode
	TeleportActive=true
	task.spawn(teleportLoop,myRun)
end
notifyTele=logOnly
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
	local b=L.ReplicatedStorage:FindFirstChild("__ServerBrowser")
	if not b then b=L.ReplicatedStorage:WaitForChild("__ServerBrowser",3)end
	if not b then b=L.ReplicatedStorage:FindFirstChild("__ServerBrowser",true)end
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
	w.c2=L.LocalPlayer.OnTeleport:Connect(function(st)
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
	local ok=pcall(function()TeleportService:TeleportToPlaceInstance(game.PlaceId,id,L.LocalPlayer)end)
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
	return state=="started"
end
function tryJob(browser,id)
	if browser and tryBrowserTeleport(browser,id)then return true end
	if tryDirectTeleport(id)then return true end
	HopBlacklist[id]=os.clock()
	return false
end
function browserHop()
	local browser=findServerBrowser()
	local list={}
	if browser then
		local ok,l=pcall(function()
			local r=collectHopServers(browser,true)
			if #r==0 then r=collectHopServers(browser,false)end
			return r
		end)
		if ok and type(l)=="table" then list=l end
	end
	-- ไม่มีรายชื่อจาก __ServerBrowser ให้ใช้ API แทน
	if #list==0 then
		local ok,l=pcall(fetchApiServers)
		if ok and type(l)=="table" then list=l end
	end
	if #list==0 then
		Notify("Hop Server","ไม่ได้รายชื่อเซิร์ฟ: "..HopDiag.." / "..HopApiDiag,8)
		return false
	end
	for i=#list,2,-1 do
		local j=math.random(1,i)
		list[i],list[j]=list[j],list[i]
	end
	for i=1,math.min(#list,6)do
		if tryJob(browser,list[i])then return true end
	end
	Notify("Hop Server","ย้ายเซิร์ฟไม่สำเร็จ",6)
	return false
end
-- พักฟาร์มและหยุดตีระหว่างย้ายเซิร์ฟ ถ้าย้ายไม่สำเร็จค่อยเปิดฟาร์มกลับ
function pauseForTeleport(fn)
	if HopBusy then return false end
	HopBusy=true
	local wasFarm=L.FarmEnabled
	if wasFarm then pcall(L.Logic.FarmToggle,false)end
	local run,done=L.FarmRun,false
	for try=1,2 do
		task.wait(try==1 and 3 or 12) -- รอให้พ้นสถานะต่อสู้
		local pok,ok=pcall(fn)
		done=pok and ok==true
		if done then break end
		warn("[Crystal] ย้ายเซิร์ฟไม่สำเร็จ รอบที่ "..try..(pok and "" or (": "..tostring(ok))))
	end
	HopBusy=false
	-- เปิดกลับเฉพาะถ้าระหว่างรอไม่มีใครกดเปิด/ปิดฟาร์มเอง
	if wasFarm and not done and L.FarmRun==run then pcall(L.Logic.FarmToggle,true)end
	return done
end
function hopServer()
	return pauseForTeleport(browserHop)
end
function rejoinCurrent()
	local id=game.JobId
	if type(id)~="string" or id=="" then return false end
	local browser=findServerBrowser()
	return tryJob(browser,id)
end
function rejoinServer()
	return pauseForTeleport(function()
		return rejoinCurrent()or browserHop()
	end)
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
	L.TeleportTab:Section({Title="NPC"})
	L.TeleportTab:Dropdown({
		Title="Select NPC",
		Values=safeValues(listNpcNames()),
		Flag="TeleportNpc",
		Callback=function(v)SelectedNpc=singleValue(v)end,
	})
	L.TeleportTab:Toggle({
		Title="Go To NPC",
		Default=false,
		Flag="GoToNpc",
		Callback=function(v)L.Logic.TeleportGo("npc",v)end,
	})
end)
pcall(function()
	L.TeleportTab:Section({Title="Island"})
	L.TeleportTab:Dropdown({
		Title="Select Island",
		Values=safeValues(listIslandNames()),
		Flag="TeleportIsland",
		Callback=function(v)SelectedIsland=singleValue(v)end,
	})
	L.TeleportTab:Toggle({
		Title="Go To Island",
		Default=false,
		Flag="GoToIsland",
		Callback=function(v)L.Logic.TeleportGo("island",v)end,
	})
end)
L.okServerUi,L.errServerUi=pcall(function()
	L.TeleportTab:Section({Title="Sea"})
	L.TeleportTab:Button({Title="Sea 1",Callback=function()task.spawn(invoke,5,"TravelMain")end})
	L.TeleportTab:Button({Title="Sea 2",Callback=function()task.spawn(invoke,5,"TravelDressrosa")end})
	L.TeleportTab:Button({Title="Sea 3",Callback=function()task.spawn(invoke,5,"TravelZou")end})
	L.TeleportTab:Section({Title="Server"})
	L.TeleportTab:Button({Title="Rejoin",Callback=function()task.spawn(rejoinServer)end})
	L.TeleportTab:Button({Title="Hop Server",Callback=function()task.spawn(hopServer)end})
end)
if not L.okServerUi then end
AutoThirdSeaRun=AutoThirdSeaRun or 0
thirdNotify=logOnly
function findThirdMob(name)
	for _,folder in ipairs({workspace:FindFirstChild("Enemies"),name~="rip_indra" and L.ReplicatedStorage or nil})do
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
		L.AttackTarget=mob
		local goal=part.Position+farmOffset()
		Combat.approach(CFrame.new(goal),6,function()return not AutoThirdSeaEnabled or not isAlive(mob)end)
		task.wait(0.1)
	end
	L.AttackTarget=nil
	return true
end
function visitBartilo(run)
	local goal=(findNpcPos({Npc="Bartilo"})or Vector3.new(-456.29,73.02,299.9))+Vector3.new(0,4,0)
	Move.to(CFrame.new(goal),function()return not AutoThirdSeaEnabled end)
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
		Move.to(CFrame.new(pos),function()return not AutoThirdSeaEnabled end)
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
			for _,limb in ipairs(L.LocalPlayer.Character:GetChildren())do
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
L.MythicFruits={"T-Rex","Mammoth","Dough","Shadow","Venom","Gas","Control","Spirit","Tiger","Leopard","Yeti","Kitsune","Dragon","Gravity"}
function isMythicFruit(name,rarity)
	if isLockedFruit(name)then return true end
	if (tonumber(rarity)or 0)>=4 then return true end
	for _,m in ipairs(L.MythicFruits)do
		if string.find(name,m,1,true)then return true end
	end
	return false
end
function backpackFruits()
	local list={}
	for _,c in ipairs({L.LocalPlayer.Character,L.LocalPlayer:FindFirstChild("Backpack")})do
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
FruitAlias={Blade={"Chop"},Eagle={"Falcon"},Creation={"Barrier"},Spider={"String"},Portal={"Door"},Lightning={"Rumble"},Pain={"Paw"},Tiger={"Leopard"}}
function getFruitList()
	local ok,res=invoke(5,"GetFruits",false)
	if ok and type(res)=="table" and next(res)~=nil then return res end
	ok,res=invoke(5,"GetFruits")
	if ok and type(res)=="table" and next(res)~=nil then return res end
	if not FruitListWarned then
		FruitListWarned=true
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
		local base=string.match(t.Name,"^(.-) Fruit$")
		local name=t:GetAttribute("OriginalName")or(base and(base.."-"..base))
		local price=name and prices[name]
		if price and price>=1000000 and not isMythicFruit(name)then return t,name end
	end
	return nil
end
function rollFruit()
	if os.clock()-(GachaAt or -math.huge)<600 then return false end
	GachaAt=os.clock()
	local rf=L.Net:FindFirstChild("RF/GachaNetworkRF")
	if not rf then
		thirdNotify("ไม่พบ GachaNetworkRF")
		return false
	end
	thirdNotify("ไม่มีผล 1M+ กำลังสุ่มผล")
	local ok,res=callTimeout(8,function()return rf:InvokeServer({Context="Purchase",BoxName="ZiolesGacha"})end)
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
		end
	end
end
function readStoredFruits()
	local answered=false
	for _,cmd in ipairs({"getInventory","getInventoryFruits"})do
		local finished,res=invoke(8,cmd)
		if type(res)=="table" then
			local list={}
			for _,item in pairs(res)do
				if type(item)=="table" and item.Name and(cmd=="getInventoryFruits" or item.Type=="Blox Fruit")then
					list[#list+1]=item
				end
			end
			answered=true
			if #list>0 then return list end
		end
	end
	if answered then return {}end
	return nil
end
function giveTrevor(run)
	local prices=fruitPrices()
	if not prices then return thirdNotify("อ่านราคาผลไม่ได้")end
	storeFruits(prices,function(name,price)return price<1000000 or isMythicFruit(name)end)
	for _,t in ipairs(backpackFruits())do
		if isMythicFruit(t:GetAttribute("OriginalName")or t.Name)then
			return thirdNotify("มีผล Mythical ในกระเป๋า เก็บเข้าคลังก่อน กันเสียผิดลูก")
		end
	end
	local tool,name=findTrevorTool(prices)
	if not tool then
		local inv=readStoredFruits()
		if not inv then thirdNotify("อ่านคลังผลไม่ได้ ข้ามไปสุ่ม/บินเก็บ")end
		local pick,best=nil,math.huge
		for _,item in ipairs(inv or {})do
			if item.Name then
				local price=prices[item.Name]or tonumber(item.Value)
				if price and price>=1000000 and price<best and not isMythicFruit(item.Name,item.Rarity)then
					pick,best=item.Name,price
				end
			end
		end
		if not pick and not tool then
			if rollFruit()then return end
			thirdNotify("บินหาผลในแมพ")
			collectWorldFruit(prices,run,function()return not AutoThirdSeaEnabled or run~=AutoThirdSeaRun end,1000000)
			return
		end
		if not AutoThirdSeaEnabled or run~=AutoThirdSeaRun then return end
		if pick then
			thirdNotify("หยิบผล "..pick.." จากคลัง")
			local _,loaded=invoke(5,"LoadFruit",pick)
			local t0=os.clock()
			repeat
				task.wait(0.25)
				tool,name=findTrevorTool(prices)
			until tool or os.clock()-t0>5
			if not tool then return thirdNotify("หยิบผลออกมาไม่สำเร็จ")end
		end
	end
	local hum=getHumanoid()
	if not hum or not AutoThirdSeaEnabled or run~=AutoThirdSeaRun then return end
	local npcPos=findNpcPos({Npc="Trevor"})
	if npcPos then
		local goal=npcPos+Vector3.new(0,4,0)
		thirdNotify("บินไปหา Trevor")
		Move.to(CFrame.new(goal),function()return not AutoThirdSeaEnabled or run~=AutoThirdSeaRun end)
		local root=getCharacterRoot()
		if not root or(root.Position-goal).Magnitude>15 then return thirdNotify("บินไปไม่ถึง Trevor")end
		ensureHoverVelocity(root)
		task.wait(0.5)
	else
		thirdNotify("ไม่พบตำแหน่ง Trevor ลองส่งผลจากตรงนี้")
	end
	hum=getHumanoid()
	if not hum or not tool.Parent or not AutoThirdSeaEnabled or run~=AutoThirdSeaRun then return end
	Equip.tool(tool)
	task.wait(0.5)
	thirdNotify("ให้ผล "..name.." แก่ Trevor")
	for _,step in ipairs({"1","2","3"})do
		if not AutoThirdSeaEnabled or run~=AutoThirdSeaRun then return end
		local _,res=invoke(5,"TalkTrevor",step)
		task.wait(0.5)
	end
end
function thirdStep(run)
	if FactoryBusy then return end
	if L.FarmEnabled or L.BossFarmEnabled or L.AutoSecondSeaEnabled then return thirdNotify("ปิด auto farm / boss / second sea ก่อน")end
	if L.Sea==3 then return thirdNotify("อยู่ Sea 3 แล้ว")end
	if L.Sea~=2 then
		if getPlayerLevel()>=1500 then travelToSea(2)end
		return
	end
	if getPlayerLevel()<1500 then return thirdNotify("ต้องเลเวล 1500 ขึ้นไป")end
	local _,unlock=invoke(5,"GetUnlockables")
	local _,bartilo=invoke(5,"BartiloQuestProgress","Bartilo")
	if os.clock()-(ThirdStateAt or 0)>10 then
		ThirdStateAt=os.clock()
	end
	if bartilo==3 then
		if type(unlock)~="table" then return thirdNotify("เช็กว่าส่งผลให้ Trevor แล้วหรือยังไม่ได้")end
		if not unlock.FlamingoAccess then return giveTrevor(run)end
	end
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
	if os.clock()-(ThirdDebugAt or 0)>15 then
		ThirdDebugAt=os.clock()
		local _,u=invoke(5,"GetUnlockables")
	end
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
			if pos then Move.to(CFrame.new(pos),function()return not AutoThirdSeaEnabled or findThirdMob("Swan Pirate")~=nil end)end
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
			if pos then Move.to(CFrame.new(pos),function()return not AutoThirdSeaEnabled or findThirdMob("Jeremy")~=nil end)end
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
			Move.to(CFrame.new(goal),function()return not AutoThirdSeaEnabled end)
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
L.Logic.AutoThirdSea=function(v)
	AutoThirdSeaEnabled=v
	AutoThirdSeaRun+=1
	BartiloSeen,BartiloAt,IndraAt=nil,nil,nil
	local run=AutoThirdSeaRun
	if not v then
		L.AttackTarget=nil
		if not isAnyAutomationActive()then Move.stop()end
		return
	end
	task.spawn(function()
		while AutoThirdSeaEnabled and run==AutoThirdSeaRun do
			local ok,err=pcall(thirdStep,run)
			if not ok then end
			task.wait(1)
		end
	end)
end
AutoFruitEnabled=false
AutoChestEnabled=false
L.AutoFruitRun=0
L.FruitSkip=setmetatable({},{__mode="k"})
function L.fruitPriceByName(prices,name)
	local base=string.match(name,"^(.-) Fruit$")
	if not base or base=="" then return nil end
	for key,price in pairs(prices)do
		if string.sub(key,1,#base+1)==base.."-" then return price end
	end
	return nil
end
function L.findWorldFruit(prices,minPrice)
	local root=getCharacterRoot()
	if not root then return nil end
	local best,bestDist=nil,math.huge
	for _,obj in ipairs(workspace:GetChildren())do
		if (obj:IsA("Tool")or obj:IsA("Model"))and string.find(obj.Name,"Fruit",1,true)
		and not(L.FruitSkip[obj]and L.FruitSkip[obj]>os.clock())then
			local handle=obj:FindFirstChild("Handle")
			if handle and handle:IsA("BasePart")then
				local price=L.fruitPriceByName(prices,obj.Name)
				if not price or price>=minPrice then
					local d=(handle.Position-root.Position).Magnitude
					if d<bestDist then best,bestDist=obj,d end
				end
			end
		end
	end
	return best
end
L.findChest=nil
function L.stopFruitFly()
	if L.FarmEnabled or L.AutoSecondSeaEnabled or AutoThirdSeaEnabled or L.BossFarmEnabled
		or HopFruitEnabled or RaidEnabled or TeleportActive then return end
	if AutoChestEnabled and L.findChest and L.findChest()then return end
	if L.HoverBV or L.NoclipOn or L.IsFlying then
		Move.stop()
	end
end
L.collectWorldFruitInner=nil
function collectWorldFruit(prices,runId,stopFn,minPrice)
	local result=L.collectWorldFruitInner(prices,runId,stopFn,minPrice)
	if not stopFn()then L.stopFruitFly()end
	return result
end
function L.collectWorldFruitInner(prices,runId,stopFn,minPrice)
	local fruit=L.findWorldFruit(prices,minPrice)
	local handle=fruit and fruit:FindFirstChild("Handle")
	if not handle then return false end
	local function gone()
		return stopFn()or fruit.Parent~=workspace
	end
	Move.to(CFrame.new(handle.Position),gone)
	if zoneContinue(handle.Position)and not gone()then Move.to(CFrame.new(handle.Position),gone)end
	local root=getCharacterRoot()
	if gone()or not root or(root.Position-handle.Position).Magnitude>10 then return false end
	Move.snap(handle.CFrame)
	if firetouchinterest then
		firetouchinterest(root,handle,0)
		task.wait()
		firetouchinterest(root,handle,1)
	end
	task.wait(1)
	if fruit.Parent==workspace then L.FruitSkip[fruit]=os.clock()+30 end
	return true
end
L.Logic.AutoFruit=function(v)
	AutoFruitEnabled=v
	L.AutoFruitRun+=1
	local run=L.AutoFruitRun
	if not v then
		if not isAnyAutomationActive()then Move.stop()end
		return
	end
	task.spawn(function()
		local prices
		local function stopped()return not AutoFruitEnabled or run~=L.AutoFruitRun end
		while not stopped()do
			local ok,err=pcall(function()
				if FactoryBusy or HopFruitEnabled or RaidEnabled or TeleportActive or L.FarmEnabled or L.BossFarmEnabled or L.AutoSecondSeaEnabled or AutoThirdSeaEnabled then return end
				prices=prices or fruitPrices()
				if not prices then return end
				collectWorldFruit(prices,run,stopped,0)
			end)
			if not ok then end
			task.wait(1)
		end
	end)
end
L.FruitTab=L.Window:Tab({Title="Fruit",Icon="shopping-cart"})
function openGameWindow(label,exactNames,keywords)
	local pg=L.LocalPlayer:FindFirstChild("PlayerGui")
	if not pg then return false end
	local function show(obj)
		if obj:IsA("ScreenGui")then
			obj.Enabled=true
		elseif obj:IsA("GuiObject")then
			obj.Visible=true
			local up=obj.Parent
			while up and up~=pg do
				if up:IsA("ScreenGui")then up.Enabled=true
				elseif up:IsA("GuiObject")then up.Visible=true end
				up=up.Parent
			end
		end
	end
	for _,name in ipairs(exactNames)do
		local obj=pg:FindFirstChild(name,true)
		if obj and(obj:IsA("GuiObject")or obj:IsA("ScreenGui"))then
			show(obj)
			return true
		end
	end
	local candidates={}
	for _,obj in ipairs(pg:GetDescendants())do
		if obj:IsA("GuiObject")or obj:IsA("ScreenGui")then
			local l=string.lower(obj.Name)
			for _,kw in ipairs(keywords)do
				if string.find(l,kw,1,true)then candidates[#candidates+1]=obj:GetFullName()break end
			end
		end
	end
	return false
end
FruitShopRun=0
function findFruitShopGui()
	local pg=L.LocalPlayer:FindFirstChild("PlayerGui")
	local holder=pg and pg:FindFirstChild("FruitShopAndDealer")
	local shop=holder and holder:FindFirstChild("Shop")
	return holder,shop
end
function showFruitShop()
	local holder,shop=findFruitShopGui()
	if not shop then return false end
	if holder:IsA("ScreenGui")then holder.Enabled=true end
	if shop:IsA("GuiObject")then shop.Visible=true end
	return true
end
function findFruitDealerNpc()
	for _,name in ipairs({"Blox Fruit Dealer","Blox Fruits Dealer","Fruit Dealer","Blox Fruit Seller"})do
		for _,root in ipairs({workspace,L.ReplicatedStorage})do
			local folder=root:FindFirstChild("NPCs")
			local npc=folder and folder:FindFirstChild(name)
			if npc then return npc,name end
		end
	end
	for _,root in ipairs({workspace,L.ReplicatedStorage})do
		local folder=root:FindFirstChild("NPCs")
		for _,npc in ipairs(folder and folder:GetChildren()or{})do
			if string.find(string.lower(npc.Name),"fruit",1,true)then return npc,npc.Name end
		end
	end
	return nil
end
function openFruitShop()
	if showFruitShop()then return true end
	FruitShopRun+=1
	local run=FruitShopRun
	task.spawn(function()
		local function finish()end
		local ok,err=pcall(function()
			local npc,name=findFruitDealerNpc()
			if not npc then
				notifyTele("ไม่พบ NPC ขายผลในแมพนี้","error")
				return
			end
			local pos=getNpcPosByName(name)
			if not pos then notifyTele("หาตำแหน่ง NPC ไม่เจอ","error")return end
			local function aborted()return run~=FruitShopRun end
			pcall(requestNpcStream,pos)
			local t1=os.clock()
			while not aborted()and os.clock()-t1<5 do
				local live=workspace:FindFirstChild("NPCs")
				live=live and live:FindFirstChild(name)or npc
				for _,d in ipairs(live:GetDescendants())do
					if d:IsA("ProximityPrompt")then
						pcall(function()
							d.MaxActivationDistance=math.huge
							d.RequiresLineOfSight=false
							d.HoldDuration=0
						end)
						if fireproximityprompt then pcall(fireproximityprompt,d)end
					elseif d:IsA("ClickDetector")then
						pcall(function()d.MaxActivationDistance=math.huge end)
						if fireclickdetector then pcall(fireclickdetector,d,0)end
					end
				end
				if showFruitShop()then
					notifyTele("เปิดหน้าต่างซื้อผลแล้ว (ระยะไกล)","success")
					return
				end
				task.wait(0.4)
			end
			if not aborted()then notifyTele("เปิด Shop จากระยะไกลไม่ได้ (เกมอาจเช็กระยะ)","error")end
		end)
		if not ok then warn("[Crystal] open fruit shop error:",err)end
		finish()
	end)
	return false
end
L.FruitTab:Section({Title="Fruit"})
L.FruitTab:Button({
	Title="Open blox fruit dealer",
	Callback=function()openFruitShop()end,
})
L.FruitTab:Toggle({
	Title="Auto Collect Fruit",
	Default=false,
	Flag="AutoCollectFruit",
	Callback=function(v)L.Logic.AutoFruit(v)end,
})

L.AutoChestRun=0
L.ChestSkip=setmetatable({},{__mode="k"})
L.ChestTry=setmetatable({},{__mode="k"})
L.lastChestWarn=0
function L.chestPart(obj)
	if obj:IsA("BasePart")then return obj end
	if obj:IsA("Model")then
		return obj.PrimaryPart or obj:FindFirstChild("RootPart")or obj:FindFirstChildWhichIsA("BasePart",true)
	end
	return nil
end
L.findChest=function()
	local root=getCharacterRoot()
	if not root then return nil,0 end
	local seen,list={},{}
	local function consider(obj)
		if not seen[obj]and(obj:IsA("BasePart")or obj:IsA("Model"))then
			seen[obj]=true
			list[#list+1]=obj
		end
	end
	pcall(function()
		for _,obj in ipairs(game:GetService("CollectionService"):GetTagged("_ChestTagged"))do consider(obj)end
	end)
	local models=workspace:FindFirstChild("ChestModels")
	for _,container in ipairs({workspace,models})do
		if container then
			for _,obj in ipairs(container:GetChildren())do
				if string.find(obj.Name,"Chest",1,true)then consider(obj)end
			end
		end
	end
	local best,bestDist=nil,math.huge
	for _,obj in ipairs(list)do
		local usable=obj.Parent~=nil and not obj:GetAttribute("IsDisabled")
			and not(L.ChestSkip[obj]and L.ChestSkip[obj]>os.clock())
		local part=usable and L.chestPart(obj)
		if part then
			local d=(part.Position-root.Position).Magnitude
			if d<bestDist then best,bestDist=obj,d end
		end
	end
	return best,#list
end
function L.collectChest(runId,stopFn)
	local chest,total=L.findChest()
	local part=chest and L.chestPart(chest)
	if not part then return false,total end
	local function gone()
		return stopFn()or not chest.Parent
	end
	Move.to(CFrame.new(part.Position+Vector3.new(0,3,0)),gone)
	if zoneContinue(part.Position)and not gone()then Move.to(CFrame.new(part.Position+Vector3.new(0,3,0)),gone)end
	local root=getCharacterRoot()
	if gone()or not root then return false,total end
	if(root.Position-part.Position).Magnitude>12 then
		L.ChestTry[chest]=(L.ChestTry[chest]or 0)+1
		if L.ChestTry[chest]>=3 then L.ChestSkip[chest]=os.clock()+30 L.ChestTry[chest]=nil end
		return false,total
	end
	Move.snap(part.CFrame)
	if firetouchinterest then
		firetouchinterest(root,part,0)
		task.wait()
		firetouchinterest(root,part,1)
	end
	task.wait()
	L.ChestTry[chest]=nil
	L.ChestSkip[chest]=os.clock()+20
	return true,total
end
L.Logic.AutoChest=function(v)
	AutoChestEnabled=v
	L.AutoChestRun+=1
	local run=L.AutoChestRun
	if not v then
		if not isAnyAutomationActive()then Move.stop()end
		return
	end
	task.spawn(function()
		local function stopped()return not AutoChestEnabled or run~=L.AutoChestRun end
		local lastTook=false
		while not stopped()do
			lastTook=false
			local ok,err=pcall(function()
				if FactoryBusy or HopFruitEnabled or RaidEnabled or TeleportActive or L.FarmEnabled or L.BossFarmEnabled or L.AutoSecondSeaEnabled or AutoThirdSeaEnabled then return end
				if AutoFruitEnabled and L.findWorldFruit({},0)then return end
				local took,total=L.collectChest(run,stopped)
				lastTook=took
				if not took and not stopped()then
					if total==0 and os.clock()-L.lastChestWarn>15 then
						L.lastChestWarn=os.clock()
					end
					if not L.findChest()then L.stopFruitFly()end
				end
			end)
			if not ok then end
			if lastTook then task.wait()else task.wait(0.3)end
		end
	end)
end
ItemsTab:Section({Title="Auto Buy"})
do
	local function loopToggle(title,flag,delay,action)
		local run=0
		ItemsTab:Toggle({Title=title,Default=false,Flag=flag,Callback=function(v)
			run+=1
			local my=run
			if not v then return end
			task.spawn(function()
				while my==run do
					local ok,err=pcall(action)
					if not ok then end
					task.wait(delay)
				end
			end)
		end})
	end
	loopToggle("Auto Buy Haki Color","AutoHakiColor",10,function()
		local found,offer=invoke(5,"ColorsDealer","1")
		if not found or not offer then return end
		local ok,res=invoke(5,"ColorsDealer","2")
	end)
	loopToggle("Auto Random Bone","AutoRandomBone",1,function()
		local ok,have=invoke(5,"Bones","Check")
		if ok and tonumber(have)and tonumber(have)<50 then return end
		local done,res=invoke(5,"Bones","Buy",1,1)
	end)
end
ItemsTab:Section({Title="Chest"})
ItemsTab:Toggle({
	Title="Auto Collect Chest",
	Default=false,
	Flag="AutoCollectChest",
	Callback=function(v)L.Logic.AutoChest(v)end,
})
HopFruitEnabled=false
HopFruitRun=0
L.Logic.HopFruit=function(v)
	HopFruitEnabled=v
	HopFruitRun+=1
	local run=HopFruitRun
	if not v then
		if not isAnyAutomationActive()then Move.stop()end
		return
	end
	task.spawn(function()
		local function stopped()return not HopFruitEnabled or run~=HopFruitRun end
		local prices
		task.wait(8) -- รอแมพและผลโหลดหลังเข้าเซิร์ฟ
		while not stopped()do
			local ok,err=pcall(function()
				if FactoryBusy or RaidEnabled or TeleportActive or L.FarmEnabled or L.BossFarmEnabled or L.AutoSecondSeaEnabled or AutoThirdSeaEnabled then return end
				prices=prices or fruitPrices()
				if L.findWorldFruit(prices or {},0)then
					collectWorldFruit(prices or {},run,stopped,0)
					return
				end
				for _,t in ipairs(backpackFruits())do StoreTried[t]=nil end
				storeFruits({},function()return true end)
				task.wait(2)
				if #backpackFruits()>0 then
					logOnly({Title="Hop Fruit",Content="ยังมีผลในกระเป๋าที่เก็บไม่ได้ จึงไม่ย้ายเซิร์ฟ"})
					task.wait(10)
					return
				end
				if not stopped()and not L.findWorldFruit(prices or {},0)then
					hopServer()
					task.wait(10)
				end
			end)
			if not ok then end
			task.wait(1)
		end
	end)
end
L.FruitTab:Toggle({
	Title="Hop Collect Fruit",
	Default=false,
	Flag="HopCollectFruit",
	Callback=function(v)L.Logic.HopFruit(v)end,
})
do
	local esp,notify=false,false
	local marks={}
	local seen=setmetatable({},{__mode="k"})
	local token={}
	getgenv().FruitEspToken=token
	local function clearMark(obj)
		if marks[obj]then marks[obj]:Destroy()marks[obj]=nil end
	end
	local function makeMark(handle)
		local gui=Instance.new("BillboardGui")
		gui.Name="FruitEsp"
		gui.AlwaysOnTop=true
		gui.Size=UDim2.fromOffset(200,36)
		gui.StudsOffset=Vector3.new(0,3,0)
		local label=Instance.new("TextLabel")
		label.BackgroundTransparency=1
		label.Size=UDim2.fromScale(1,1)
		label.Font=Enum.Font.GothamBold
		label.TextSize=14
		label.TextColor3=Color3.fromRGB(255,220,80)
		label.TextStrokeTransparency=0
		label.Parent=gui
		gui.Parent=handle
		return gui
	end
	local function scan()
		local root=getCharacterRoot()
		local found={}
		for _,obj in ipairs(workspace:GetChildren())do
			if (obj:IsA("Tool")or obj:IsA("Model"))and string.find(obj.Name,"Fruit",1,true)then
				local handle=obj:FindFirstChild("Handle")
				if handle and handle:IsA("BasePart")then
					found[obj]=true
					local dist=root and math.floor((handle.Position-root.Position).Magnitude)
					local text=obj.Name..(dist and ("\n"..dist.." studs")or "")
					if esp then
						if not marks[obj]or marks[obj].Parent~=handle then
							clearMark(obj)
							marks[obj]=makeMark(handle)
						end
						marks[obj].TextLabel.Text=text
					end
					if notify and not seen[obj]then
						local ok=Notify("พบผลไม้",obj.Name..(dist and (" ("..dist.." studs)")or ""),8)
						if ok then seen[obj]=true end
					end
				end
			end
		end
		for obj in pairs(marks)do
			if not esp or not found[obj]then clearMark(obj)end
		end
	end
	task.spawn(function()
		while getgenv().FruitEspToken==token do
			if esp or notify or next(marks)then pcall(scan)end
			task.wait(0.5)
		end
		for obj in pairs(marks)do clearMark(obj)end
	end)
	L.FruitTab:Toggle({
		Title="ESP Fruit",
		Default=false,
		Flag="FruitEsp",
		Callback=function(v)esp=v end,
	})
	L.FruitTab:Toggle({
		Title="Fruit Spawn Notify",
		Default=false,
		Flag="FruitNotify",
		Callback=function(v)
			notify=v
			if not v then table.clear(seen)end
		end,
	})
end
AutoStoreEnabled=false
AutoStoreRun=0
L.Logic.AutoStore=function(v)
	AutoStoreEnabled=v
	AutoStoreRun+=1
	local run=AutoStoreRun
	if not v then return end
	task.spawn(function()
		while AutoStoreEnabled and run==AutoStoreRun do
			local ok,err=pcall(function()
				if not AutoThirdSeaEnabled then storeFruits({},function()return true end)end
			end)
			if not ok then end
			task.wait(1)
		end
	end)
end
AutoRandomEnabled,AutoRandomRun=false,0
L.Logic.AutoRandomFruit=function(v)
	AutoRandomEnabled=v
	AutoRandomRun+=1
	local run=AutoRandomRun
	if not v then return end
	task.spawn(function()
		while AutoRandomEnabled and run==AutoRandomRun do
			local ok,err=pcall(function()
				local rf=L.Net:FindFirstChild("RF/GachaNetworkRF")
				if not rf then
					task.wait(15)
					return
				end
				local done,res=callTimeout(8,function()
					return rf:InvokeServer({Context="Purchase",BoxName="ZiolesGacha"})
				end)
			end)
			if not ok then end
			for _=1,30 do
				if not(AutoRandomEnabled and run==AutoRandomRun)then break end
				task.wait(1)
			end
		end
	end)
end
L.FruitTab:Toggle({
	Title="Auto random fruit",
	Default=false,
	Flag="AutoRandomFruit",
	Callback=function(v)fire("AutoRandomFruit",v)end,
})
L.FruitTab:Toggle({
	Title="Auto Store",
	Default=false,
	Flag="AutoStoreFruit",
	Callback=function(v)L.Logic.AutoStore(v)end,
})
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
L.Logic.AutoSnipe=function(v)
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
						if replied and res~=false and res~=nil then
							bought=true
							logOnly({Title="Auto Snipe",Content="ส่งคำสั่งซื้อ "..f.Name.." แล้ว หยุด snipe (ปิดแล้วเปิดใหม่ถ้าจะซื้ออีก)",Duration=8})
							return
						end
					end
				end
			end)
			if not ok then end
			if bought then
				AutoSnipeEnabled=false
				break
			end
			local t0=os.clock()
			while active()and os.clock()-t0<30 do task.wait(0.5)end
		end
	end)
end
L.FruitTab:Section({Title="Snipe"})
L.FruitTab:Dropdown({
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
L.FruitTab:Toggle({
	Title="Auto Snipe",
	Default=false,
	Flag="AutoSnipeFruit",
	Callback=function(v)L.Logic.AutoSnipe(v)end,
})
for name,a in pairs(L.Pending)do
	local fn=L.Logic[name]
	if fn then pcall(fn,table.unpack(a,1,a.n))end
end
table.clear(L.Pending)
L.Stopped=false
function StopAll()
	if L.Stopped then return end
	L.Stopped=true
	AutoFruitEnabled=false
	HopFruitEnabled=false
	AutoFactoryEnabled,FactoryBusy,FactoryActive=false,false,false
	table.clear(StyleWant)
	table.clear(SwordWant)
	BoltPending=false
	L.env.CrystalStyleLoop=(L.env.CrystalStyleLoop or 0)+1
	AutoFactoryRun+=1
	MasteryEnabled=false
	RaidBuyEnabled,KillAuraEnabled,RaidEnabled=false,false,false
	AutoStoreEnabled=false
	AutoSnipeEnabled=false
	L.FarmEnabled=false
	L.FarmRun+=1
	L.BossFarmEnabled=false
	L.BossRun+=1
	TeleportActive=false
	TeleportRun=(TeleportRun or 0)+1
	L.AutoSecondSeaEnabled=false
	L.AutoSecondSeaRun+=1
	AutoThirdSeaEnabled=false
	AutoThirdSeaRun+=1
	L.AutoStatsEnabled=false
	L.AutoStatsRun+=1
	L.AutoHakiEnabled=false
	L.AutoHakiRun+=1
	L.BringMobEnabled=false
	L.SecondSeaBusyKey=false
	L.AttackTarget=nil
	L.NameM=nil
	L.PosMon=nil
	clearPullState()
	L.env.CrystalAttackLoop=(L.env.CrystalAttackLoop or 0)+1
	L.env.CrystalBringLoop=(L.env.CrystalBringLoop or 0)+1
	L.env.CrystalStatusLoop=(L.env.CrystalStatusLoop or 0)+1
	L.env.CrystalSimLoop=(L.env.CrystalSimLoop or 0)+1
	for _,key in ipairs({"CrystalMobHold","CrystalMobNoclip","CrystalOwnConn","CrystalSitConn","CrystalFollowConn","CrystalZoneConn"})do
		if L.env[key]then L.env[key]:Disconnect()L.env[key]=nil end
	end
	for _,c in ipairs(L.env.CrystalSpawnConns or{})do pcall(function()c:Disconnect()end)end
	if L.env.CrystalSimConn then L.env.CrystalSimConn:Disconnect()end
	if L.AntiAfkConn then L.AntiAfkConn:Disconnect()L.AntiAfkConn=nil end
	if L.env.CrystalFlyUiConn then L.env.CrystalFlyUiConn:Disconnect()L.env.CrystalFlyUiConn=nil end
	pcall(setFlyHighlight,false)
	pcall(Move.stop)
	pcall(setNoclip,false)
	pcall(setDisableFx,false)
	pcall(function()
		local g=guiParents()[1]:FindFirstChild("CrystalKaitunSplash")
		if g then g:Destroy()end
	end)
	if L.CharAddedConn then L.CharAddedConn:Disconnect()end
	if L.PartAddedConn then
		L.PartAddedConn:Disconnect()
		L.PartAddedConn=nil
	end
end
pcall(function()
	local origDestroy=L.Window.Destroy
	if type(origDestroy)=="function" then
		L.Window.Destroy=function(self,...)
			StopAll()
			return origDestroy(self,...)
		end
	end
end)
L.env.CrystalHubCleanup=function()
	StopAll()
	pcall(function()L.Window:Destroy()end)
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
		if L.Stopped then return end
		for _,parent in ipairs(guiParents())do
			local ok,kids=pcall(function()return parent:GetChildren()end)
			if ok then
				for _,g in ipairs(kids)do
					if g:IsA("ScreenGui")and not L.GuiBefore[g] then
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
	end
end)
L.Window:SelectTab(3)
task.delay(3,function()
	if not HakiTouched then fire("AutoHaki",true)end
end)

do
	local run=(L.env.CrystalSwordLoop or 0)+1
	L.env.CrystalSwordLoop=run
	local inventory,inventoryAt={},-math.huge
	local function owned(name)
		for _,box in ipairs({L.LocalPlayer.Character,L.LocalPlayer:FindFirstChild("Backpack")})do
			if box and box:FindFirstChild(name)then return true end
		end
		if os.clock()-inventoryAt>=15 then
			inventoryAt=os.clock()
			local ok,inv=invoke(5,"getInventory")
			if ok and type(inv)=="table" then
				table.clear(inventory)
				for _,item in pairs(inv)do
					if type(item)=="table" and item.Name then inventory[item.Name]=item end
				end
			end
		end
		return inventory[name]~=nil
	end
	local function findBoss(names)
		for _,folder in ipairs({workspace:FindFirstChild("Enemies"),L.ReplicatedStorage})do
			for _,m in ipairs(folder and folder:GetChildren()or{})do
				for _,n in ipairs(names)do
					if m:IsA("Model")and sameMobName(m.Name,n)and isAlive(m)and getHitPart(m)then return m end
				end
			end
		end
		return nil
	end
	local oldToolTip
	local function useSword(on)
		if on then
			if not oldToolTip then oldToolTip=L.SelectedToolTip end
			L.SelectedToolTip="Sword"
		elseif oldToolTip then
			L.SelectedToolTip,oldToolTip=oldToolTip,nil
		end
	end
	local function stop()
		useSword(false)
		if not SwordActive then return end
		SwordActive=false
		L.AttackTarget=nil
		if not isAnyAutomationActive()then Move.stop()end
	end
	local lastBuy,lastYama,_,lastElite,lastRoll=-math.huge,-math.huge,-math.huge,-math.huge,-math.huge
	local eliteCount=0
	local ELITES={"Diablo","Deandre","Urban"}
	local function mapPart(...)
		local node=workspace:FindFirstChild("Map")
		for _,n in ipairs({...})do
			node=node and node:FindFirstChild(n)
		end
		return node
	end
	local joined,lastHop=os.clock(),-math.huge
	local told={}
	local function status(name,text)
		local last=told[name]
		if last and last.text==text and os.clock()-last.at<120 then return end
		told[name]={text=text,at=os.clock()}
		Notify(name,text,5)
	end
	local CAKE={["Cookie Crafter"]=true,["Cake Guard"]=true,["Baking Staff"]=true,["Head Baker"]=true}
	local lastLoad=-math.huge
	local function farmCake(want,label)
		local root=getCharacterRoot()
		if not root then return end
		local function stopped()
			return L.env.CrystalSwordLoop~=run or not SwordWant[want]
		end
		local mob,best=nil,math.huge
		local folder=workspace:FindFirstChild("Enemies")
		for _,m in ipairs(folder and folder:GetChildren()or{})do
			local part=CAKE[cleanMobName(m.Name)]and isAlive(m)and getHitPart(m)
			if part then
				local d=(part.Position-root.Position).Magnitude
				if d<best then mob,best=m,d end
			end
		end
		SwordActive=true
		status(want,label)
		if not mob then
			L.AttackTarget=nil
			local spot=getPatrolPos("Cookie Crafter")
			Move.to(CFrame.new(spot or Vector3.new(-2021.32,57.8,-12028.73)),stopped)
			return
		end
		local goal=getHitPart(mob).Position+farmOffset()
		L.AttackTarget=mob
		Combat.approach(CFrame.new(goal),6,function()return stopped()or not isAlive(mob)end)
		if stopped()or not isAlive(mob)then return end
		equipWeapon(mob)
		local mine={}
		for _,t in ipairs(collectTargets(nil,true)or{})do
			if CAKE[cleanMobName(t.mob.Name)]then mine[#mine+1]=t end
		end
		if #mine>0 then swing(mine)end
	end
	local torchNext,progress,progressAt=1,nil,-math.huge
	local function touch(part)
		local root=getCharacterRoot()
		if not root then return end
		Move.snap(part.CFrame)
		if firetouchinterest then
			firetouchinterest(root,part,0)
			task.wait()
			firetouchinterest(root,part,1)
		end
	end
	local function near(pos,stopped)
		SwordActive=true
		L.AttackTarget=nil
		Move.to(CFrame.new(pos),stopped)
		local root=getCharacterRoot()
		return not stopped()and root and(root.Position-pos).Magnitude<=10
	end
	local function held(name)
		local char,bag=L.LocalPlayer.Character,L.LocalPlayer:FindFirstChild("Backpack")
		return char and char:FindFirstChild(name)or bag and bag:FindFirstChild(name)
	end
	local BUTTON={["Oyster"]="Snow White",["Hot pink"]="Winter Sky",["Really red"]="Pure Red"}
	local tries={}
	local function summonIndra(chalice,stopped)
		local circle=mapPart("Boat Castle","Summoner","Circle")
		local altar=mapPart("Boat Castle","Summoner","Detection")
		if not circle or not altar then
			status("Tushita","หาแท่นเรียก rip_indra ไม่เจอ")
			local castle=mapPart("Boat Castle")
			if castle then near(castle:GetPivot().Position,stopped)end
			return
		end
		for _,button in ipairs(circle:GetChildren())do
			local color=button:IsA("BasePart")and BUTTON[button.BrickColor.Name]
			local lamp=color and button:FindFirstChild("Part")
			if lamp and lamp.BrickColor.Name~="Lime green" then
				if (tries[color]or 0)>=3 then
					status("Tushita","กดปุ่มสี "..color.." ไม่ติด (อาจยังไม่มีสีนี้)")
					if os.clock()-(tries.at or 0)>=60 then table.clear(tries)end
					return
				end
				status("Tushita","กำลังกดปุ่มสี "..color)
				invoke(5,"activateColor",color)
				if near(button.Position,stopped)then
					touch(button)
					task.wait(1)
					tries[color]=(tries[color]or 0)+1
					tries.at=os.clock()
				end
				return
			end
		end
		status("Tushita","วาง God's Chalice เรียก rip_indra")
		local hum=getHumanoid()
		if hum then Equip.tool(chalice)end
		if near(altar.Position,stopped)then touch(altar)task.wait(2)end
	end
	local doorTries=0
	local function openWay(door,stopped)
		local root=getCharacterRoot()
		if not root then return end
		local folder=workspace:FindFirstChild("Enemies")
		for _,m in ipairs(folder and folder:GetChildren()or{})do
			local part=string.find(m.Name,"Ghost",1,true)and isAlive(m)and getHitPart(m)
			if part and(part.Position-door.Position).Magnitude<=300 then
				status("Tushita","กำลังเคลียร์ผี")
				SwordActive=true
				L.AttackTarget=m
				local goal=part.Position+farmOffset()
				Combat.approach(CFrame.new(goal),6,function()return stopped()or not isAlive(m)end)
				if stopped()or not isAlive(m)then return end
				equipWeapon(m)
				Combat.strike(m)
				return
			end
		end
		if not near(door.Position,stopped)then return end
		touch(door)
		task.wait(2)
		if held("Holy Torch")then doorTries=0 return end
		doorTries+=1
		if doorTries<2 then return end
		status("Tushita","ประตูยังปิด กดสกิลพังกำแพงเอง")
		root=getCharacterRoot()
		if not root then return end
		Equip.byTooltip(L.SelectedToolTip)
		Move.snap(CFrame.lookAt(door.Position+door.CFrame.LookVector*15,door.Position))
		task.wait(5)
	end
	-- คืน "busy" = กำลังทำปริศนา, "wait" = รอเงื่อนไข, "fight" = ไปตี Longma ได้
	local function tushita(stopped)
		if os.clock()-progressAt>=5 then
			progressAt=os.clock()
			local ok,res=invoke(5,"TushitaProgress")
			progress=ok and type(res)=="table" and res or nil
		end
		if progress and progress.OpenedDoor then return "fight" end
		local char,bag,hum=L.LocalPlayer.Character,L.LocalPlayer:FindFirstChild("Backpack"),getHumanoid()
		local torch=char and char:FindFirstChild("Holy Torch")or bag and bag:FindFirstChild("Holy Torch")
		if torch and hum then
			local folder=mapPart("Turtle","QuestTorches")
			local target=folder and folder:FindFirstChild("Torch"..torchNext)
			if not target then
				status("Tushita","หาคบเพลิงจุดที่ "..torchNext.." ไม่เจอ")
				return "busy"
			end
			status("Tushita","จุดคบเพลิง "..torchNext.."/5")
			Equip.tool(torch)
			local part=target:IsA("BasePart")and target or target:FindFirstChildWhichIsA("BasePart",true)
			if part and near(part.Position,stopped)then
				touch(part)
				task.wait(1)
				torchNext=torchNext%5+1
				progressAt=-math.huge
			end
			return "busy"
		end
		torchNext=1
		local enemies=workspace:FindFirstChild("Enemies")
		local indra=false
		for _,folder in ipairs({enemies,L.ReplicatedStorage})do
			for _,m in ipairs(folder and folder:GetChildren()or{})do
				if m:IsA("Model")and string.find(m.Name,"rip_indra",1,true)and isAlive(m)then indra=true end
			end
		end
		if indra then
			local door=mapPart("Waterfall","SecretRoom","Room","Door","Door","Hitbox")
			if not door then
				status("Tushita","หาประตูลับไม่เจอ เข้าประตูเองแล้วระบบจะจุดคบเพลิงต่อ")
				return "busy"
			end
			openWay(door,stopped)
			return "busy"
		end
		local chalice=held("God's Chalice")
		if chalice then
			summonIndra(chalice,stopped)
			return "busy"
		end
		if progress then
			status("Tushita","รอ rip_indra เกิด (ถ้าจะเรียกเองต้องมี God's Chalice)")
			return "wait"
		end
		return "fight"
	end
	local function step()
		if FactoryBusy or L.FarmEnabled or L.BossFarmEnabled or RaidEnabled or AutoRengokuEnabled then return stop()end
		local waiting,needCake,train=false,false,nil
		for _,sw in ipairs(SwordList)do
			local name,sea,bosses=sw[1],sw[2],sw[3]
			if not SwordWant[name] then
				told[name]=nil
			elseif owned(name)then
				status(name,"มีดาบนี้แล้ว")
			elseif L.Sea~=sea then
				status(name,"ต้องอยู่โลก "..sea)
			else
				local function stopped()return L.env.CrystalSwordLoop~=run or not SwordWant[name] end
				if name=="Yama" then
					if os.clock()-lastYama>=15 then
						lastYama=os.clock()
						local ok,count=invoke(5,"EliteHunter","Progress")
						if ok then eliteCount=tonumber(count)or eliteCount end
					end
					if eliteCount<30 then
						bosses=ELITES
						if findBoss(ELITES)and os.clock()-lastElite>=15 then
							lastElite=os.clock()
							invoke(5,"EliteHunter")
						end
					else
						local handle=mapPart("Waterfall","SealedKatana","Handle")
						local click=handle and handle:FindFirstChild("ClickDetector")
						local water=mapPart("Waterfall")
						local spot=handle and handle.Position or water and water:GetPivot().Position
						local root=getCharacterRoot()
						if spot and root then
							if(root.Position-spot).Magnitude>10 then
								SwordActive=true
								Move.to(CFrame.new(spot),stopped)
							elseif click and fireclickdetector then
								fireclickdetector(click)
							end
							return
						end
					end
				end
				if name=="True Triple Katana" then
					if os.clock()-lastBuy>=30 then
						lastBuy=os.clock()
						for _,i in ipairs({"1","2","3"})do invoke(5,"LegendarySwordDealer",i)end
						invoke(5,"MysteriousMan","1")
						invoke(5,"MysteriousMan","2")
					end
				elseif bosses then
					if name=="Cursed Dual Katana" then
						local ready=true
						for _,sword in ipairs({"Yama","Tushita"})do
							if not owned(sword)then
								status(name,"ต้องมี "..sword.." ก่อน")
								ready=false
								break
							end
							local item=inventory[sword]
							local mastery=item and tonumber(item.Mastery)
							if mastery and mastery<350 then
								train=train or sword
								ready=false
								break
							end
						end
						if not ready then
							bosses={}
						elseif not findBoss(bosses)then
							status(name,"Mastery ครบแล้ว ทำ 6 เควสที่ Crypt Master เอง")
							bosses={}
						end
					end
					if name=="Tushita" then
						local state=tushita(stopped)
						if state=="busy" then return end
						if state=="wait" then bosses,waiting={},true end
					end
					if name=="Hallow Scythe" and not findBoss(bosses)then
						local bag=L.LocalPlayer:FindFirstChild("Backpack")
						local char=L.LocalPlayer.Character
						local essence=char and char:FindFirstChild("Hallow Essence")or bag and bag:FindFirstChild("Hallow Essence")
						if not essence then
							if os.clock()-lastRoll>=10 then
								lastRoll=os.clock()
								invoke(5,"Bones","Buy",1,1)
							end
						else
							local altar=mapPart("Haunted Castle","Summoner","Detection")
							local castle=mapPart("Haunted Castle")
							local spot=altar and altar.Position or castle and castle:GetPivot().Position
							local hum=getHumanoid()
							if spot and hum then
								SwordActive=true
								Equip.tool(essence)
								Move.to(CFrame.new(spot),stopped)
								return
							end
						end
					end
					local boss=findBoss(bosses)
					local root=getCharacterRoot()
					if boss and root then
						SwordActive=true
						useSword(name=="Cursed Dual Katana")
						local part=getHitPart(boss)
						local goal=part.Position+farmOffset()
						L.AttackTarget=boss
						Combat.approach(CFrame.new(goal),6,function()return stopped()or not isAlive(boss)end)
						if not stopped()and isAlive(boss)then
							equipWeapon(boss)
							Combat.strike(boss)
						end
						return
					end
					if name=="Spikey Trident" then
						needCake=true
					elseif #bosses>0 then
						if name~="Shark Anchor" and name~="Cursed Dual Katana" then waiting=true end
						status(name,"บอสยังไม่เกิด")
					end
				end
			end
		end
		if train then
			useSword(true)
			local char,bag=L.LocalPlayer.Character,L.LocalPlayer:FindFirstChild("Backpack")
			if not(char and char:FindFirstChild(train)or bag and bag:FindFirstChild(train))then
				if os.clock()-lastLoad>=5 then
					lastLoad=os.clock()
					invoke(5,"LoadItem",train)
				end
				return
			end
			return farmCake("Cursed Dual Katana","ฟาร์ม Mastery "..train.." ให้ถึง 350")
		end
		if needCake then
			useSword(false)
			return farmCake("Spikey Trident","ฟาร์มม็อบเค้กเรียกบอส")
		end
		stop()
		local char,bag=L.LocalPlayer.Character,L.LocalPlayer:FindFirstChild("Backpack")
		local holding=char and char:FindFirstChild("God's Chalice")or bag and bag:FindFirstChild("God's Chalice")
		if waiting and not holding and SwordHop and not next(EventWant)and not TeleportActive
			and os.clock()-joined>=15 and os.clock()-lastHop>=20 then
			lastHop=os.clock()
			hopServer()
		end
	end
	task.spawn(function()
		while L.env.CrystalSwordLoop==run do
			local ok=true
			if next(SwordWant)then ok=pcall(step)else stop()end
			task.wait(not ok and 2 or SwordActive and 0.12 or 1)
		end
	end)
end

;(function()
	EventActive=false
	local id=(L.env.CrystalEventLoop or 0)+1
	L.env.CrystalEventLoop=id
	local joined=os.clock()
	local lastElite,lastRoll,lastHop=-math.huge,-math.huge,-math.huge
	local chestOn=false
	local ELITES={"Diablo","Deandre","Urban"}
	local function chest(v)
		if chestOn==v then return end
		if v and AutoChestEnabled then return end
		chestOn=v
		L.Logic.AutoChest(v)
	end
	local function stop()
		if not EventActive then return end
		EventActive=false
		L.AttackTarget=nil
		if not isAnyAutomationActive()then Move.stop()end
	end
	local function findBoss(names)
		for _,folder in ipairs({workspace:FindFirstChild("Enemies"),L.ReplicatedStorage})do
			for _,m in ipairs(folder and folder:GetChildren()or{})do
				for _,n in ipairs(names)do
					if m:IsA("Model")and sameMobName(m.Name,n)and isAlive(m)and getHitPart(m)then return m end
				end
			end
		end
	end
	local function item(name)
		local char,bag=L.LocalPlayer.Character,L.LocalPlayer:FindFirstChild("Backpack")
		return char and char:FindFirstChild(name)or bag and bag:FindFirstChild(name)
	end
	local function mapNode(...)
		local node=workspace:FindFirstChild("Map")
		for _,n in ipairs({...})do node=node and node:FindFirstChild(n)end
		return node
	end
	local function fight(boss,off)
		local root=getCharacterRoot()
		if not root then return end
		EventActive=true
		local goal=getHitPart(boss).Position+farmOffset()
		L.AttackTarget=boss
		Combat.approach(CFrame.new(goal),6,function()return off()or not isAlive(boss)end)
		if off()or not isAlive(boss)then return end
		equipWeapon(boss)
		Combat.strike(boss)
	end
	local function summon(tool,spot,off)
		local root,hum=getCharacterRoot(),getHumanoid()
		if not root or not hum or not spot then return end
		EventActive=true
		Equip.tool(tool)
		if(root.Position-spot.Position).Magnitude>5 then
			Move.to(CFrame.new(spot.Position),off)
		end
	end
	local function hop()
		if os.clock()-joined<15 or os.clock()-lastHop<20 then return end
		lastHop=os.clock()
		stop()
		hopServer()
	end
	local function step()
		if not(EventWant.DarkChest and L.Sea==2)then chest(false)end
		if FactoryBusy or L.FarmEnabled or L.BossFarmEnabled or RaidEnabled or AutoRengokuEnabled or TeleportActive or SwordActive then
			chest(false)
			return stop()
		end
		local function off(...)
			local keys={...}
			return function()
				if L.env.CrystalEventLoop~=id then return true end
				for _,k in ipairs(keys)do if EventWant[k]then return false end end
				return true
			end
		end
		if L.Sea==2 then
			if not(EventWant.DarkFarm or EventWant.DarkChest or EventWant.DarkHop)then return stop()end
			local boss=findBoss({"Darkbeard"})
			local fist=item("Fist of Darkness")
			if boss then
				chest(false)
				return fight(boss,off("DarkFarm","DarkChest","DarkHop"))
			end
			if EventWant.DarkChest then
				if fist then
					chest(false)
					return summon(fist,mapNode("DarkbeardArena","Summoner","Detection"),off("DarkChest"))
				end
				stop()
				chest(true)
				if EventWant.DarkHop and os.clock()-joined>180 then chest(false)hop()end
				return
			end
			stop()
			if EventWant.DarkHop and not fist then hop()end
			return
		end
		if L.Sea~=3 then return stop()end
		if EventWant.EliteFarm or EventWant.EliteHop then
			local elite=findBoss(ELITES)
			if elite then
				if os.clock()-lastElite>=15 then
					lastElite=os.clock()
					invoke(5,"EliteHunter")
				end
				return fight(elite,off("EliteFarm","EliteHop"))
			end
		end
		if EventWant.ReaperFarm or EventWant.ReaperSpawn or EventWant.ReaperHop then
			local reaper=findBoss({"Soul Reaper"})
			if reaper and(EventWant.ReaperFarm or EventWant.ReaperHop)then
				return fight(reaper,off("ReaperFarm","ReaperHop"))
			end
			if not reaper and EventWant.ReaperSpawn then
				local essence=item("Hallow Essence")
				if essence then
					return summon(essence,mapNode("Haunted Castle","Summoner","Detection"),off("ReaperSpawn"))
				end
				if os.clock()-lastRoll>=10 then
					lastRoll=os.clock()
					invoke(5,"Bones","Buy",1,1)
				end
			end
		end
		if EventWant.CastleRaid then
			local castle,root=mapNode("Boat Castle"),getCharacterRoot()
			if castle and root then
				local center=castle:GetPivot().Position
				local enemies=workspace:FindFirstChild("Enemies")
				local mob,best=nil,math.huge
				for _,m in ipairs(enemies and enemies:GetChildren()or{})do
					local part=isAlive(m)and getHitPart(m)
					if part and(part.Position-center).Magnitude<1000 then
						local d=(part.Position-root.Position).Magnitude
						if d<best then mob,best=m,d end
					end
				end
				if mob then return fight(mob,off("CastleRaid"))end
				if(root.Position-center).Magnitude>300 then
					EventActive=true
					Move.to(CFrame.new(center+Vector3.new(0,60,0)),off("CastleRaid"))
					return
				end
			end
		end
		stop()
		local holding=EventWant.StopChalice and item("God's Chalice")
		if not holding and(EventWant.EliteHop or EventWant.ReaperHop)then hop()end
	end
	task.spawn(function()
		while L.env.CrystalEventLoop==id do
			local ok=true
			if next(EventWant)then
				ok=pcall(step)
			else
				chest(false)
				stop()
			end
			task.wait(not ok and 2 or EventActive and 0.12 or 1)
		end
	end)
end)()

if L.Kaitun then
	-- ไอคอนและชื่อ Crystal Hub กลางจอ
	pcall(function()
		local parent=guiParents()[1]
		local old=parent:FindFirstChild("CrystalKaitunSplash")
		if old then old:Destroy()end
		local gui=Instance.new("ScreenGui")
		gui.Name="CrystalKaitunSplash"
		gui.ResetOnSpawn=false
		gui.IgnoreGuiInset=true
		gui.DisplayOrder=999
		L.GuiBefore[gui]=true
		local icon=Instance.new("ImageLabel")
		icon.AnchorPoint=Vector2.new(0.5,0.5)
		icon.Position=UDim2.new(0.5,0,0.5,-30)
		icon.Size=UDim2.fromOffset(120,120)
		icon.BackgroundTransparency=1
		icon.Image="rbxthumb://type=Asset&id=103653520682670&w=420&h=420"
		icon.Parent=gui
		local title=Instance.new("TextLabel")
		title.AnchorPoint=Vector2.new(0.5,0.5)
		title.Position=UDim2.new(0.5,0,0.5,55)
		title.Size=UDim2.fromOffset(300,40)
		title.BackgroundTransparency=1
		title.Font=Enum.Font.FredokaOne
		title.Text="Crystal Hub"
		title.TextSize=32
		title.TextColor3=Color3.new(1,1,1)
		title.TextStrokeTransparency=0.3
		title.Parent=gui
		gui.Parent=parent
	end)
	task.spawn(function()
		local id=(L.env.CrystalKaitunLoop or 0)+1
		L.env.CrystalKaitunLoop=id
		local cfg=_G.OneClickSettings or{}
		local mastery=cfg["Farm Sword Mastery"]or{}
		local current,since=nil,0
		local saberRetry,thirdRetry,fruitAt,invAt,swordRetry,guitarAt=0,0,0,-math.huge,0,0
		local inventory={}
		local warpAt,warpTries=0,0

		local function switch(name)
			if current==name then return end
			if current=="AutoRaid" then fire("AutoBuyChip",false)end
			if current then fire(current,false)end
			current,since=name,os.clock()
			if name then fire(name,true)end
		end
		local function data(key)
			local d=L.LocalPlayer:FindFirstChild("Data")
			local v=d and d:FindFirstChild(key)
			return v and v.Value
		end
		local function refresh()
			if os.clock()-invAt<30 then return end
			local ok,inv=invoke(5,"getInventory")
			if ok and type(inv)=="table" then inventory,invAt=inv,os.clock()end
		end
		local function owned(name)
			for _,item in pairs(inventory)do
				if type(item)=="table" and item.Name==name then return true end
			end
			return false
		end

		-- ซื้อผลจาก NPC (ซื้อแล้วได้พลังเลย) MainFruits มาก่อน
		local function fruits()
			if os.clock()-fruitAt<60 then return end
			fruitAt=os.clock()
			local have=data("DevilFruit")or ""
			local main=cfg.MainFruits or{}
			if table.find(main,have)or isLockedFruit(have)then return end
			local function try(list)
				for _,name in ipairs(list or{})do
					local ok,res=invoke(5,"PurchaseRawFruit",name)
					if ok and res and data("DevilFruit")==name then return true end
				end
			end
			if not try(main)and have=="" then try(cfg.RegularFruits)end
		end

		-- ดาบที่ยังไม่ตัน (Mastery < 600) ตามเงื่อนไขที่ตั้ง
		local function nextSword()
			if not mastery.Enabled then return nil end
			for _,item in pairs(inventory)do
				if type(item)=="table" and item.Type=="Sword" and(tonumber(item.Mastery)or 0)<600 then
					local want
					if mastery.Mode=="Selected" then
						want=table.find(mastery.Swords or{},item.Name)
					else
						want=(tonumber(item.Rarity)or 0)>=(mastery.MinRarity or 3)
					end
					if want then return item.Name end
				end
			end
		end

		-- งานเก็บของหลังเลเวลพร้อม แต่ละงานคืน true ถ้ารอบนี้มีงานทำ
		local status="กำลังเตรียมระบบ"
		local tasks={}
		function tasks.Saber(level,now)
			if not(cfg.Saber and level>=200 and not owned("Saber")and now>=saberRetry)then return false end
			status="ทำเควส Saber"
			if L.Sea~=1 then travelToSea(1)return true end
			if current~="AutoSaber" then switch("AutoSaber")return true end
			if now-since<600 then return true end
			saberRetry=now+1200
			return false
		end
		function tasks.BossSword()
			for _,sw in ipairs({{"Cursed Dual Katana","Cursed Dual Katana"},{"Farm Shark Anchor","Shark Anchor"}})do
				local name=sw[2]
				if cfg[sw[1]]and L.Sea==3 and not owned(name)and os.clock()>=swordRetry then
					status="หาดาบ "..name
					switch(nil)
					SwordWant[name]=true
					task.wait(10)
					if SwordActive then return true end
					SwordWant[name]=nil
					swordRetry=os.clock()+300 -- บอสยังไม่เกิด
				end
			end
			return false
		end
		function tasks.Guitar(level,now)
			if cfg["Skull Guitar"]and L.Sea==3 and not owned("Skull Guitar")and now>=guitarAt then
				guitarAt=now+300
				fire("BuyGun","Skull Guitar") -- ได้เมื่อวัตถุดิบ/เควสครบแล้ว
			end
			return false
		end
		function tasks.Raid(level,now)
			local frags=tonumber(data("Fragments"))or 0
			if not(L.Sea~=1 and level>=1100 and frags<(cfg.FragmentsCap or 0))then return false end
			status=("ลงเรด หา Fragments %d/%d"):format(frags,cfg.FragmentsCap or 0)
			if current~="AutoRaid" then
				RaidChip,ChipRarity="Flame",{} -- ซื้อชิปด้วย Beli ไม่เอาผลไปแลก
				switch(nil)
				fire("AutoBuyChip",true)
				current,since="AutoRaid",now
				fire("AutoRaid",true)
			end
			return true
		end
		function tasks.Mastery()
			local sword=nextSword()
			if not sword then return false end
			status="ฟาร์มมาสดาบ "..sword
			if not(L.LocalPlayer.Backpack:FindFirstChild(sword)or L.LocalPlayer.Character and L.LocalPlayer.Character:FindFirstChild(sword))then
				invoke(5,"LoadItem",sword)
			end
			MasteryType="Sword"
			switch("AutoMastery")
			return true
		end
		local function extras(level,now)
			-- เปลี่ยนลำดับได้ด้วย _G.OneClickSettings.TaskOrder
			for _,key in ipairs(cfg.TaskOrder or{"Saber","BossSword","Guitar","Raid","Mastery"})do
				if tasks[key]and tasks[key](level,now)then return true end
			end
			if current=="AutoRaid" then switch(nil)end
			return false
		end

		-- หน้าจอบอกสถานะ
		local gui=Instance.new("ScreenGui")
		gui.Name="CrystalKaitunStatus"
		gui.ResetOnSpawn=false
		gui.DisplayOrder=999
		local label=Instance.new("TextLabel")
		label.AnchorPoint=Vector2.new(0.5,0)
		label.Position=UDim2.new(0.5,0,0.16,0)
		label.Size=UDim2.fromOffset(300,48)
		label.BackgroundColor3=Color3.fromRGB(20,15,35)
		label.BackgroundTransparency=0.25
		label.TextColor3=Color3.new(1,1,1)
		label.Font=Enum.Font.GothamBold
		label.TextSize=14
		label.TextWrapped=true
		label.Parent=gui
		Instance.new("UICorner",label).CornerRadius=UDim.new(0,8)
		local parent=(gethui and gethui())or L.LocalPlayer:WaitForChild("PlayerGui")
		local old=parent:FindFirstChild(gui.Name)
		if old then old:Destroy()end
		gui.Parent=parent
		task.spawn(function()
			local started=os.clock()
			while L.env.CrystalKaitunLoop==id and not L.Stopped and gui.Parent do
				local t=math.floor(os.clock()-started)
				label.Text=("ไก่ตัน: %s\nLv.%s | โลก %s | %02d:%02d:%02d"):format(
					status,tostring(getPlayerLevel()),tostring(L.Sea),t//3600,t//60%60,t%60)
				task.wait(1)
			end
			gui:Destroy()
		end)

		-- โหมดลื่น: ตีเร็ว ปิดเอฟเฟกต์ ลดกราฟิก
		local function lowGfx(o)
			pcall(function()
				if o:IsA("BasePart")then
					o.Material=Enum.Material.SmoothPlastic
					o.Reflectance=0
					o.CastShadow=false
				elseif o:IsA("Decal")then
					o.Transparency=1
				elseif o:IsA("PostEffect")then
					o.Enabled=false
				end
			end)
		end
		L.AttackCfg.Fast=true
		setDisableFx(true)
		pcall(function()settings().Rendering.QualityLevel=Enum.QualityLevel.Level01 end)
		local lighting=game:GetService("Lighting")
		pcall(function()lighting.GlobalShadows=false lighting.FogEnd=9e9 end)
		pcall(function()
			local t=workspace.Terrain
			t.WaterWaveSize,t.WaterWaveSpeed,t.WaterReflectance=0,0,0
		end)
		local gfxConn=workspace.DescendantAdded:Connect(lowGfx)
		for _,root in ipairs({workspace,lighting})do
			for i,o in ipairs(root:GetDescendants())do
				lowGfx(o)
				if i%500==0 then task.wait()end
			end
		end

		task.wait(3)
		if cfg.blackscreen then game:GetService("RunService"):Set3dRenderingEnabled(false)end
		L.SelectedStats={"Melee"}
		fire("AutoStats",true)

		while L.env.CrystalKaitunLoop==id and not L.Stopped do
			pcall(function()
				local level,now=getPlayerLevel(),os.clock()
				-- อัพหมัดให้ตันก่อน แล้วค่อยอัพป้องกัน
				local melee=getStatLevel("Melee")
				local meleeFull=(melee and melee>=L.MaxStat)or os.clock()<(L.StatBlock.Melee or 0)
				L.SelectedStats={meleeFull and "Defense" or "Melee"}
				refresh()
				fruits()
				if cfg.Godhuman and level>=1500 and not StyleWant["Godhuman"]then
					StyleWant["Godhuman"]=true
					StyleKick=(StyleKick or 0)+1
				end

				-- เลเวลถึงแล้วแต่อยู่โลกต่ำกว่า: วาปตรงไปโลกนั้นก่อน (ได้เฉพาะโลกที่ปลดแล้ว)
				local want=getExpectedSeaForLevel(level)
				local saberJob=(not cfg.MainIsFarmLevel or level>=(cfg.MaxLevel or 2800))and cfg.Saber and not owned("Saber")and now>=saberRetry
				if L.Sea<want and warpTries<3 and not saberJob then
					switch(nil)
					status="วาปไปโลก "..want
					if now>=warpAt then
						warpAt=now+20
						warpTries+=1
						travelToSea(want)
					end
					return
				end

				if L.Sea==1 and level>=200 and level<700 and not owned("Saber")and now>=saberRetry then
					status="ทำเควส Saber"
					if current~="AutoSaber" then switch("AutoSaber")return end
					if now-since<600 then return end
					saberRetry=now+1200
				end
				if L.Sea==1 and level>=700 then
					status="ปลดโลก 2"
					switch("AutoSecondSea")
					if not L.AutoSecondSeaEnabled then travelToSea(2)end
					return
				end
				if L.Sea==2 and level>=1500 and now>=thirdRetry then
					status="ปลดโลก 3"
					if current~="AutoThirdSea" then switch("AutoThirdSea")return end
					if now-since<600 then return end
					thirdRetry=now+1200
				end

				-- MainIsFarmLevel = ฟาร์มเวลให้ถึง MaxLevel ก่อนค่อยเก็บของ
				local ready=not cfg.MainIsFarmLevel or level>=(cfg.MaxLevel or 2800)
				if ready and extras(level,now)then return end
				status="ฟาร์มเวล"
				switch("FarmToggle")
			end)
			task.wait(5)
		end
		gfxConn:Disconnect()
	end)
end

-- Settings / AutoConfig
if not L.Kaitun then
	local Settings = L.Window:Tab({ Title = "Settings", Icon = "sliders-horizontal" })

	Settings:Section({ Title = "Theme" })

	local ThemeDrop = Settings:Dropdown({
		Title = "Select Theme",
		Values = L.CrystalUI.ThemeNames,
		Value = L.CrystalUI.CurrentTheme,
		Callback = function(name) L.Window:SetTheme(name) end,
	})

	local FontDrop = Settings:Dropdown({
		Title = "Font",
		Values = L.CrystalUI.FontNames,
		Value = L.CrystalUI.CurrentFont,
		Callback = function(name) L.CrystalUI:SetFont(name) end,
	})

	Settings:Colorpicker({
		Title = "Custom Accent",
		Default = Color3.fromRGB(152, 108, 226),
		Callback = function(c) L.Window:SetTheme({ Purple = c, Pink = c }) end,
	})

	Settings:Section({ Title = "Config" })

	local HttpService = game:GetService("HttpService")
	local FOLDER = "CrystalHub"
	local canSave = writefile and readfile and isfile and isfolder and makefolder and listfiles

	-- บันทึกทุกปุ่ม/ค่าที่สร้างในแท็บอื่น (เก็บจาก CfgSaved อัตโนมัติ)
	local Saved = { UITheme = ThemeDrop, UIFont = FontDrop }
	for key, obj in pairs(CfgSaved) do Saved[key] = obj end

	local function Say(text, kind)
		L.Window:Notify({ Title = "Config", Content = text, Duration = 3, Type = kind or "success" })
	end

	local function ListConfigs()
		local names = {}
		if canSave and isfolder(FOLDER) then
			for _, path in ipairs(listfiles(FOLDER)) do
				local name = path:match("([^/\\]+)%.json$")
				if name then table.insert(names, name) end
			end
		end
		table.sort(names)
		return names
	end

	local NameInput = Settings:Input({ Title = "Config Name", Placeholder = "default" })

	local ConfigDrop = Settings:Dropdown({ Title = "Select Config", Values = ListConfigs() })

	local function PathOf(name)
		return FOLDER .. "/" .. name .. ".json"
	end

	local function Encode()
		local data = {}
		for key, obj in pairs(Saved) do
			pcall(function()
				local v = obj:Get()
				if typeof(v) == "Color3" then
					v = { color = { v.R, v.G, v.B } }
				elseif typeof(v) == "EnumItem" then
					v = v.Name
				end
				data[key] = v
			end)
		end
		return HttpService:JSONEncode(data)
	end

	local function WriteConfig(name, json)
		return (pcall(function()
			if not isfolder(FOLDER) then makefolder(FOLDER) end
			writefile(PathOf(name), json or Encode())
		end))
	end

	local function ReadConfig(name)
		return (pcall(function()
			local data = HttpService:JSONDecode(readfile(PathOf(name)))
			-- ตั้งค่าตัวเลือกก่อน แล้วค่อยเปิด Toggle
			for _, toggles in ipairs({ false, true }) do
				for key, obj in pairs(Saved) do
					local v = data[key]
					if v ~= nil and (type(v) == "boolean") == toggles then
						if type(v) == "table" and v.color then v = Color3.new(table.unpack(v.color)) end
						pcall(function() obj:Set(v, true) end)
					end
				end
			end
		end))
	end

	local function SaveConfig()
		if not canSave then return Say("ตัวรันนี้ไม่รองรับการบันทึกไฟล์", "error") end
		local name = NameInput:Get():gsub("[^%w_%- ]", "")
		if name == "" then name = ConfigDrop:Get() or "default" end

		if not WriteConfig(name) then return Say("บันทึกไม่สำเร็จ", "error") end
		ConfigDrop:Refresh(ListConfigs())
		ConfigDrop:Set(name, false)
		Say("บันทึก " .. name .. " แล้ว")
	end

	local function LoadConfig()
		local name = ConfigDrop:Get()
		if not canSave or not name or not isfile(PathOf(name)) then return Say("เลือก config ก่อน", "warning") end
		if not ReadConfig(name) then return Say("ไฟล์ config เสีย", "error") end
		Say("โหลด " .. name .. " แล้ว")
	end

	Settings:Button({ Title = "Save Config", Callback = SaveConfig })
	Settings:Button({ Title = "Load Config", Callback = LoadConfig })
	Settings:Button({ Title = "Refresh List", Callback = function() ConfigDrop:Refresh(ListConfigs()) end })

	-- ออโต้โหลดตอนเปิด แล้วออโต้เซฟเมื่อค่าเปลี่ยน
	local autoName = tostring(L.Options.autoconfig or ""):gsub("[^%w_%- ]", "")
	if autoName ~= "" and canSave then
		local exists = isfile(PathOf(autoName))
		if exists and not ReadConfig(autoName) then
			Say("โหลด " .. autoName .. " ไม่ได้ จึงปิดออโต้เซฟเพื่อไม่ให้ทับไฟล์", "error")
		else
			local running = true
			local destroy = L.Window.Destroy
			function L.Window:Destroy(...)
				if running then
					running = false
					WriteConfig(autoName)
				end
				return destroy(self, ...)
			end

			task.spawn(function()
				local last = exists and Encode() or nil
				while running do
					local json = Encode()
					if json ~= last and WriteConfig(autoName, json) then
						last = json
						ConfigDrop:Refresh(ListConfigs())
					end
					task.wait(1)
				end
			end)
		end
	elseif autoName ~= "" then
		Say("ตัวรันนี้ไม่รองรับออโต้เซฟ", "error")
	end
end
