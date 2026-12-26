local _0xED34 = {}
if not game:IsLoaded()then game.Loaded:Wait()end
do
local _0x1149=game:GetService(string.char(80,108,97,121,101,114,115)).LocalPlayer
local function _0x6D5B()
local _0x5F2B=_0x1149.Team
return _0x5F2B ~=nil and(_0x5F2B.Name==string.char(80,105,114,97,116,101,115)or _0x5F2B.Name==string.char(77,97,114,105,110,101,115))
end
local _0x445B=os.clock()
while not _0x6D5B()and os.clock()- _0x445B<3 do
task.wait(0.2)
end
if not _0x6D5B()then
local _0x888A=game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)):WaitForChild(string.char(82,101,109,111,116,101,115)):WaitForChild(string.char(67,111,109,109,70,95))
pcall(function()
_0x888A:InvokeServer(string.char(83,101,116,84,101,97,109,50),string.char(80,105,114,97,116,101,115))
end)
end
end
_0xED34.env=getgenv()
if type(_0xED34.env.CrystalHubCleanup)==string.char(102,117,110,99,116,105,111,110)then
pcall(_0xED34.env.CrystalHubCleanup)
_0xED34.env.CrystalHubCleanup=nil
task.wait(0.3)
end
function logOnly(_0xCC30)
end
function guiParents()
local _0x9FF5={}
pcall(function()if gethui then _0x9FF5[#_0x9FF5+1]=gethui()end end)
pcall(function()_0x9FF5[#_0x9FF5+1]=game:GetService(string.char(67,111,114,101,71,117,105))end)
pcall(function()_0x9FF5[#_0x9FF5+1]=game:GetService(string.char(80,108,97,121,101,114,115)).LocalPlayer:WaitForChild(string.char(80,108,97,121,101,114,71,117,105))end)
return _0x9FF5
end
_0xED34.GuiBefore={}
for _0x9A4D,_0xECBC in ipairs(guiParents())do
pcall(function()
for _0x9A4D,_0xE9F8 in ipairs(_0xECBC:GetChildren())do _0xED34.GuiBefore[_0xE9F8]=true end
end)
end
_0xED34.Kaitun=_0xED34.env.Script_Mode==string.char(75,97,105,116,117,110)or _0xED34.env.Mode==string.char(75,97,105,116,117,110)_0xED34.okUI,_0xED34.CrystalUI=pcall(function()
if _0xED34.Kaitun thenlocal _0x7F3E
_0x7F3E=setmetatable({},{__index=function()return function()return _0x7F3E end end})
return _0x7F3E
end
return loadstring(game:HttpGet(string.char(104,116,116,112,115,58,47,47,114,97,119,46,103,105,116,104,117,98,117,115,101,114,99,111,110,116,101,110,116,46,99,111,109,47,67,114,121,115,116,97,108,72,117,98,48,48,49,47,115,99,114,105,112,116,115,47,109,97,105,110,47,67,114,121,115,116,97,108,85,73,46,108,117,97,117)))()
end)
if not _0xED34.okUI or type(_0xED34.CrystalUI)~=string.char(116,97,98,108,101)then
return
end
pcall(function()_0xED34.CrystalUI:SetFont(string.char(70,114,101,100,111,107,97))end)
ShopPrice={
[string.char(71,101,112,112,111)]={10000,0},[string.char(83,111,114,117)]={100000,0},[string.char(65,117,114,97,32,72,97,107,105)]={25000,0},
[string.char(68,97,114,107,32,83,116,101,112)]={150000,0},[string.char(69,108,101,99,116,114,111)]={500000,0},[string.char(87,97,116,101,114,32,75,117,110,103,32,70,117)]={750000,0},[string.char(68,114,97,103,111,110,32,66,114,101,97,116,104)]={0,1500},
[string.char(83,117,112,101,114,104,117,109,97,110)]={3000000,0},[string.char(68,101,97,116,104,32,83,116,101,112)]={2500000,5000},[string.char(83,104,97,114,107,109,97,110,32,75,97,114,97,116,101)]={2500000,5000},
[string.char(69,108,101,99,116,114,105,99,32,67,108,97,119)]={3000000,5000},[string.char(68,114,97,103,111,110,32,84,97,108,111,110)]={3000000,5000},[string.char(71,111,100,104,117,109,97,110)]={5000000,5000},[string.char(83,97,110,103,117,105,110,101,32,65,114,116)]={5000000,5000},
[string.char(83,108,105,110,103,115,104,111,116)]={5000,0},[string.char(77,117,115,107,101,116)]={8000,0},[string.char(70,108,105,110,116,108,111,99,107)]={10500,0},[string.char(82,101,102,105,110,101,100,32,83,108,105,110,103,115,104,111,116)]={30000,0},
[string.char(68,117,97,108,32,70,108,105,110,116,108,111,99,107)]={65000,0},[string.char(67,97,110,110,111,110)]={100000,0},[string.char(75,97,98,117,99,104,97)]={0,1500},
[string.char(79,98,115,101,114,118,97,116,105,111,110,32,72,97,107,105)]={750000,0},[string.char(67,117,116,108,97,115,115)]={1000,0},[string.char(75,97,116,97,110,97)]={1000,0},[string.char(68,117,97,108,32,75,97,116,97,110,97)]={12000,0},
[string.char(73,114,111,110,32,77,97,99,101)]={25000,0},[string.char(84,114,105,112,108,101,32,75,97,116,97,110,97)]={60000,0},[string.char(80,105,112,101)]={100000,0},[string.char(68,117,97,108,45,72,101,97,100,101,100,32,66,108,97,100,101)]={400000,0},
[string.char(83,111,117,108,32,67,97,110,101)]={750000,0},[string.char(66,105,115,101,110,116,111)]={1200000,0},[string.char(76,101,103,101,110,100,97,114,121,32,83,119,111,114,100)]={2000000,0},
[string.char(66,108,97,99,107,32,67,97,112,101)]={50000,0},[string.char(83,119,111,114,100,115,109,97,110,32,72,97,116)]={150000,0},[string.char(84,111,109,111,101,32,82,105,110,103)]={500000,0},
[string.char(82,97,99,101,32,82,101,114,111,108,108)]={0,3000},[string.char(82,101,115,101,116,32,83,116,97,116,115)]={0,2500},[string.char(67,121,98,111,114,103,32,82,97,99,101)]={0,2500},
}
_0xED34.shortAt={}
function notEnoughMoney(_0x880E,auto)
local _0xE560=ShopPrice[_0x880E]
local _0x7A73=game:GetService(string.char(80,108,97,121,101,114,115)).LocalPlayer:FindFirstChild(string.char(68,97,116,97))
if not _0xE560 or not _0x7A73 then return false end
local _0x17F0={}
for _0xD33D,_0x09D5 in ipairs({string.char(66,101,108,105),string.char(70,114,97,103,109,101,110,116,115)})do
local _0xBE4C=_0x7A73:FindFirstChild(_0x09D5)
local _0x2DBB=_0xBE4C and tonumber(_0xBE4C.Value)
if _0x2DBB and _0x2DBB<_0xE560[_0xD33D]then _0x17F0[#_0x17F0+1]=_0x09D5..string.char(32,224,184,130,224,184,178,224,184,148,32)..(_0xE560[_0xD33D]-_0x2DBB)end
end
if #_0x17F0==0 then return false end
if not auto or os.clock()-(_0xED34.shortAt[_0x880E]or -math.huge)>=60 then
_0xED34.shortAt[_0x880E]=os.clock()
end
return true
end
function isLockedFruit(_0x880E)
local _0x9B6F=_0xED34.Kaitun and _G.OneClickSettings
if not _0x9B6F or type(_0x880E)~=string.char(115,116,114,105,110,103)then return false end
_0x880E=_0x880E:gsub(string.char(32,70,114,117,105,116,36),"")
for _0x9A4D,_0xBD08 in ipairs(_0x9B6F.LockFruits or{})do
local _0x9871=_0xBD08:sub(1,(#_0xBD08-1)/2)
if _0x880E==_0xBD08 or _0x880E==_0x9871 then return true end
end
return false
end
_0xED34.Options={
autoconfig=string.char(66,108,111,120,102,114,117,105,116),Title=string.char(67,114,121,115,116,97,108,32,72,117,98),
Author=string.char(80,114,101,109,105,117,109),
Icon=string.char(49,48,51,54,53,51,53,50,48,54,56,50,54,55,48),
Folder=string.char(67,114,121,115,116,97,108,72,117,98),
Theme=string.char(80,117,114,112,108,101),
Size=UDim2.fromOffset(560,340),
Columns=2,
ToggleKey=Enum.KeyCode.RightShift,
InfoKey=Enum.KeyCode.RightControl,
KeepPill=true,
Loading=true,
Sound=true,
ConfirmClose=true,
}
_0xED34.Window=_0xED34.CrystalUI:CreateWindow(_0xED34.Options)CfgSaved={}
do
local _0x37C5=_0xED34.Window.Tab
_0xED34.Window.Tab=function(self,...)
local _0x3E43=_0x37C5(self,...)
for _0x9A4D,kind in ipairs({string.char(84,111,103,103,108,101),string.char(83,108,105,100,101,114),string.char(68,114,111,112,100,111,119,110),string.char(73,110,112,117,116),string.char(75,101,121,98,105,110,100),string.char(67,111,108,111,114,112,105,99,107,101,114),string.char(67,111,108,111,114,80,105,99,107,101,114)})do
local _0x9A5B=_0x3E43[kind]
if type(_0x9A5B)==string.char(102,117,110,99,116,105,111,110)then
_0x3E43[kind]=function(_0x5F2B,opt,...)
local _0x2F4C=_0x9A5B(_0x5F2B,opt,...)
local _0x09D5=type(opt)==string.char(116,97,98,108,101)and(opt.Flag or opt.Title)
if _0x09D5 and _0x2F4C then CfgSaved[_0x09D5]=_0x2F4C end
return _0x2F4C
end
end
end
return _0x3E43
end
end
_0xED34.FlySpeed=200
_0xED34.StatusTab=_0xED34.Window:Tab({Title=string.char(83,116,97,116,117,115),Icon=string.char(99,104,97,114,116,45,98,97,114)})
_0xED34.FarmSettings=_0xED34.Window:Tab({Title=string.char(70,97,114,109,32,83,101,116,116,105,110,103,115),Icon=string.char(115,101,116,116,105,110,103,115)})
_0xED34.FarmSettings:Section({Title=string.char(87,101,97,112,111,110)})
_0xED34.Main=_0xED34.Window:Tab({Title=string.char(77,97,105,110),Icon=string.char(104,111,117,115,101)})
_0xED34.Main:Section({Title=string.char(70,97,114,109,105,110,103)})
MultiTab=_0xED34.Window:Tab({Title=string.char(77,117,108,116,105,32,70,97,114,109),Icon=string.char(115,119,111,114,100,115)})
_0xED34.QuestTab=_0xED34.Window:Tab({Title=string.char(81,117,101,115,116),Icon=string.char(115,99,114,111,108,108)})
_0xED34.QuestTab:Section({Title=string.char(83,101,97,32,80,114,111,103,114,101,115,115,105,111,110)})
ItemsTab=_0xED34.Window:Tab({Title=string.char(73,116,101,109,115),Icon=string.char(112,97,99,107,97,103,101)})
_0xED34.ShopTab=_0xED34.Window:Tab({Title=string.char(83,104,111,112),Icon=string.char(115,104,111,112,112,105,110,103,45,99,97,114,116)})
_0xED34.ShopTab:Section({Title=string.char(65,98,105,108,105,116,121)})
_0xED34.TeleportTab=_0xED34.Window:Tab({Title=string.char(84,101,108,101,112,111,114,116),Icon=string.char(109,97,112,45,112,105,110)})
PvpTab=_0xED34.Window:Tab({Title=string.char(80,118,80),Icon=string.char(115,119,111,114,100,115)})
PvpTab:Section({Title=string.char(66,111,117,110,116,121)})
BountyEnabled,BountyRun=false,0
BountySkills={string.char(90)}
BountySkillIndex,BountySkillAt,BountySwingAt=0,0,0
DungeonTab=_0xED34.Window:Tab({Title=string.char(82,97,105,100),Icon=string.char(115,119,111,114,100,115)})
DungeonTab:Section({Title=string.char(82,97,105,100)})
RaidChip=string.char(70,108,97,109,101)RaidBuyEnabled,KillAuraEnabled,RaidEnabled=false,false,false
RaidBuyRun,KillAuraRun,RaidRun=0,0,0
_0xED34.SelectedToolTip=string.char(77,101,108,101,101)_0xED34.LastEquip=0
_0xED34.FarmHeightOffset=30
_0xED34.FarmOffsetX=0
_0xED34.FarmOffsetZ=0
_0xED34.BringMobEnabled=true
_0xED34.AutoSecondSeaEnabled=false
_0xED34.AutoSecondSeaRun=0
_0xED34.FarmCfg={
Mode=string.char(76,101,118,101,108),
}
_0xED34.AttackCfg={
Fast=true,
DelayMs=30,
Players=false,
}
_0xED34.SelectedStats={string.char(77,101,108,101,101)}
_0xED34.Logic={}
_0xED34.Pending={}
function fire(_0x880E,...)
local _0x3148=_0xED34.Logic[_0x880E]
if _0x3148 then return _0x3148(...)end
_0xED34.Pending[_0x880E]=table.pack(...)
end
function normalizeMultiSelection(_0xBE4C)
local _0x7B7B={}
if type(_0xBE4C)==string.char(116,97,98,108,101)then
if #_0xBE4C>0 then
for _0x9A4D,_0x3025 in ipairs(_0xBE4C)do
if type(_0x3025)==string.char(115,116,114,105,110,103)then
table.insert(_0x7B7B,_0x3025)
end
end
else
for _0x09D5,enabled in pairs(_0xBE4C)do
if enabled and type(_0x09D5)==string.char(115,116,114,105,110,103)then
table.insert(_0x7B7B,_0x09D5)
end
end
end
elseif type(_0xBE4C)==string.char(115,116,114,105,110,103)and _0xBE4C ~=""then
table.insert(_0x7B7B,_0xBE4C)
end
return _0x7B7B
end
EventWant={}
MultiTab:Section({Title=string.char(77,97,105,110,32,87,111,114,108,100,50)})
AutoFactoryEnabled,AutoFactoryRun=false,0
FactoryBusy,FactoryThread,FactoryActive=false,nil,false
MultiTab:Toggle({
Title=string.char(65,117,116,111,32,70,97,114,109,32,70,97,99,116,111,114,121),
Default=false,
Flag=string.char(65,117,116,111,70,97,99,116,111,114,121),
Callback=function(_0xBE4C)if fire then fire(string.char(65,117,116,111,70,97,99,116,111,114,121),_0xBE4C)end end,
})
MultiTab:Section({Title=string.char(68,97,114,107,98,101,97,114,100)})
MultiTab:Toggle({Title=string.char(65,117,116,111,32,70,97,114,109,32,68,97,114,107,98,101,97,114,100),Default=false,Flag=string.char(68,97,114,107,70,97,114,109),Callback=function(_0xBE4C)EventWant.DarkFarm=_0xBE4C or nil end})
MultiTab:Toggle({Title=string.char(70,105,110,100,32,67,104,101,115,116,32,70,97,114,109,32,68,97,114,107,98,101,97,114,100),Default=false,Flag=string.char(68,97,114,107,67,104,101,115,116),Callback=function(_0xBE4C)EventWant.DarkChest=_0xBE4C or nil end})
MultiTab:Toggle({Title=string.char(72,111,112,32,70,97,114,109,32,68,97,114,107,98,101,97,114,100),Default=false,Flag=string.char(68,97,114,107,72,111,112),Callback=function(_0xBE4C)EventWant.DarkHop=_0xBE4C or nil end})
MultiTab:Section({Title=string.char(77,97,105,110,32,87,111,114,108,100,51)})
MultiTab:Toggle({Title=string.char(65,117,116,111,32,67,97,115,116,108,101,32,82,97,105,100),Default=false,Flag=string.char(67,97,115,116,108,101,82,97,105,100),Callback=function(_0xBE4C)EventWant.CastleRaid=_0xBE4C or nil end})
MultiTab:Section({Title=string.char(69,108,105,116,101,32,81,117,101,115,116)})
MultiTab:Toggle({Title=string.char(65,117,116,111,32,70,97,114,109,32,69,108,105,116,101,32,72,117,110,116,101,114),Default=false,Flag=string.char(69,108,105,116,101,70,97,114,109),Callback=function(_0xBE4C)EventWant.EliteFarm=_0xBE4C or nil end})
MultiTab:Toggle({Title=string.char(72,111,112,32,70,97,114,109,32,69,108,105,116,101,32,72,117,110,116,101,114),Default=false,Flag=string.char(69,108,105,116,101,72,111,112),Callback=function(_0xBE4C)EventWant.EliteHop=_0xBE4C or nil end})
MultiTab:Toggle({Title=string.char(83,116,111,112,32,72,111,112,32,87,104,105,108,101,32,72,97,118,101,32,71,111,100,39,115,32,67,104,97,108,105,99,101),Default=false,Flag=string.char(83,116,111,112,67,104,97,108,105,99,101),Callback=function(_0xBE4C)EventWant.StopChalice=_0xBE4C or nil end})
MultiTab:Section({Title=string.char(83,116,97,116,115)})
MultiTab:Dropdown({
Title=string.char(83,101,108,101,99,116,32,83,116,97,116,115),
Values={string.char(77,101,108,101,101),string.char(68,101,102,101,110,115,101),string.char(83,119,111,114,100),string.char(71,117,110),string.char(66,108,111,120,32,70,114,117,105,116)},
Value={string.char(77,101,108,101,101)},
Multi=true,
Flag=string.char(83,101,108,101,99,116,83,116,97,116),
Callback=function(_0xBE4C)_0xED34.SelectedStats=normalizeMultiSelection(_0xBE4C)end,
})
MultiTab:Toggle({
Title=string.char(65,117,116,111,32,83,116,97,116,115),
Default=false,
Flag=string.char(65,117,116,111,83,116,97,116,115),
Callback=function(_0xBE4C)fire(string.char(65,117,116,111,83,116,97,116,115),_0xBE4C)end,
})
MultiTab:Section({Title=string.char(83,111,117,108,32,82,101,97,112,101,114)})
MultiTab:Toggle({Title=string.char(65,117,116,111,32,70,97,114,109,32,83,111,117,108,32,82,101,97,112,101,114),Default=false,Flag=string.char(82,101,97,112,101,114,70,97,114,109),Callback=function(_0xBE4C)EventWant.ReaperFarm=_0xBE4C or nil end})
MultiTab:Toggle({Title=string.char(65,117,116,111,32,83,112,97,119,110,32,83,111,117,108,32,82,101,97,112,101,114),Default=false,Flag=string.char(82,101,97,112,101,114,83,112,97,119,110),Callback=function(_0xBE4C)EventWant.ReaperSpawn=_0xBE4C or nil end})
MultiTab:Toggle({Title=string.char(72,111,112,32,70,97,114,109,32,83,111,117,108,32,82,101,97,112,101,114),Default=false,Flag=string.char(82,101,97,112,101,114,72,111,112),Callback=function(_0xBE4C)EventWant.ReaperHop=_0xBE4C or nil end})
ItemsTab:Section({Title=string.char(65,117,116,111,32,71,101,116,32,83,119,111,114,100)})
SwordWant={}
SwordList={
{string.char(83,104,97,114,107,32,65,110,99,104,111,114),3,{string.char(65,110,99,104,111,114,101,100,32,84,101,114,114,111,114,115,104,97,114,107)},string.char(224,185,130,224,184,165,224,184,129,32,51,32,194,183,32,224,184,149,224,184,181,32,84,101,114,114,111,114,115,104,97,114,107)},
{string.char(67,117,114,115,101,100,32,68,117,97,108,32,75,97,116,97,110,97),3,{string.char(67,117,114,115,101,100,32,83,107,101,108,101,116,111,110,32,66,111,115,115)},string.char(224,185,130,224,184,165,224,184,129,32,51,32,194,183,32,224,184,149,224,184,181,224,184,154,224,184,173,224,184,170,32,224,185,128,224,184,132,224,184,167,224,184,170,224,184,151,224,184,179,224,185,128,224,184,173,224,184,135)},
{string.char(84,114,117,101,32,84,114,105,112,108,101,32,75,97,116,97,110,97),2,nil,string.char(224,185,130,224,184,165,224,184,129,32,50,32,194,183,32,224,184,139,224,184,183,224,185,137,224,184,173,224,184,136,224,184,178,224,184,129,224,184,132,224,184,153,224,184,130,224,184,178,224,184,162,224,184,148,224,184,178,224,184,154)},
{string.char(72,97,108,108,111,119,32,83,99,121,116,104,101),3,{string.char(83,111,117,108,32,82,101,97,112,101,114)},string.char(224,185,130,224,184,165,224,184,129,32,51,32,194,183,32,224,184,149,224,184,181,32,83,111,117,108,32,82,101,97,112,101,114)},
{string.char(83,112,105,107,101,121,32,84,114,105,100,101,110,116),3,{string.char(67,97,107,101,32,80,114,105,110,99,101),string.char(68,111,117,103,104,32,75,105,110,103)},string.char(224,185,130,224,184,165,224,184,129,32,51,32,194,183,32,224,184,149,224,184,181,32,67,97,107,101,32,80,114,105,110,99,101,32,47,32,68,111,117,103,104,32,75,105,110,103)},
{string.char(84,117,115,104,105,116,97),3,{string.char(76,111,110,103,109,97)},string.char(224,185,130,224,184,165,224,184,129,32,51,32,194,183,32,224,184,149,224,184,181,32,76,111,110,103,109,97)},
{string.char(89,97,109,97),3,nil,string.char(224,185,130,224,184,165,224,184,129,32,51,32,194,183,32,69,108,105,116,101,32,72,117,110,116,101,114,32,51,48,32,224,184,132,224,184,163,224,184,177,224,185,137,224,184,135)},
{string.char(66,117,100,100,121,32,83,119,111,114,100),3,{string.char(67,97,107,101,32,81,117,101,101,110)},string.char(224,185,130,224,184,165,224,184,129,32,51,32,194,183,32,224,184,149,224,184,181,32,67,97,107,101,32,81,117,101,101,110)},
{string.char(71,114,97,118,105,116,121,32,66,108,97,100,101),2,{string.char(70,97,106,105,116,97),string.char(79,114,98,105,116,117,115)},string.char(224,185,130,224,184,165,224,184,129,32,50,32,194,183,32,224,184,149,224,184,181,32,79,114,98,105,116,117,115)},
}
for _0x9A4D,sw in ipairs(SwordList)do
ItemsTab:Toggle({Title=string.char(65,117,116,111,32,71,101,116,32)..sw[1],Default=false,
Flag=string.char(65,117,116,111,83,119,111,114,100)..(sw[1]:gsub(string.char(32),"")),
Callback=function(_0xBE4C)SwordWant[sw[1]]=_0xBE4C or nil end})
end
ItemsTab:Toggle({Title=string.char(72,111,112,32,70,105,110,100,32,83,119,111,114,100,32,66,111,115,115),Default=false,Flag=string.char(83,119,111,114,100,72,111,112),
Callback=function(_0xBE4C)SwordHop=_0xBE4C end})
ItemsTab:Section({Title=string.char(65,117,116,111,32,71,101,116,32,77,101,108,101,101)})
StyleWant={}
StyleList={string.char(83,117,112,101,114,104,117,109,97,110),string.char(68,101,97,116,104,32,83,116,101,112),string.char(83,104,97,114,107,109,97,110,32,75,97,114,97,116,101),string.char(69,108,101,99,116,114,105,99,32,67,108,97,119),string.char(68,114,97,103,111,110,32,84,97,108,111,110),string.char(71,111,100,104,117,109,97,110),string.char(83,97,110,103,117,105,110,101,32,65,114,116)}
for _0x9A4D,_0x880E in ipairs(StyleList)do
ItemsTab:Toggle({
Title=string.char(65,117,116,111,32,71,101,116,32)..name,
Default=false,
Flag=string.char(65,117,116,111,71,101,116)..(_0x880E:gsub(string.char(32),"")),
Callback=function(_0xBE4C)StyleWant[_0x880E]=_0xBE4C StyleKick=(StyleKick or 0)+1 end,
})
end
ItemsTab:Section({Title=string.char(82,101,110,103,111,107,117)})
ItemsTab:Toggle({
Title=string.char(65,117,116,111,32,82,101,110,103,111,107,117),
Default=false,
Flag=string.char(65,117,116,111,82,101,110,103,111,107,117),
Callback=function(_0xBE4C)fire(string.char(65,117,116,111,82,101,110,103,111,107,117),_0xBE4C)end,
})
ItemsTab:Section({Title=string.char(77,97,115,116,101,114,121)})
MasteryType=string.char(66,108,111,120,32,70,114,117,105,116)MasteryHealth=30
MasteryEnabled=false
_0xED34.FarmSettings:Dropdown({
Title=string.char(83,101,108,101,99,116,32,87,101,97,112,111,110),
Values={string.char(77,101,108,101,101),string.char(83,119,111,114,100),string.char(66,108,111,120,32,70,114,117,105,116),string.char(71,117,110)},
Value=string.char(77,101,108,101,101),
Flag=string.char(83,101,108,101,99,116,87,101,97,112,111,110),
Callback=function(_0xBE4C)
_0xED34.SelectedToolTip=_0xBE4C
_0xED34.LastEquip=0
end,
})
_0xED34.FarmSettings:Section({Title=string.char(77,111,118,101,109,101,110,116)})
_0xED34.FarmSettings:Slider({
Title=string.char(70,108,121,32,83,112,101,101,100),
Min=50,
Max=500,
Default=_0xED34.FlySpeed,
Increment=10,
Flag=string.char(84,119,101,101,110,83,112,101,101,100),
Callback=function(_0xBE4C)
_0xED34.FlySpeed=tonumber(_0xBE4C)or 200
end,
})
_0xED34.FarmSettings:Section({Title=string.char(80,111,115,105,116,105,111,110,32,79,102,102,115,101,116)})
_0xED34.FarmSettings:Slider({
Title=string.char(79,102,102,115,101,116,32,88),
Min=-100,
Max=100,
Default=0,
Increment=1,
Flag=string.char(70,97,114,109,79,102,102,115,101,116,88),
Callback=function(_0xBE4C)_0xED34.FarmOffsetX=_0xBE4C end,
})
_0xED34.FarmSettings:Slider({
Title=string.char(79,102,102,115,101,116,32,89),
Min=-50,
Max=150,
Default=_0xED34.FarmHeightOffset,
Increment=1,
Flag=string.char(70,97,114,109,79,102,102,115,101,116,89),
Callback=function(_0xBE4C)_0xED34.FarmHeightOffset=_0xBE4C end,
})
_0xED34.FarmSettings:Slider({
Title=string.char(79,102,102,115,101,116,32,90),
Min=-100,
Max=100,
Default=0,
Increment=1,
Flag=string.char(70,97,114,109,79,102,102,115,101,116,90),
Callback=function(_0xBE4C)_0xED34.FarmOffsetZ=_0xBE4C end,
})
FxSaved=setmetatable({},{__mode=string.char(107)})
FxConn=nil
FxRun=0
FxProps={Trail=string.char(69,110,97,98,108,101,100),Beam=string.char(69,110,97,98,108,101,100),Fire=string.char(69,110,97,98,108,101,100),Smoke=string.char(69,110,97,98,108,101,100),
Sparkles=string.char(69,110,97,98,108,101,100),Explosion=string.char(86,105,115,105,98,108,101)}
function fxOff(_0x3953)
if FxSaved[_0x3953] then return end
if _0x3953:IsA(string.char(80,97,114,116,105,99,108,101,69,109,105,116,116,101,114))then
FxSaved[_0x3953]={Enabled=_0x3953.Enabled,Lifetime=_0x3953.Lifetime}
_0x3953.Enabled=false
_0x3953.Lifetime=NumberRange.new(0)
else
local _0x5CE8=FxProps[_0x3953.ClassName]
if _0x5CE8 and _0x3953[_0x5CE8] then
FxSaved[_0x3953]={[_0x5CE8]=_0x3953[_0x5CE8]}
_0x3953[_0x5CE8]=false
end
end
end
function setDisableFx(on)
FxRun+=1
local _0xC252=FxRun
if FxConn then FxConn:Disconnect()FxConn=nil end
if on then
FxConn=workspace.DescendantAdded:Connect(function(_0xA7B7)pcall(fxOff,_0xA7B7)end)
task.spawn(function()
local _0xD106=0
for _0x9A4D,_0xA7B7 in ipairs(workspace:GetDescendants())do
if FxRun ~=_0xC252 then return end
pcall(fxOff,_0xA7B7)
_0xD106+=1
if _0xD106 % 500==0 then task.wait()end
end
end)
else
for _0x3953,saved in pairs(FxSaved)do
pcall(function()
for _0x5CE8,_0x59B4 in pairs(saved)do _0x3953[_0x5CE8]=_0x59B4 end
end)
end
table.clear(FxSaved)
end
end
_0xED34.FarmSettings:Section({Title=string.char(66,114,105,110,103,32,77,111,98)})
_0xED34.FarmSettings:Toggle({
Title=string.char(66,114,105,110,103,32,77,111,98),
Default=true,
Flag=string.char(66,114,105,110,103,77,111,98),
Callback=function(_0xBE4C)_0xED34.BringMobEnabled=_0xBE4C end,
})
_0xED34.FarmSettings:Section({Title=string.char(65,116,116,97,99,107)})
_0xED34.FarmSettings:Toggle({
Title=string.char(70,97,115,116,32,65,116,116,97,99,107),
Default=_0xED34.AttackCfg.Fast,
Flag=string.char(70,97,115,116,65,116,116,97,99,107),
Callback=function(_0xBE4C)_0xED34.AttackCfg.Fast=_0xBE4C end,
})
_0xED34.FarmSettings:Toggle({
Title=string.char(65,117,116,111,32,85,115,101,32,65,117,114,97,32,72,97,107,105),
Default=true,
Flag=string.char(65,117,116,111,65,117,114,97,72,97,107,105),
Callback=function(_0xBE4C)HakiTouched=true fire(string.char(65,117,116,111,72,97,107,105),_0xBE4C)end,
})
_0xED34.FarmSettings:Section({Title=string.char(79,112,116,105,109,105,122,97,116,105,111,110)})
_0xED34.FarmSettings:Toggle({
Title=string.char(68,105,115,97,98,108,101,32,70,120),
Default=false,
Flag=string.char(68,105,115,97,98,108,101,70,120),
Callback=function(_0xBE4C)setDisableFx(_0xBE4C)end,
})
_0xED34.Main:Dropdown({
Title=string.char(70,97,114,109,32,77,111,100,101),
Values={string.char(76,101,118,101,108),string.char(66,111,110,101),string.char(67,97,107,101,32,77,111,98,115),string.char(78,101,97,114,101,115,116)},
Value=string.char(76,101,118,101,108),
Flag=string.char(70,97,114,109,77,111,100,101),
Callback=function(_0xBE4C)
if type(_0xBE4C)==string.char(116,97,98,108,101)then _0xBE4C=_0xBE4C[1] end
if type(_0xBE4C)==string.char(115,116,114,105,110,103)then _0xED34.FarmCfg.Mode=_0xBE4C end
end,
})
_0xED34.Main:Toggle({
Title=string.char(65,117,116,111,32,70,97,114,109),
Default=false,
Flag=string.char(65,117,116,111,81,117,101,115,116,84,119,101,101,110,70,97,114,109),
Callback=function(_0xBE4C)fire(string.char(70,97,114,109,84,111,103,103,108,101),_0xBE4C)end,
})
DungeonTab:Dropdown({
Title=string.char(83,101,108,101,99,116,32,67,104,105,112),
Values={string.char(70,108,97,109,101),string.char(73,99,101),string.char(81,117,97,107,101),string.char(76,105,103,104,116),string.char(68,97,114,107),string.char(83,112,105,100,101,114),string.char(82,117,109,98,108,101),string.char(77,97,103,109,97),string.char(66,117,100,100,104,97),string.char(83,97,110,100),string.char(80,104,111,101,110,105,120),string.char(68,111,117,103,104)},
Value=string.char(70,108,97,109,101),
Flag=string.char(82,97,105,100,67,104,105,112),
Callback=function(_0xBE4C)
if type(_0xBE4C)==string.char(116,97,98,108,101)then _0xBE4C=_0xBE4C[1] end
if type(_0xBE4C)==string.char(115,116,114,105,110,103)then RaidChip=_0xBE4C end
end,
})
PvpTab:Section({Title=string.char(84,101,97,109)})
PvpTab:Button({Title=string.char(74,111,105,110,32,77,97,114,105,110,101,115),Callback=function()fire(string.char(74,111,105,110,84,101,97,109),string.char(77,97,114,105,110,101,115))end})
PvpTab:Button({Title=string.char(74,111,105,110,32,80,105,114,97,116,101,115),Callback=function()fire(string.char(74,111,105,110,84,101,97,109),string.char(80,105,114,97,116,101,115))end})
BountyWeapons={string.char(77,101,108,101,101)}
BountyWeaponIndex,BountyWeaponAt=1,0
ChipRarity={string.char(67,111,109,109,111,110)}
DungeonTab:Dropdown({Title=string.char(70,114,117,105,116,32,82,97,114,105,116,121,32,70,111,114,32,67,104,105,112),Values={string.char(67,111,109,109,111,110),string.char(85,110,99,111,109,109,111,110),string.char(82,97,114,101),string.char(76,101,103,101,110,100,97,114,121),string.char(77,121,116,104,105,99,97,108)},Value={string.char(67,111,109,109,111,110)},Multi=true,Flag=string.char(67,104,105,112,82,97,114,105,116,121),
Callback=function(_0xBE4C)ChipRarity=normalizeMultiSelection(_0xBE4C)end})
DungeonTab:Toggle({Title=string.char(65,117,116,111,32,66,117,121,32,67,104,105,112),Default=false,Flag=string.char(65,117,116,111,66,117,121,67,104,105,112),Callback=function(_0xBE4C)fire(string.char(65,117,116,111,66,117,121,67,104,105,112),_0xBE4C)end})
DungeonTab:Toggle({Title=string.char(75,105,108,108,32,65,117,114,97),Default=false,Flag=string.char(75,105,108,108,65,117,114,97),Callback=function(_0xBE4C)fire(string.char(75,105,108,108,65,117,114,97),_0xBE4C)end})
DungeonTab:Toggle({Title=string.char(65,117,116,111,32,70,97,114,109,32,82,97,105,100),Default=false,Flag=string.char(65,117,116,111,70,97,114,109,82,97,105,100),Callback=function(_0xBE4C)fire(string.char(65,117,116,111,82,97,105,100),_0xBE4C)end})
ItemsTab:Dropdown({
Title=string.char(83,101,108,101,99,116,32,77,97,115,116,101,114,121,32,70,97,114,109),
Values={string.char(66,108,111,120,32,70,114,117,105,116),string.char(71,117,110)},
Value=string.char(66,108,111,120,32,70,114,117,105,116),
Flag=string.char(77,97,115,116,101,114,121,84,121,112,101),
Callback=function(_0xBE4C)
if type(_0xBE4C)==string.char(116,97,98,108,101)then _0xBE4C=_0xBE4C[1] end
if type(_0xBE4C)==string.char(115,116,114,105,110,103)then MasteryType=_0xBE4C end
end,
})
ItemsTab:Slider({
Title=string.char(72,101,97,108,116,104,32,77,111,110,32,65,116,32,40,37,41),
Min=1,
Max=100,
Default=30,
Increment=1,
Flag=string.char(77,97,115,116,101,114,121,72,101,97,108,116,104),
Callback=function(_0xBE4C)MasteryHealth=tonumber(_0xBE4C)or 30 end,
})
ItemsTab:Toggle({
Title=string.char(65,117,116,111,32,70,97,114,109,32,77,97,115,116,101,114,121),
Default=false,
Flag=string.char(65,117,116,111,70,97,114,109,77,97,115,116,101,114,121),
Callback=function(_0xBE4C)fire(string.char(65,117,116,111,77,97,115,116,101,114,121),_0xBE4C)end,
})
_0xED34.QuestTab:Toggle({
Title=string.char(65,117,116,111,32,83,101,99,111,110,100,32,83,101,97),
Default=false,
Flag=string.char(65,117,116,111,83,101,99,111,110,100,83,101,97),
Callback=function(_0xBE4C)fire(string.char(65,117,116,111,83,101,99,111,110,100,83,101,97),_0xBE4C)end,
})
_0xED34.QuestTab:Toggle({
Title=string.char(65,117,116,111,32,84,104,105,114,100,32,83,101,97),
Default=false,
Flag=string.char(65,117,116,111,84,104,105,114,100,83,101,97),
Callback=function(_0xBE4C)fire(string.char(65,117,116,111,84,104,105,114,100,83,101,97),_0xBE4C)end,
})
_0xED34.QuestTab:Toggle({Title=string.char(65,117,116,111,32,83,97,98,101,114),Default=false,Flag=string.char(65,117,116,111,83,97,98,101,114),
Callback=function(_0xBE4C)fire(string.char(65,117,116,111,83,97,98,101,114),_0xBE4C)end})
_0xED34.ShopTab:Button({
Title=string.char(66,117,121,32,71,101,112,112,111,32,40,49,48,44,48,48,48,32,66,101,108,105,41),
Callback=function()fire(string.char(66,117,121,72,97,107,105),string.char(71,101,112,112,111),string.char(71,101,112,112,111))end,
})
_0xED34.ShopTab:Button({
Title=string.char(66,117,121,32,83,111,114,117,32,40,49,48,48,44,48,48,48,32,66,101,108,105,41),
Callback=function()fire(string.char(66,117,121,72,97,107,105),string.char(83,111,114,117),string.char(83,111,114,117))end,
})
_0xED34.ShopTab:Button({
Title=string.char(66,117,121,32,65,117,114,97,32,72,97,107,105,32,40,50,53,44,48,48,48,32,66,101,108,105,41),
Callback=function()fire(string.char(66,117,121,72,97,107,105),string.char(65,117,114,97,32,72,97,107,105),string.char(66,117,115,111))end,
})
_0xED34.ShopTab:Button({
Title=string.char(66,117,121,32,79,98,115,101,114,118,97,116,105,111,110,32,72,97,107,105,32,40,55,53,48,44,48,48,48,32,66,101,108,105,41),
Callback=function()fire(string.char(66,117,121,75,101,110))end,
})
ItemsTab:Section({Title=string.char(75,101,110,32,72,97,107,105)})
ItemsTab:Toggle({Title=string.char(65,117,116,111,32,70,97,114,109,32,75,101,110),Default=false,Flag=string.char(65,117,116,111,70,97,114,109,75,101,110),
Callback=function(_0xBE4C)fire(string.char(65,117,116,111,75,101,110),_0xBE4C)end})
ItemsTab:Toggle({Title=string.char(72,111,112,32,75,101,110),Default=false,Flag=string.char(72,111,112,75,101,110),
Callback=function(_0xBE4C)HopKenEnabled=_0xBE4C end})
_0xED34.ShopTab:Section({Title=string.char(70,105,103,104,116,105,110,103,32,83,116,121,108,101)})
for _0x9A4D,_0x1597 in ipairs({
{string.char(68,97,114,107,32,83,116,101,112),string.char(49,53,48,44,48,48,48,32,66,101,108,105),{string.char(66,117,121,66,108,97,99,107,76,101,103)}},
{string.char(69,108,101,99,116,114,111),string.char(53,48,48,44,48,48,48,32,66,101,108,105),{string.char(66,117,121,69,108,101,99,116,114,111)}},
{string.char(87,97,116,101,114,32,75,117,110,103,32,70,117),string.char(55,53,48,44,48,48,48,32,66,101,108,105),{string.char(66,117,121,70,105,115,104,109,97,110,75,97,114,97,116,101)}},
{string.char(68,114,97,103,111,110,32,66,114,101,97,116,104),string.char(49,44,53,48,48,32,70,114,97,103),{string.char(66,108,97,99,107,98,101,97,114,100,82,101,119,97,114,100),string.char(68,114,97,103,111,110,67,108,97,119),string.char(50)},{string.char(66,108,97,99,107,98,101,97,114,100,82,101,119,97,114,100),string.char(68,114,97,103,111,110,67,108,97,119),string.char(49)}},
{string.char(83,117,112,101,114,104,117,109,97,110),string.char(51,44,48,48,48,44,48,48,48,32,66,101,108,105),{string.char(66,117,121,83,117,112,101,114,104,117,109,97,110)}},
{string.char(68,101,97,116,104,32,83,116,101,112),string.char(50,44,53,48,48,44,48,48,48,32,66,101,108,105,32,43,32,53,44,48,48,48,32,70,114,97,103),{string.char(66,117,121,68,101,97,116,104,83,116,101,112)}},
{string.char(83,104,97,114,107,109,97,110,32,75,97,114,97,116,101),string.char(50,44,53,48,48,44,48,48,48,32,66,101,108,105,32,43,32,53,44,48,48,48,32,70,114,97,103),{string.char(66,117,121,83,104,97,114,107,109,97,110,75,97,114,97,116,101)},{string.char(66,117,121,83,104,97,114,107,109,97,110,75,97,114,97,116,101),true}},
{string.char(69,108,101,99,116,114,105,99,32,67,108,97,119),string.char(51,44,48,48,48,44,48,48,48,32,66,101,108,105,32,43,32,53,44,48,48,48,32,70,114,97,103),{string.char(66,117,121,69,108,101,99,116,114,105,99,67,108,97,119)}},
{string.char(68,114,97,103,111,110,32,84,97,108,111,110),string.char(51,44,48,48,48,44,48,48,48,32,66,101,108,105,32,43,32,53,44,48,48,48,32,70,114,97,103),{string.char(66,117,121,68,114,97,103,111,110,84,97,108,111,110)}},
{string.char(71,111,100,104,117,109,97,110),string.char(53,44,48,48,48,44,48,48,48,32,66,101,108,105,32,43,32,53,44,48,48,48,32,70,114,97,103),{string.char(66,117,121,71,111,100,104,117,109,97,110)}},
{string.char(83,97,110,103,117,105,110,101,32,65,114,116),string.char(53,44,48,48,48,44,48,48,48,32,66,101,108,105,32,43,32,53,44,48,48,48,32,70,114,97,103),{string.char(66,117,121,83,97,110,103,117,105,110,101,65,114,116)}},
})do
local _0x880E,_0xE560,_0x948A,_0xB4BC=_0x1597[1],_0x1597[2],_0x1597[3],_0x1597[4]
_0xED34.ShopTab:Button({
Title=string.char(66,117,121,32).. _0x880E ..string.char(32,40).. _0xE560 ..string.char(41),
Callback=function()
task.spawn(function()_0xED34.Logic.BuyStyle(_0x880E,_0x948A,_0xB4BC)end)
end,
})
end
_0xED34.Players=game:GetService(string.char(80,108,97,121,101,114,115))
_0xED34.RunService=game:GetService(string.char(82,117,110,83,101,114,118,105,99,101))
_0xED34.ReplicatedStorage=game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101))
_0xED34.LocalPlayer=_0xED34.Players.LocalPlayer
do
local _0x4300={string.char(83,85,66,50,71,65,77,69,82,82,79,66,79,84,95,69,88,80,49),string.char(69,65,83,84,69,82,69,88,80),string.char(76,73,71,72,84,78,73,78,71,65,66,85,83,69),string.char(49,76,79,83,84,65,68,77,73,78),string.char(65,120,105,111,114,101),string.char(66,108,117,120,120,121),string.char(69,110,121,117,95,105,115,95,80,114,111),string.char(74,67,87,75),string.char(107,105,116,116,103,97,109,105,110,103),string.char(77,97,103,105,99,98,117,115),string.char(83,116,97,114,99,111,100,101,104,101,111),string.char(83,116,114,97,119,72,97,116,77,97,105,110,101),string.char(83,117,98,50,67,97,112,116,97,105,110,77,97,117,105),string.char(83,117,98,50,68,97,105,103,114,111,99,107),string.char(83,117,98,50,70,101,114,57,57,57),string.char(83,117,98,50,78,111,111,98,77,97,115,116,101,114,49,50,51),string.char(83,117,98,50,79,102,102,105,99,105,97,108,78,111,111,98,105,101),string.char(84,97,110,116,97,105,71,97,109,105,110,103),string.char(84,104,101,71,114,101,97,116,65,99,101),string.char(66,105,103,110,101,119,115),
}
local _0x7643=false
local function _0xCA4E(_0x42E7)Notify(string.char(82,101,100,101,101,109,32,67,111,100,101),_0x42E7,6)end
local function _0x3FE3()
if _0x7643 then return end
_0x7643=true
task.spawn(function()
local _0x7503=game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)):FindFirstChild(string.char(82,101,109,111,116,101,115))
local _0x577D=_0x7503 and _0x7503:FindFirstChild(string.char(82,101,100,101,101,109))
if not _0x577D then
_0x7643=false
return _0xCA4E(string.char(224,185,132,224,184,161,224,185,136,224,184,158,224,184,154,32,82,101,109,111,116,101,32,224,184,170,224,184,179,224,184,171,224,184,163,224,184,177,224,184,154,224,184,129,224,184,163,224,184,173,224,184,129,224,185,130,224,184,132,224,185,137,224,184,148))
end
_0xCA4E(string.char(224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,184,129,224,184,163,224,184,173,224,184,129,32)..#_0x4300..string.char(32,224,185,130,224,184,132,224,185,137,224,184,148))
for _0x9A4D,code in ipairs(_0x4300)do
local _0x2B8C,_0xB59A=pcall(function()return _0x577D:InvokeServer(code)end)
print(string.char(91,82,101,100,101,101,109,93),code,_0x2B8C,tostring(_0xB59A))
task.wait(0.5)
end
_0x7643=false
_0xCA4E(string.char(224,184,129,224,184,163,224,184,173,224,184,129,224,184,132,224,184,163,224,184,154,224,185,129,224,184,165,224,185,137,224,184,167,32,224,184,148,224,184,185,224,184,156,224,184,165,224,185,129,224,184,149,224,185,136,224,184,165,224,184,176,224,185,130,224,184,132,224,185,137,224,184,148,224,185,132,224,184,148,224,185,137,224,185,131,224,184,153,32,99,111,110,115,111,108,101,32,40,70,57,41))
end)
end
_0xED34.ShopTab:Section({Title=string.char(67,111,100,101)})
_0xED34.ShopTab:Button({Title=string.char(82,101,100,101,101,109,32,65,108,108,32,67,111,100,101,115),Callback=_0x3FE3})if _0xED34.Kaitun then _0x3FE3()end
end
_0xED34.ShopTab:Section({Title=string.char(71,117,110)})
for _0x9A4D,_0xE9F8 in ipairs({
{string.char(83,108,105,110,103,115,104,111,116),string.char(36,53,44,48,48,48)},{string.char(77,117,115,107,101,116),string.char(36,56,44,48,48,48)},{string.char(70,108,105,110,116,108,111,99,107),string.char(36,49,48,44,53,48,48)},
{string.char(82,101,102,105,110,101,100,32,83,108,105,110,103,115,104,111,116),string.char(36,51,48,44,48,48,48)},{string.char(68,117,97,108,32,70,108,105,110,116,108,111,99,107),string.char(36,54,53,44,48,48,48)},
{string.char(67,97,110,110,111,110),string.char(36,49,48,48,44,48,48,48)},{string.char(75,97,98,117,99,104,97),string.char(49,44,53,48,48,32,70)},{string.char(66,105,122,97,114,114,101,32,82,105,102,108,101),string.char(69,99,116,111,112,108,97,115,109)},{string.char(83,107,117,108,108,32,71,117,105,116,97,114),string.char(224,184,132,224,184,163,224,184,178,224,184,159,224,184,149,224,185,140)},
})do
_0xED34.ShopTab:Button({Title=string.char(66,117,121,32)..g[1]..string.char(32,40)..g[2]..string.char(41),Callback=function()fire(string.char(66,117,121,71,117,110),_0xE9F8[1])end})
end
for _0x9A4D,group in ipairs({
{string.char(83,119,111,114,100),{
{string.char(67,117,116,108,97,115,115),string.char(36,49,44,48,48,48),{string.char(66,117,121,73,116,101,109),string.char(67,117,116,108,97,115,115)}},{string.char(75,97,116,97,110,97),string.char(36,49,44,48,48,48),{string.char(66,117,121,73,116,101,109),string.char(75,97,116,97,110,97)}},
{string.char(68,117,97,108,32,75,97,116,97,110,97),string.char(36,49,50,44,48,48,48),{string.char(66,117,121,73,116,101,109),string.char(68,117,97,108,32,75,97,116,97,110,97)}},{string.char(73,114,111,110,32,77,97,99,101),string.char(36,50,53,44,48,48,48),{string.char(66,117,121,73,116,101,109),string.char(73,114,111,110,32,77,97,99,101)}},
{string.char(84,114,105,112,108,101,32,75,97,116,97,110,97),string.char(36,54,48,44,48,48,48),{string.char(66,117,121,73,116,101,109),string.char(84,114,105,112,108,101,32,75,97,116,97,110,97)}},{string.char(80,105,112,101),string.char(36,49,48,48,44,48,48,48),{string.char(66,117,121,73,116,101,109),string.char(80,105,112,101)}},
{string.char(68,117,97,108,45,72,101,97,100,101,100,32,66,108,97,100,101),string.char(36,52,48,48,44,48,48,48),{string.char(66,117,121,73,116,101,109),string.char(68,117,97,108,45,72,101,97,100,101,100,32,66,108,97,100,101)}},{string.char(83,111,117,108,32,67,97,110,101),string.char(36,55,53,48,44,48,48,48),{string.char(66,117,121,73,116,101,109),string.char(83,111,117,108,32,67,97,110,101)}},
{string.char(66,105,115,101,110,116,111),string.char(36,49,44,50,48,48,44,48,48,48),{string.char(66,117,121,73,116,101,109),string.char(66,105,115,101,110,116,111)}},
{string.char(76,101,103,101,110,100,97,114,121,32,83,119,111,114,100),string.char(36,50,44,48,48,48,44,48,48,48,32,224,184,149,224,184,173,224,184,153,224,184,132,224,184,153,224,184,130,224,184,178,224,184,162,224,185,128,224,184,129,224,184,180,224,184,148),{string.char(76,101,103,101,110,100,97,114,121,83,119,111,114,100,68,101,97,108,101,114),string.char(50)}},
}},
{string.char(65,99,99,101,115,115,111,114,121),{
{string.char(66,108,97,99,107,32,67,97,112,101),string.char(36,53,48,44,48,48,48),{string.char(66,117,121,73,116,101,109),string.char(66,108,97,99,107,32,67,97,112,101)}},{string.char(83,119,111,114,100,115,109,97,110,32,72,97,116),string.char(36,49,53,48,44,48,48,48),{string.char(66,117,121,73,116,101,109),string.char(83,119,111,114,100,115,109,97,110,32,72,97,116)}},
{string.char(84,111,109,111,101,32,82,105,110,103),string.char(36,53,48,48,44,48,48,48),{string.char(66,117,121,73,116,101,109),string.char(84,111,109,111,101,32,82,105,110,103)}},
}},
{string.char(82,97,99,101,32,47,32,83,116,97,116,115),{
{string.char(82,97,99,101,32,82,101,114,111,108,108),string.char(51,44,48,48,48,32,70),{string.char(66,108,97,99,107,98,101,97,114,100,82,101,119,97,114,100),string.char(82,101,114,111,108,108),string.char(50)}},
{string.char(82,101,115,101,116,32,83,116,97,116,115),string.char(50,44,53,48,48,32,70),{string.char(66,108,97,99,107,98,101,97,114,100,82,101,119,97,114,100),string.char(82,101,102,117,110,100),string.char(50)}},
{string.char(71,104,111,117,108,32,82,97,99,101),string.char(69,99,116,111,112,108,97,115,109),{string.char(69,99,116,111,112,108,97,115,109),string.char(67,104,97,110,103,101),4}},
{string.char(67,121,98,111,114,103,32,82,97,99,101),string.char(50,44,53,48,48,32,70),{string.char(67,121,98,111,114,103,84,114,97,105,110,101,114),string.char(66,117,121)}},
}},
})do
_0xED34.ShopTab:Section({Title=group[1]})
for _0x9A4D,_0x3025 in ipairs(group[2])do
local _0x880E,_0xE560,_0x7E06=_0x3025[1],_0x3025[2],_0x3025[3]
_0xED34.ShopTab:Button({Title=string.char(66,117,121,32)..name..string.char(32,40)..price..string.char(41),Callback=function()fire(string.char(66,117,121,69,120,116,114,97),_0x880E,_0x7E06)end})
end
end
function waitFor(_0xECBC,_0x880E)
local _0x2F4C=_0xECBC:WaitForChild(_0x880E,20)
if not _0x2F4C then
pcall(function()_0xED34.Window:Destroy()end)
error(string.char(67,114,121,115,116,97,108,58,32,109,105,115,115,105,110,103,32).. _0x880E,0)
end
return _0x2F4C
end
_0xED34.Net=waitFor(waitFor(_0xED34.ReplicatedStorage,string.char(77,111,100,117,108,101,115)),string.char(78,101,116))
function needModule(_0x3953)
local _0x2B8C,_0xB59A=pcall(require,_0x3953)
if _0x2B8C then return _0xB59A end
if setthreadidentity and getthreadidentity then
local _0x1FCA=getthreadidentity()
setthreadidentity(2)
local _0x410D,_0x3F2B=pcall(require,_0x3953)
setthreadidentity(_0x1FCA)
if _0x410D then return _0x3F2B end
end
return nil
end
_0xED34.RegisterAttack=waitFor(_0xED34.Net,string.char(82,69,47,82,101,103,105,115,116,101,114,65,116,116,97,99,107))
_0xED34.RegisterHit=waitFor(_0xED34.Net,string.char(82,69,47,82,101,103,105,115,116,101,114,72,105,116))
_0xED34.HitToken=string.char(50,49,49,57,51,97,51,102)_0xED34.CommF=waitFor(waitFor(_0xED34.ReplicatedStorage,string.char(82,101,109,111,116,101,115)),string.char(67,111,109,109,70,95))
_0xED34.AntiAfkConn=_0xED34.LocalPlayer.Idled:Connect(function()
pcall(function()
local _0x7757=game:GetService(string.char(86,105,114,116,117,97,108,85,115,101,114))
_0x7757:CaptureController()
_0x7757:ClickButton2(Vector2.new(0,0))
end)
end)
_0xED34.MaxStat=3000
_0xED34.QuestGrace=1
_0xED34.QuestRetryDelay=0.6
_0xED34.FarmEnabled=false
_0xED34.BossFarmEnabled=false
_0xED34.BossRun=0
_0xED34.FarmRun=0
_0xED34.AttackRange=60
_0xED34.AutoStatsEnabled=false
_0xED34.AutoStatsRun=0
_0xED34.AutoHakiEnabled=false
_0xED34.AutoHakiRun=0
_0xED34.FarmMobName=nil
_0xED34.AttackTarget=nil
_0xED34.LastQuestAttempt=0
_0xED34.HoverBV=nil
_0xED34.IsFlying=falseZoneLocked,FollowFirstAt,FlyToken=false,-math.huge,0function Notify(_0x6742,_0x42E7,duration)
local _0xCC30={Title=_0x6742,Content=_0x42E7,Duration=duration or 6,Type=string.char(105,110,102,111)}
return pcall(function()_0xED34.Window:Notify(_0xCC30)end)or pcall(function()_0xED34.CrystalUI:Notify(_0xCC30)end)
endEquip={}
function Equip.tool(_0xCA6A)
local _0x3201=getHumanoid()
if not _0x3201 or not _0xCA6A then return false end
return(pcall(function()_0x3201:EquipTool(_0xCA6A)end))
end
function Equip.find(match)
local _0xC21D=game:GetService(string.char(80,108,97,121,101,114,115)).LocalPlayer
for _0x9A4D,box in ipairs({_0xC21D.Character,_0xC21D:FindFirstChild(string.char(66,97,99,107,112,97,99,107))})do
for _0x9A4D,_0x5F2B in ipairs(box and box:GetChildren()or{})do
if _0x5F2B:IsA(string.char(84,111,111,108))and match(_0x5F2B)then return _0x5F2B end
end
end
end
function Equip.hold(_0xCA6A)
if _0xCA6A and _0xCA6A.Parent~=game:GetService(string.char(80,108,97,121,101,114,115)).LocalPlayer.Character then Equip.tool(_0xCA6A)end
return _0xCA6A
end
function Equip.byName(_0x880E)return Equip.hold(Equip.find(function(_0x5F2B)return _0x5F2B.Name==_0x880E end))end
function Equip.byTooltip(tip)return Equip.hold(Equip.find(function(_0x5F2B)return _0x5F2B.ToolTip==tip end))endCombat={}function Combat.approach(cf,range,abortFn,fly)
local _0x397C=getCharacterRoot()
if not _0x397C then return false end
if(_0x397C.Position-cf.Position).Magnitude>range then
(fly or Move.to)(cf,abortFn)
return false
end
if moveOwner()==string.char(104,111,108,100)then
_0x397C.AssemblyLinearVelocity=Vector3.zero
_0x397C.AssemblyAngularVelocity=Vector3.zero
Move.hold(cf.Position)
end
return true
endfunction Combat.strike(_0x0352)
local _0xF7DA={}
for _0x9A4D,_0x5F2B in ipairs(collectTargets(nil,true)or{})do
if _0x5F2B.mob==_0x0352 then _0xF7DA[#_0xF7DA+1]=_0x5F2B end
end
if #_0xF7DA>0 then swing(_0xF7DA)end
endMove={}
function Move.to(cf,abortFn,speed)return travelTo(0,cf,abortFn,speed)endfunction Move.direct(cf,abortFn,speed)return flyTo(0,cf,abortFn,speed)endfunction Move.hold(_0xF7C3)local _0x397C=getCharacterRoot()if _0x397C then flyHold(_0x397C,_0xF7C3)end endfunction Move.snap(cf)local _0x397C=getCharacterRoot()
if not _0x397C then return false end
FlyToken+=1
_0xED34.IsFlying=false
HoldGoal=nil
_0x397C.CFrame=cf
return true
end
function Move.stop()stopFly()end
function moveOwner()
if ZoneLocked then returnstring.char(122,111,110,101)end
if _0xED34.IsFlying then returnstring.char(102,108,121)end
if os.clock()-FollowFirstAt<0.1 then returnstring.char(102,111,108,108,111,119)end
returnstring.char(104,111,108,100)end
_0xED34.ActiveQuestKey=nil
_0xED34.QuestStartFails=0
_0xED34.QuestNpcVisited={}
_0xED34.QuestIslandSince={}
_0xED34.QuestMismatchCount={}
_0xED34.LastMismatchCheck=0
_0xED34.QuestDetectBroken=false
_0xED34.SecondSeaBusyKey=false
_0xED34.SecondSeaDone=false
_0xED34.LastProgressCheck=0
_0xED34.CachedProgress=nil
_0xED34.MultiAttack={
Interval=0.12,
Burst=1,
BatchSize=10,
}
function getBurstCount()
if not _0xED34.AttackCfg.Fast then return 1 end
return math.clamp(math.floor(tonumber(_0xED34.MultiAttack.Burst) or 1),1,10)
end
_0xED34.StatMap={
Melee=string.char(77,101,108,101,101),
Defense=string.char(68,101,102,101,110,115,101),
Sword=string.char(83,119,111,114,100),
Gun=string.char(71,117,110),
[string.char(66,108,111,120,32,70,114,117,105,116)]=string.char(68,101,109,111,110,32,70,114,117,105,116),
}
function invoke(_0x9C7E,...)
local _0x7E06=table.pack(...)
local _0xFB9C,_0x7B7B=false,nil
task.spawn(function()
local _0x2B8C,_0xB59A=pcall(function()
return _0xED34.CommF:InvokeServer(table.unpack(_0x7E06,1,_0x7E06.n))
end)
_0x7B7B=_0x2B8C and _0xB59A or nil
_0xFB9C=true
end)
local _0x8AB1=os.clock()
while not _0xFB9C and os.clock()- _0x8AB1<_0x9C7E do
task.wait()
end
return _0xFB9C,_0x7B7B
end
function getPlayerLevel()
local _0x7A73=_0xED34.LocalPlayer:FindFirstChild(string.char(68,97,116,97))
local _0x48A6=_0x7A73 and _0x7A73:FindFirstChild(string.char(76,101,118,101,108))
return _0x48A6 and tonumber(_0x48A6.Value)or 1
end
function getStatPoints()
local _0x7A73=_0xED34.LocalPlayer:FindFirstChild(string.char(68,97,116,97))
local _0xA266=_0x7A73 and _0x7A73:FindFirstChild(string.char(80,111,105,110,116,115))
return _0xA266 and tonumber(_0xA266.Value)or 0
end
function getStatLevel(statArg)
local _0x7A73=_0xED34.LocalPlayer:FindFirstChild(string.char(68,97,116,97))
local _0xEA04=_0x7A73 and _0x7A73:FindFirstChild(string.char(83,116,97,116,115))
local _0xCF45=_0xEA04 and _0xEA04:FindFirstChild(statArg)
local _0x48A6=_0xCF45 and _0xCF45:FindFirstChild(string.char(76,101,118,101,108))
return _0x48A6 and tonumber(_0x48A6.Value)or nil
end
function getCharacterRoot()
local _0x1FCC=_0xED34.LocalPlayer.Character
return _0x1FCC and _0x1FCC:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
end
function getHumanoid()
local _0x1FCC=_0xED34.LocalPlayer.Character
return _0x1FCC and _0x1FCC:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
end
function isAlive(model)
local _0x3201=model and model:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
return _0x3201 ~=nil and _0x3201.Health>0
end
function getHitPart(model)
return model:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
or model:FindFirstChild(string.char(76,101,102,116,76,111,119,101,114,76,101,103))
or model:FindFirstChild(string.char(85,112,112,101,114,84,111,114,115,111))
or model:FindFirstChild(string.char(72,101,97,100))
end
_0xED34.Sea1Quests={
BanditQuest1={lvl={1,9},Npc=string.char(66,97,110,100,105,116,32,81,117,101,115,116,32,71,105,118,101,114),Fixed=true,Pos=Vector3.new(1051.8,14.5,1557.7)},
JungleQuest={lvl={10,29},Npc=string.char(65,100,118,101,110,116,117,114,101,114),Fixed=true,Pos=Vector3.new(-1679.8,48.7,175.6)},
BuggyQuest1={lvl={30,59},Npc=string.char(80,105,114,97,116,101,32,65,100,118,101,110,116,117,114,101,114),Fixed=true,Pos=Vector3.new(-1151.6,16.6,3863.1)},
DesertQuest={lvl={60,89},Npc=string.char(68,101,115,101,114,116,32,65,100,118,101,110,116,117,114,101,114),Fixed=true,Pos=Vector3.new(920.7,4.9,4203.3)},
SnowQuest={lvl={90,119},Npc=string.char(86,105,108,108,97,103,101,114),Fixed=true,Pos=Vector3.new(1400.6,77.4,-1311.3)},
MarineQuest2={lvl={120,149},Npc=string.char(77,97,114,105,110,101,32,81,117,101,115,116,32,71,105,118,101,114),Fixed=true,Pos=Vector3.new(-4699.3,4.7,4227.6)},
SkyQuest={lvl={150,189},Npc=string.char(77,111,108,101),Fixed=true,Pos=Vector3.new(-4309.4,1085.8,-556.3)},
ImpelQuest={lvl={225,249},Npc=string.char(72,101,97,100,32,74,97,105,108,101,114),Fixed=true,Pos=Vector3.new(5320.7,18.9,856.3)},
PrisonerQuest={lvl={190,224},Npc=string.char(74,97,105,108,111,114),Alt={string.char(74,97,105,108,32,75,101,101,112,101,114)},Fixed=true,Pos=Vector3.new(5208.3,18.9,736.6)},
ColosseumQuest={lvl={250,299},Npc=string.char(67,111,108,111,115,115,101,117,109,32,81,117,101,115,116,32,71,105,118,101,114),Fixed=true,Pos=Vector3.new(-1342.3,11.2,-2928.6)},
MagmaQuest={lvl={300,374},Npc=string.char(84,104,101,32,77,97,121,111,114),Alt={string.char(77,97,103,109,97,32,81,117,101,115,116,32,71,105,118,101,114)},Fixed=true,Pos=Vector3.new(-5308.9,17,8482.7)},
FishmanQuest={lvl={375,449},Npc=string.char(75,105,110,103,32,78,101,112,116,117,110,101),Fixed=true,Pos=Vector3.new(61406.2,24.5,1626.8)},
SkyExp1Quest={lvl={450,524},Npc=string.char(77,111,108,101),Alt={string.char(87,121,115,112,101,114)},Main=true,Fixed=true,Pos=Vector3.new(-5949.1,5467.9,2086.5)},
SkyExp2Quest={lvl={525,624},Npc=string.char(83,107,121,32,81,117,101,115,116,32,71,105,118,101,114,32,50),Fixed=true,Pos=Vector3.new(-7033.1,5590.6,1353.1)},
FountainQuest={lvl={625,699},Npc=string.char(70,114,101,101,122,101,98,117,114,103),Alt={string.char(70,114,101,101,122,101,98,117,114,103,32,81,117,101,115,116,32,71,105,118,101,114)},Fixed=true,Pos=Vector3.new(5263.5,74.9,4087.6)},
MarineQuest={lvl={1,9},Npc=string.char(77,97,114,105,110,101,32,76,101,97,100,101,114),Fixed=true,Pos=Vector3.new(-2655.3,30.6,2113.7)},
}
_0xED34.Sea2Quests={
Area1Quest={lvl={700,774},Npc=string.char(65,114,101,97,32,49,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(-429.54,71.77,1836.18)},
Area2Quest={lvl={775,874},Npc=string.char(65,114,101,97,32,50,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(638.44,71.77,918.28)},
MarineQuest3={lvl={875,949},Npc=string.char(77,97,114,105,110,101,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(-2440.80,71.71,-3216.07)},
ZombieQuest={lvl={950,999},Npc=string.char(71,114,97,118,101,121,97,114,100,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(-5497.06,47.59,-795.24)},
SnowMountainQuest={lvl={1000,1099},Npc=string.char(83,110,111,119,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(609.86,400.12,-5372.26)},
IceSideQuest={lvl={1100,1174},Npc=string.char(73,99,101,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(-6064.07,15.24,-4902.98)},
FireSideQuest={lvl={1175,1249},Npc=string.char(70,105,114,101,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(-5428.03,15.06,-5299.43)},
ShipQuest1={lvl={1250,1299},Npc=string.char(82,101,97,114,32,67,114,101,119,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(1037.80,125.09,32911.60)},
ShipQuest2={lvl={1300,1349},Npc=string.char(70,114,111,110,116,32,67,114,101,119,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(968.81,125.09,33244.13)},
FrostQuest={lvl={1350,1424},Npc=string.char(70,114,111,115,116,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(5667.66,26.80,-6486.09)},
ForgottenQuest={lvl={1425,1499},Npc=string.char(70,111,114,103,111,116,116,101,110,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(-3054.44,235.54,-10142.82)},
}
_0xED34.Sea3Quests={
PiratePortQuest={lvl={1500,1574},Npc=string.char(80,105,114,97,116,101,32,80,111,114,116,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(-290.07,42.90,5581.59)},
DragonCrewQuest={lvl={1575,1624},Npc=string.char(68,114,97,103,111,110,32,67,114,101,119,32,81,117,101,115,116,32,71,105,118,101,114)},
VenomCrewQuest={lvl={1625,1699},Npc=string.char(72,121,100,114,97,32,84,111,119,110,32,81,117,101,115,116,32,71,105,118,101,114)},
MarineTreeIsland={lvl={1700,1774},Npc=string.char(77,97,114,105,110,101,32,84,114,101,101,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(2180.54,27.82,-6741.55)},
DeepForestIsland={lvl={1825,1899},Npc=string.char(68,101,101,112,32,70,111,114,101,115,116,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(-13234.04,331.49,-7625.40)},
DeepForestIsland2={lvl={1900,1974},Npc=string.char(68,101,101,112,32,70,111,114,101,115,116,32,65,114,101,97,32,50,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(-12680.38,389.97,-9902.02)},
DeepForestIsland3={lvl={1775,1824},Npc=string.char(84,117,114,116,108,101,32,65,100,118,101,110,116,117,114,101,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(-10581.66,330.87,-8761.19)},
HauntedQuest1={lvl={1975,2024},Npc=string.char(72,97,117,110,116,101,100,32,67,97,115,116,108,101,32,81,117,101,115,116,32,71,105,118,101,114,32,49),Pos=Vector3.new(-9479.22,141.22,5566.09)},
HauntedQuest2={lvl={2025,2074},Npc=string.char(72,97,117,110,116,101,100,32,67,97,115,116,108,101,32,81,117,101,115,116,32,71,105,118,101,114,32,50),Pos=Vector3.new(-9516.99,172.02,6078.47)},
NutsIslandQuest={lvl={2075,2124},Npc=string.char(80,101,97,110,117,116,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(-2104.39,38.10,-10194.22)},
IceCreamIslandQuest={lvl={2125,2199},Npc=string.char(73,99,101,32,67,114,101,97,109,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(-820.65,65.82,-10965.80)},
CakeQuest1={lvl={2200,2249},Npc=string.char(67,97,107,101,32,81,117,101,115,116,32,71,105,118,101,114,32,49),Pos=Vector3.new(-2021.32,37.80,-12028.73)},
CakeQuest2={lvl={2250,2299},Npc=string.char(67,97,107,101,32,81,117,101,115,116,32,71,105,118,101,114,32,50),Pos=Vector3.new(-1927.92,37.80,-12842.54)},
ChocQuest1={lvl={2300,2349},Npc=string.char(67,104,111,99,111,108,97,116,101,32,81,117,101,115,116,32,71,105,118,101,114,32,49),Pos=Vector3.new(233.23,29.88,-12201.23)},
ChocQuest2={lvl={2350,2399},Npc=string.char(67,104,111,99,111,108,97,116,101,32,81,117,101,115,116,32,71,105,118,101,114,32,50),Pos=Vector3.new(150.51,30.69,-12774.50)},
CandyQuest1={lvl={2400,2449},Npc=string.char(67,97,110,100,121,32,67,97,110,101,32,81,117,101,115,116,32,71,105,118,101,114),Pos=Vector3.new(-1150.04,20.38,-14446.33)},
TikiQuest1={lvl={2450,2499},Npc=string.char(84,105,107,105,32,81,117,101,115,116,32,71,105,118,101,114,32,49),Pos=Vector3.new(-16545.94,55.69,-173.23)},
TikiQuest2={lvl={2500,2549},Npc=string.char(84,105,107,105,32,81,117,101,115,116,32,71,105,118,101,114,32,50),Pos=Vector3.new(-16539.08,55.69,1051.57)},
TikiQuest3={lvl={2550,2599},Npc=string.char(84,105,107,105,32,81,117,101,115,116,32,71,105,118,101,114,32,51)},
SubmergedQuest1={lvl={2600,2649},Npc=string.char(83,117,98,109,101,114,103,101,100,32,81,117,101,115,116,32,71,105,118,101,114,32,49)},
SubmergedQuest2={lvl={2650,2699},Npc=string.char(83,117,98,109,101,114,103,101,100,32,81,117,101,115,116,32,71,105,118,101,114,32,50)},
SubmergedQuest3={lvl={2700,2800},Npc=string.char(83,117,98,109,101,114,103,101,100,32,81,117,101,115,116,32,71,105,118,101,114,32,51)},
}
_0xED34.QuestBySea={
[1]=_0xED34.Sea1Quests,
[2]=_0xED34.Sea2Quests,
[3]=_0xED34.Sea3Quests,
}
_0xED34.SeaByPlace={
[85211729168715]=1,
[79091703265657]=2,
[100117331123089]=3,
}
_0xED34.SeaLevelRange={
[1]={0,699},
[2]={700,1499},
[3]={1500,9999},
}
_0xED34.SeaTravelRemote={
[1]=string.char(84,114,97,118,101,108,77,97,105,110),
[2]=string.char(84,114,97,118,101,108,68,114,101,115,115,114,111,115,97),
[3]=string.char(84,114,97,118,101,108,90,111,117),
}
_0xED34.LastSeaTravelAttempt=0
_0xED34.SeaTravelCooldown=20
function resolveSeaFromPlaceId()
local _0xA0C5=_0xED34.SeaByPlace[game.PlaceId]
if _0xA0C5 then
return _0xA0C5,false
end
local _0x65F9=getPlayerLevel()
local _0x6F92=_0x65F9>=1500 and 3 or(_0x65F9>=700 and 2 or 1)
return _0x6F92,true
end
_0xED34.Sea,_0xED34.SeaIsFallback=resolveSeaFromPlaceId()
function travelToSea(_0x7318)
if _0xED34.Sea==_0x7318 then return true end
if _0xED34.SeaIsFallback then return false end
local _0xB62C=_0xED34.SeaTravelRemote[_0x7318]
if not _0xB62C then return false end
if os.clock()-_0xED34.LastSeaTravelAttempt>=_0xED34.SeaTravelCooldown then
_0xED34.LastSeaTravelAttempt=os.clock()
_0xED34.AttackTarget=nil
Move.stop()
task.spawn(invoke,5,_0xB62C)
end
return false
end
function getExpectedSeaForLevel(_0x65F9)
_0x65F9=tonumber(_0x65F9)or getPlayerLevel()
if _0x65F9>=1500 then return 3 end
if _0x65F9>=700 then return 2 end
return 1
end
function getQuestTableForSea(seaNum)
return _0xED34.QuestBySea[seaNum] or _0xED34.Sea1Quests
end
function getQuestEntry(questName)
local _0xC582=getQuestTableForSea(_0xED34.Sea)
return _0xC582 and _0xC582[questName] or nil
end
function cleanMobName(_0xD106)
return(tostring(_0xD106):gsub(string.char(37,115,42,37,91,76,118,37,46,63,37,115,42,37,100,43,37,93),""):gsub(string.char(94,37,115,43),""):gsub(string.char(37,115,43,36),""))
end
function sameMobName(a,_0xFA12)
if a==_0xFA12 then return true end
return cleanMobName(a):lower()==cleanMobName(_0xFA12):lower()
end
function buildQuestList()
local _0x9FF5={}
local _0x2B8C,_0x934C=pcall(function()
return require(_0xED34.ReplicatedStorage:WaitForChild(string.char(81,117,101,115,116,115),10))
end)
if not _0x2B8C or type(_0x934C)~=string.char(116,97,98,108,101)then
return _0x9FF5
end
local _0xA965=getQuestTableForSea(_0xED34.Sea)
local _0x6CE5,_0x13F7=_0xED34.SeaLevelRange[_0xED34.Sea][1],_0xED34.SeaLevelRange[_0xED34.Sea][2]
for questName,tiers in pairs(_0x934C)do
local _0x576C=_0xA965[questName] ~=nil
local _0x4414=not(_0xED34.Sea1Quests[questName] or _0xED34.Sea2Quests[questName] or _0xED34.Sea3Quests[questName])
if(_0x576C or(_0x4414 and not _0xED34.SeaIsFallback))and type(tiers)==string.char(116,97,98,108,101)then
for questId,q in pairs(tiers)do
if type(q)==string.char(116,97,98,108,101)and type(q.Task)==string.char(116,97,98,108,101)and tonumber(q.LevelReq)then
local _0x0352,_0x0FAE=next(q.Task)
local _0x65F9=tonumber(q.LevelReq)
local _0xFDB3=(_0x576C and _0xED34.SeaIsFallback)or(_0x65F9>=_0x6CE5 and _0x65F9<=_0x13F7)
if _0x0352 and(tonumber(_0x0FAE)or 0)>=1 and _0xFDB3 then
table.insert(_0x9FF5,{
QuestName=questName,
QuestId=questId,
MinLevel=_0x65F9,
MobName=cleanMobName(_0x0352),
Name=q.Name,
Count=_0x0FAE,
})
end
end
end
end
end
table.sort(_0x9FF5,function(a,_0xFA12)
if a.MinLevel ~=_0xFA12.MinLevel then return a.MinLevel<_0xFA12.MinLevel end
return tostring(a.QuestName)<tostring(_0xFA12.QuestName)
end)
return _0x9FF5
end
_0xED34.QuestList=buildQuestList()
_0xED34.SpawnCache={}
function getSpawnPos(mobName)
if not mobName then return nil end
local _0xDAD1=_0xED34.SpawnCache[mobName]
if _0xDAD1 and os.clock()- _0xDAD1.t<5 then return _0xDAD1.pos end
local _0x948C=workspace:FindFirstChild(string.char(95,87,111,114,108,100,79,114,105,103,105,110))
local _0x885D=_0x948C and _0x948C:FindFirstChild(string.char(69,110,101,109,121,83,112,97,119,110,115))
if not _0x885D then return nil end
local _0xA266={}
for _0x9A4D,s in ipairs(_0x885D:GetChildren())do
if s:IsA(string.char(66,97,115,101,80,97,114,116))and string.find(s.Name,mobName,1,true)then
_0xA266[#_0xA266+1]=s.Position
end
end
if #_0xA266==0 then return nil end
local _0xF8A6=_0xA266[1]
local _0x397C=getCharacterRoot()
if _0x397C then
local _0x5188=math.huge
for _0x9A4D,_0x7C8B in ipairs(_0xA266)do
local _0xA7B7=(_0x7C8B - _0x397C.Position).Magnitude
if _0xA7B7<_0x5188 then _0x5188,_0xF8A6=_0xA7B7,_0x7C8B end
end
end
local _0x50D9,_0xD106=Vector3.zero,0
for _0x9A4D,_0x7C8B in ipairs(_0xA266)do
if(_0x7C8B - _0xF8A6).Magnitude<=200 then
_0x50D9+=_0x7C8B
_0xD106+=1
end
end
local _0xF7C3=_0x50D9/_0xD106+Vector3.new(0,20,0)
_0xED34.SpawnCache[mobName]={_0xF7C3=_0xF7C3,_0x5F2B=os.clock()}
return _0xF7C3
end
SpawnPatrol={}
SeenPoints={}
SeenMobs=setmetatable({},{__mode=string.char(107)})
BackupSpawns={[string.char(87,97,116,101,114,32,70,105,103,104,116,101,114)]={Vector3.new(-3352.9,285,-10534.8)}}
function learnSpawn(mobName,_0x0352)
if SeenMobs[_0x0352] or (OrigCF and OrigCF[_0x0352]) then return end
SeenMobs[_0x0352]=true
local _0xF7C3=getHitPart(_0x0352).Position
local _0x9FF5=SeenPoints[mobName] or{}
SeenPoints[mobName]=_0x9FF5
for _0x9A4D,_0x7C8B in ipairs(_0x9FF5)do
if(_0x7C8B - _0xF7C3).Magnitude<40 then return end
end
if #_0x9FF5<12 then _0x9FF5[#_0x9FF5+1]=_0xF7C3 end
end
function getPatrolPos(mobName,hold)
local _0x948C=workspace:FindFirstChild(string.char(95,87,111,114,108,100,79,114,105,103,105,110))
local _0x885D=_0x948C and _0x948C:FindFirstChild(string.char(69,110,101,109,121,83,112,97,119,110,115))
if not _0x885D or not mobName then return nil end
local _0xA266={}
for _0x9A4D,_0x1809 in ipairs(_0x885D:GetDescendants())do
if _0x1809:IsA(string.char(66,97,115,101,80,97,114,116))and string.find(_0x1809.Name:lower(),mobName:lower(),1,true)then
local _0x4DDA=false
for _0x9A4D,_0x7C8B in ipairs(_0xA266)do
if(_0x7C8B - _0x1809.Position).Magnitude<25 then _0x4DDA=true break end
end
if not _0x4DDA then _0xA266[#_0xA266+1]=_0x1809.Position end
end
end
if #_0xA266==0 then
for _0x9A4D,_0x7C8B in ipairs(SeenPoints[mobName] or{})do _0xA266[#_0xA266+1]=_0x7C8B end
for _0x9A4D,_0x7C8B in ipairs(BackupSpawns[mobName] or{})do _0xA266[#_0xA266+1]=_0x7C8B end
endfor _0xD33D=#_0xA266,1,-1 do
if mobName==NameM and not inQuestArea(_0xA266[_0xD33D])then table.remove(_0xA266,_0xD33D)end
end
if SpawnPatrol.logged ~=mobName then
SpawnPatrol.logged=mobName
end
if #_0xA266==0 then return nil end
table.sort(_0xA266,function(a,_0xFA12)
if a.X ~=_0xFA12.X then return a.X<_0xFA12.X end
return a.Z<_0xFA12.Z
end)
local _0xB8B3=SpawnPatrol
local _0x397C=getCharacterRoot()
if _0xB8B3.mob ~=mobName then
_0xB8B3.mob,_0xB8B3.index,_0xB8B3.since=mobName,1,nil
local _0x5188=math.huge
for _0xD33D,_0x7C8B in ipairs(_0xA266)do
local _0xA7B7=_0x397C and(_0x7C8B - _0x397C.Position).Magnitude or 0
if _0xA7B7<_0x5188 then _0x5188,_0xB8B3.index=_0xA7B7,_0xD33D end
end
end
local _0x7C1B=(_0xB8B3.index - 1)% #_0xA266+1
local _0xC8BB=_0xA266[_0x7C1B]+Vector3.new(0,20,0)
if _0x397C and(_0x397C.Position - _0xC8BB).Magnitude<=8 then
local _0xAFFA=os.clock()
if not _0xB8B3.since or _0xAFFA - _0xB8B3.seen>0.5 then _0xB8B3.since=_0xAFFA end
_0xB8B3.seen=_0xAFFA
if _0xAFFA - _0xB8B3.since>=(hold or 1.5) then
_0xB8B3.index,_0xB8B3.since=_0x7C1B % #_0xA266+1,nil
end
end
return _0xC8BB
end
_0xED34.LastNpcStream={}
function requestNpcStream(_0xF7C3)
if not _0xF7C3 then return end
local _0x09D5=string.format(string.char(37,46,48,102,44,37,46,48,102),_0xF7C3.X,_0xF7C3.Z)
local _0xAFFA=os.clock()
if _0xED34.LastNpcStream[_0x09D5] and _0xAFFA - _0xED34.LastNpcStream[_0x09D5]<3 then return end
_0xED34.LastNpcStream[_0x09D5]=_0xAFFA
task.spawn(function()
pcall(function()
_0xED34.LocalPlayer:RequestStreamAroundAsync(_0xF7C3,2)
end)
end)
end
function findNpcPos(_0xCC30)
if not _0xCC30 then return nil end
local _0x4B78={_0xCC30.Npc}
for _0x9A4D,alt in ipairs(_0xCC30.Alt or{})do _0x4B78[#_0x4B78+1]=alt end
for _0x9A4D,_0x397C in ipairs({workspace,_0xED34.ReplicatedStorage})do
local _0x0C73=_0x397C:FindFirstChild(string.char(78,80,67,115))
for _0x9A4D,_0x880E in ipairs(_0x4B78)do
local _0xB319=_0x0C73 and _0x0C73:FindFirstChild(_0x880E)
if _0xB319 and _0xB319:IsA(string.char(77,111,100,101,108))and _0xB319:GetPivot().Position.Y>-10000 then return _0xB319:GetPivot().Position end
end
end
return nil
end
function isBossAvailable(mobName)
for _0x9A4D,_0x397C in ipairs({workspace:FindFirstChild(string.char(69,110,101,109,105,101,115)),_0xED34.ReplicatedStorage})do
for _0x9A4D,_0x4312 in ipairs(_0x397C and _0x397C:GetChildren()or{})do
if _0x4312:IsA(string.char(77,111,100,101,108))and sameMobName(_0x4312.Name,mobName)and isAlive(_0x4312)then return true end
end
end
return false
end
function findQuestNpcNear(_0xF8A6)
if not _0xF8A6 then return nil end
local _0x5188,_0xB9B4,_0x07C5=nil,1000,nil
for _0x9A4D,_0x397C in ipairs({workspace,_0xED34.ReplicatedStorage})do
local _0x0C73=_0x397C:FindFirstChild(string.char(78,80,67,115))
for _0x9A4D,_0xB319 in ipairs(_0x0C73 and _0x0C73:GetChildren()or{})do
if _0xB319:IsA(string.char(77,111,100,101,108))and string.find(string.lower(_0xB319.Name),string.char(113,117,101,115,116),1,true)then
local _0xF7C3=_0xB319:GetPivot().Position
local _0xA7B7=(_0xF7C3-_0xF8A6).Magnitude
if _0xF7C3.Y>-10000 and _0xA7B7<_0xB9B4 then _0x5188,_0xB9B4,_0x07C5=_0xF7C3,_0xA7B7,_0xB319.Name end
end
end
end
return _0x5188,_0x07C5
end
_0xED34.LastGoalLog=0
_0xED34.QuestGoalCache={}
_0xED34.LastDeepScan={}
function findLiveNpc(_0xCC30)
if not _0xCC30 or not _0xCC30.Npc then return nil end
local _0x4B78={[string.lower(_0xCC30.Npc)]=true}
for _0x9A4D,alt in ipairs(_0xCC30.Alt or{})do _0x4B78[string.lower(alt)]=true end
local function _0x9D5D(_0x9FF5)
for _0x9A4D,_0xA7B7 in ipairs(_0x9FF5)do
if _0xA7B7:IsA(string.char(77,111,100,101,108))and _0x4B78[string.lower(cleanMobName(_0xA7B7.Name))]then
local _0x441D=_0xA7B7:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))or _0xA7B7.PrimaryPart or _0xA7B7:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116),true)
if _0x441D and _0x441D.Position.Magnitude>5 and _0x441D.Position.Y>-10000 then return _0x441D.Position end
end
end
return nil
end
for _0x9A4D,_0x397C in ipairs({workspace,_0xED34.ReplicatedStorage})do
local _0x0C73=_0x397C:FindFirstChild(string.char(78,80,67,115))
local _0xF7C3=_0x0C73 and _0x9D5D(_0x0C73:GetDescendants())
if _0xF7C3 then return _0xF7C3 end
end
if os.clock()-(_0xED34.LastDeepScan[_0xCC30.Npc]or -math.huge)<5 then return nil end
_0xED34.LastDeepScan[_0xCC30.Npc]=os.clock()
return _0x9D5D(workspace:GetDescendants())or _0x9D5D(_0xED34.ReplicatedStorage:GetDescendants())
end
function getQuestNpcDirectGoal(_0x81AE)
local _0xCC30=getQuestEntry(_0x81AE.QuestName)if _0xCC30 and _0xCC30.Fixed then
requestNpcStream(_0xCC30.Pos)
return _0xCC30.Pos+Vector3.new(0,4,0),true
end
local _0xF7C3,_0xFE16
local _0x6DC6=findLiveNpc(_0xCC30)
if _0x6DC6 then
_0xF7C3,_0xFE16=_0x6DC6+Vector3.new(0,4,0),string.char(224,184,149,224,184,177,224,184,167,32,78,80,67)_0xED34.QuestGoalCache[_0x81AE.QuestName]=_0xF7C3
elseif _0xED34.QuestGoalCache[_0x81AE.QuestName]then
_0xF7C3,_0xFE16=_0xED34.QuestGoalCache[_0x81AE.QuestName],string.char(224,184,136,224,184,184,224,184,148,224,185,128,224,184,148,224,184,180,224,184,161)else
local _0x2B01=getSpawnPos(_0x81AE.MobName)
local _0x0147=findQuestNpcNear((_0xCC30 and _0xCC30.Pos)or _0x2B01)
_0xFE16=string.char(78,80,67,32,224,185,131,224,184,129,224,184,165,224,185,137,224,184,170,224,184,184,224,184,148)if not _0x0147 then _0x0147,_0xFE16=_0xCC30 and _0xCC30.Pos,string.char(224,184,158,224,184,180,224,184,129,224,184,177,224,184,148,224,185,131,224,184,153,224,184,149,224,184,178,224,184,163,224,184,178,224,184,135)end
if not _0x0147 then _0x0147,_0xFE16=_0x2B01,string.char(224,184,136,224,184,184,224,184,148,224,185,128,224,184,129,224,184,180,224,184,148,224,184,161,224,184,173,224,184,153,32,40,224,185,132,224,184,161,224,185,136,224,185,128,224,184,136,224,184,173,32,78,80,67,41)end
_0xF7C3=_0x0147 and _0x0147+Vector3.new(0,4,0)
end
if os.clock()-_0xED34.LastGoalLog>10 then
_0xED34.LastGoalLog=os.clock()
warn((string.char(91,67,114,121,115,116,97,108,93,32,81,117,101,115,116,58,32,83,101,97,32,37,115,32,124,32,37,115,32,124,32,78,80,67,61,37,115,32,124,32,224,185,131,224,184,138,224,185,137,32,37,115,32,124,32,224,184,158,224,184,180,224,184,129,224,184,177,224,184,148,32,37,115)):format(
tostring(_0xED34.Sea),_0x81AE.QuestName,tostring(_0xCC30 and _0xCC30.Npc),tostring(_0xFE16),tostring(_0xF7C3)))
end
if _0xF7C3 then
requestNpcStream(_0xF7C3)
return _0xF7C3,true
end
return nil,false
endfunction getExactSpawnPos(_0x81AE)
local _0x948C=workspace:FindFirstChild(string.char(95,87,111,114,108,100,79,114,105,103,105,110))
local _0x885D=_0x948C and _0x948C:FindFirstChild(string.char(69,110,101,109,121,83,112,97,119,110,115))
if not _0x885D then return nil end
local _0xCC30=getQuestEntry(_0x81AE.QuestName)
local _0x397C=getCharacterRoot()
local _0xF8A6=(_0xCC30 and _0xCC30.Pos)or(_0x397C and _0x397C.Position)
if not _0xF8A6 then return nil end
local _0x5FA3=string.lower(_0x81AE.MobName)
local _0x5188,_0xB9B4=nil,math.huge
for _0x9A4D,_0x1809 in ipairs(_0x885D:GetDescendants())do
if _0x1809:IsA(string.char(66,97,115,101,80,97,114,116))and string.lower(cleanMobName(_0x1809.Name))==_0x5FA3 then
local _0xA7B7=(_0x1809.Position-_0xF8A6).Magnitude
if _0xA7B7<_0xB9B4 then _0x5188,_0xB9B4=_0x1809.Position,_0xA7B7 end
end
end
return _0x5188 and _0x5188+Vector3.new(0,20,0)
endfunction logDest(why,_0xF7C3)
local _0x397C=getCharacterRoot()
local _0x09D5=why..tostring(_0xF7C3 and Vector3.new(_0xF7C3.X//50,_0xF7C3.Y//50,_0xF7C3.Z//50))
if _0x09D5==LastDestKey then return end
LastDestKey=_0x09D5
print((string.char(91,67,114,121,115,116,97,108,93,32,102,108,121,58,32,37,115,32,124,32,224,185,132,224,184,155,32,37,115,32,124,32,224,184,171,224,185,136,224,184,178,224,184,135,32,37,115)):format(why,tostring(_0xF7C3),
tostring(_0xF7C3 and _0x397C and math.floor((_0xF7C3-_0x397C.Position).Magnitude))))
end
function getWaitPos(_0x81AE)
local _0xCC30=getQuestEntry(_0x81AE.QuestName)
if _0xCC30 and _0xCC30.WaitPos then
return _0xCC30.WaitPos
end
return getSpawnPos(_0x81AE.MobName)
end
_0xED34.QuestChoiceLevel,_0xED34.QuestChoice,_0xED34.QuestChoiceMode=nil,nil,nil
_0xED34.QuestChoiceAt=0
_0xED34.LastQuestListTry=0
_0xED34.LastModeWarn=0
_0xED34.FarmModeMobs={
Bone={
[string.char(82,101,98,111,114,110,32,83,107,101,108,101,116,111,110)]=true,[string.char(76,105,118,105,110,103,32,90,111,109,98,105,101)]=true,
[string.char(68,101,109,111,110,105,99,32,83,111,117,108)]=true,[string.char(80,111,115,101,115,115,101,100,32,77,117,109,109,121)]=true,
},
[string.char(67,97,107,101,32,77,111,98,115)]={
[string.char(67,111,111,107,105,101,32,67,114,97,102,116,101,114)]=true,[string.char(67,97,107,101,32,71,117,97,114,100)]=true,
[string.char(66,97,107,105,110,103,32,83,116,97,102,102)]=true,[string.char(72,101,97,100,32,66,97,107,101,114)]=true,
},
}
function getQuestForLevel()
if #_0xED34.QuestList==0 and os.clock()- _0xED34.LastQuestListTry>5 then
_0xED34.LastQuestListTry=os.clock()
_0xED34.QuestList=buildQuestList()
_0xED34.QuestChoice=nil
end
local _0x65F9=getPlayerLevel()
local _0x9B03=_0xED34.FarmCfg.Mode
if _0xED34.QuestChoice and _0xED34.QuestChoiceLevel==_0x65F9 and _0xED34.QuestChoiceMode==_0x9B03 and os.clock()- _0xED34.QuestChoiceAt<3 then return _0xED34.QuestChoice end
local _0xDCF2
local _0x32A7=_0xED34.FarmModeMobs[_0x9B03]
if MasteryEnabled then
_0x32A7=nil
local _0x8A7C
for _0x9A4D,q in ipairs(_0xED34.QuestList)do
if (tonumber(q.Count)or 0)~=1 then
if not _0x8A7C or q.MinLevel<_0x8A7C.MinLevel then _0x8A7C=q end
if _0x65F9>=q.MinLevel and(not _0xDCF2 or q.MinLevel>_0xDCF2.MinLevel)then _0xDCF2=q end
end
end
_0xDCF2=_0xDCF2 or _0x8A7C
end
if _0x32A7 then
for _0x9A4D,q in ipairs(_0xED34.QuestList)do
if _0x32A7[q.MobName] and _0x65F9>=q.MinLevel then _0xDCF2=q end
end
if not _0xDCF2 and os.clock()- _0xED34.LastModeWarn>60 then
_0xED34.LastModeWarn=os.clock()
Notify(string.char(70,97,114,109,32,77,111,100,101),_0x9B03..string.char(32,224,185,131,224,184,138,224,185,137,224,185,132,224,184,148,224,185,137,224,185,131,224,184,153,224,185,130,224,184,165,224,184,129,32,51,32,224,185,128,224,184,161,224,184,183,224,185,136,224,184,173,224,185,128,224,184,165,224,185,128,224,184,167,224,184,165,224,184,150,224,184,182,224,184,135,32,224,184,149,224,184,173,224,184,153,224,184,153,224,184,181,224,185,137,224,184,159,224,184,178,224,184,163,224,185,140,224,184,161,224,184,149,224,184,178,224,184,161,224,185,128,224,184,165,224,185,128,224,184,167,224,184,165,224,185,129,224,184,151,224,184,153),6)
end
end
if not _0xDCF2 then
for _0x9A4D,q in ipairs(_0xED34.QuestList)do
local _0xCC30=getQuestEntry(q.QuestName)
local _0x083D=_0xCC30 and _0xCC30.lvl
if type(_0x083D)==string.char(116,97,98,108,101)and _0x65F9>=(_0x083D[1] or 0)and _0x65F9<=(_0x083D[2] or math.huge)and _0x65F9>=q.MinLevel then
local _0x6F1D=(tonumber(q.Count)or 0)==1
if not _0x6F1D or isBossAvailable(q.MobName)then
if not _0xDCF2 or q.MinLevel>_0xDCF2.MinLevel then _0xDCF2=q end
end
end
end
end
if not _0xDCF2 then
for _0x9A4D,q in ipairs(_0xED34.QuestList)do
local _0x6F1D=(tonumber(q.Count)or 0)==1
if not _0x6F1D or isBossAvailable(q.MobName)then
if not _0xDCF2 or _0x65F9>=q.MinLevel then _0xDCF2=q end
end
end
end
if not _0xDCF2 then return nil end
local _0xCC30=getQuestEntry(_0xDCF2.QuestName)
_0xDCF2.NpcName=_0xCC30 and _0xCC30.Npc or nil
_0xED34.QuestChoiceLevel,_0xED34.QuestChoice,_0xED34.QuestChoiceMode=_0x65F9,_0xDCF2,_0x9B03
_0xED34.QuestChoiceAt=os.clock()
return _0xDCF2
end
_0xED34.QuestWindowPaths={
{string.char(72,85,68,82,111,111,116),string.char(82,111,111,116),string.char(72,85,68),string.char(67,111,114,101,83,97,102,101,65,114,101,97),string.char(81,117,101,115,116,87,105,110,100,111,119)},
{string.char(77,97,105,110),string.char(81,117,101,115,116)},
}
function findPath(_0x397C,path)
local _0x0B7F=_0x397C
for _0x9A4D,_0x880E in ipairs(path)do
_0x0B7F=_0x0B7F and _0x0B7F:FindFirstChild(_0x880E)
if not _0x0B7F then return nil end
end
return _0x0B7F
end
function isGuiChainVisible(_0x2F4C)
local _0x8892=_0xED34.LocalPlayer:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
local _0x1449=_0x2F4C
while _0x1449 and _0x1449 ~=_0x8892 do
if _0x1449:IsA(string.char(71,117,105,79,98,106,101,99,116))and not _0x1449.Visible then
return false
end
if _0x1449:IsA(string.char(83,99,114,101,101,110,71,117,105))and not _0x1449.Enabled then
return false
end
_0x1449=_0x1449.Parent
end
return true
end
function readQuestWindow()
local _0x8892=_0xED34.LocalPlayer:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
if not _0x8892 then return nil end
for _0x9A4D,path in ipairs(_0xED34.QuestWindowPaths)do
local _0x08BC=table.move(path,1,#path - 1,1,{})
local _0xEDDB=findPath(_0x8892,_0x08BC)
if _0xEDDB then
local _0xC519=_0xEDDB:FindFirstChild(path[#path])
if _0xC519 then
return isGuiChainVisible(_0xC519)
end
return false
end
end
return false
end
_0xED34.ActiveQuestCache={_0x59B4=false,_0x5F2B=0}
function invalidateQuestCache()
_0xED34.ActiveQuestCache.t=0
end
function readQuestWindowText()
local _0x8892=_0xED34.LocalPlayer:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
if not _0x8892 then return nil end
for _0x9A4D,path in ipairs(_0xED34.QuestWindowPaths)do
local _0xC519=findPath(_0x8892,path)
if _0xC519 then
local _0x2148={}
for _0x9A4D,_0xA7B7 in ipairs(_0xC519:GetDescendants())do
if(_0xA7B7:IsA(string.char(84,101,120,116,76,97,98,101,108))or _0xA7B7:IsA(string.char(84,101,120,116,66,117,116,116,111,110)))and _0xA7B7.Text ~=""then
_0x2148[#_0x2148+1]=_0xA7B7.Text
end
end
if #_0x2148==0 then return nil end
return string.lower(table.concat(_0x2148,string.char(32)))
end
end
return nil
end
_0xED34.GuideDataRef,_0xED34.GuideDataTriedAt=nil,-math.huge
function getQuestData()
if not _0xED34.GuideDataRef and os.clock()- _0xED34.GuideDataTriedAt>5 then
_0xED34.GuideDataTriedAt=os.clock()
local _0xF09E=_0xED34.ReplicatedStorage:FindFirstChild(string.char(71,117,105,100,101,77,111,100,117,108,101))
local _0xC3EE=_0xF09E and _0xF09E:FindFirstChild(string.char(71,117,105,100,101,68,97,116,97))
local _0x934C=_0xC3EE and needModule(_0xC3EE)
if type(_0x934C)==string.char(116,97,98,108,101)and type(_0x934C.Data)==string.char(116,97,98,108,101)then
_0xED34.GuideDataRef=_0x934C.Data
end
end
if not _0xED34.GuideDataRef then return nil,false end
return _0xED34.GuideDataRef.QuestData,true
end
function getQuestDataLevel(_0x38C1)
if type(_0x38C1)~=string.char(116,97,98,108,101)then return nil end
local _0x8BB9={string.char(76,101,118,101,108,82,101,113),string.char(76,101,118,101,108),string.char(81,117,101,115,116,76,101,118,101,108),string.char(77,105,110,76,101,118,101,108)}
for _0x9A4D,k in ipairs(_0x8BB9)do
local _0xBE4C=tonumber(_0x38C1[k])
if _0xBE4C then return _0xBE4C end
end
local _0xCC30=_0x38C1.Info
if type(_0xCC30)==string.char(116,97,98,108,101)then
for _0x9A4D,k in ipairs(_0x8BB9)do
local _0xBE4C=tonumber(_0xCC30[k])
if _0xBE4C then return _0xBE4C end
end
end
return nil
end
function questTextMatches(_0x81AE)
local _0x38C1,_0x9172=getQuestData()
if _0x9172 and type(_0x38C1)==string.char(116,97,98,108,101)then
if _0x38C1.InternalQuestName ~=_0x81AE.QuestName then return false end
local _0x3319=getQuestDataLevel(_0x38C1)
if _0x3319 and _0x81AE.MinLevel and _0x3319 ~=_0x81AE.MinLevel then return false end
local _0xCC30=_0x38C1.Info
if _0x81AE.Name and type(_0xCC30)==string.char(116,97,98,108,101)and _0xCC30.Name ~=nil then
return _0xCC30.Name==_0x81AE.Name
end
return true
end
local _0x42E7=readQuestWindowText()
if not _0x42E7 then return true end
return string.find(_0x42E7,string.lower(_0x81AE.MobName),1,true)~=nil
end
_0xED34.QuestWin={_0xD984=false,hiddenAt=nil,logAt=0}
function questWindowState()
local _0x8892=_0xED34.LocalPlayer:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
if not _0x8892 then return nil end
for _0x9A4D,path in ipairs(_0xED34.QuestWindowPaths)do
local _0xC519=findPath(_0x8892,path)
if _0xC519 then
if isGuiChainVisible(_0xC519)then
_0xED34.QuestWin.seen,_0xED34.QuestWin.hiddenAt=true,nil
return true
end
if not _0xED34.QuestWin.seen then return nil end_0xED34.QuestWin.hiddenAt=_0xED34.QuestWin.hiddenAt or os.clock()
return os.clock()-_0xED34.QuestWin.hiddenAt<1.5
end
end
return nil
end
function hasActiveQuest(force)
local _0xAFFA=os.clock()
if not force and _0xAFFA - _0xED34.ActiveQuestCache.t<0 then
return _0xED34.ActiveQuestCache.value
end
local _0x38C1,_0x9172=getQuestData()
if _0x9172 then
_0xED34.QuestStartFails=0
_0xED34.QuestDetectBroken=false
local _0xBE4C=_0x38C1 ~=nil
local _0x1E92=questWindowState()
if _0x1E92~=nil and not(not _0xBE4C and _0xED34.QuestWin.hiddenAt)thenif _0x1E92~=_0xBE4C and os.clock()-_0xED34.QuestWin.logAt>15 then
_0xED34.QuestWin.logAt=os.clock()
warn(string.char(91,67,114,121,115,116,97,108,93,32,81,117,101,115,116,58,32,224,184,130,224,185,137,224,184,173,224,184,161,224,184,185,224,184,165,224,185,128,224,184,132,224,184,167,224,184,170,61)..tostring(_0xBE4C)..string.char(32,224,185,129,224,184,149,224,185,136,224,184,171,224,184,153,224,185,137,224,184,178,224,184,149,224,185,136,224,184,178,224,184,135,224,185,128,224,184,132,224,184,167,224,184,170,61)..tostring(_0x1E92)..string.char(32,40,224,185,131,224,184,138,224,185,137,224,184,171,224,184,153,224,185,137,224,184,178,224,184,149,224,185,136,224,184,178,224,184,135,41))
end
_0xBE4C=_0x1E92
end
if not _0xBE4C and _0xED34.ActiveQuestKey and _0xAFFA - _0xED34.LastQuestAttempt<_0xED34.QuestGrace then
_0xBE4C=true
end
_0xED34.ActiveQuestCache.value=_0xBE4C
_0xED34.ActiveQuestCache.t=_0xAFFA
return _0xBE4C
end
local _0xD984=readQuestWindow()
if _0xD984 then
_0xED34.QuestStartFails=0
_0xED34.QuestDetectBroken=false
end
local _0x59B4
if _0xED34.QuestDetectBroken and not _0xD984 then
_0x59B4=_0xED34.ActiveQuestKey ~=nil and _0xAFFA - _0xED34.LastQuestAttempt<90
else
_0x59B4=_0xD984
end
if not _0x59B4 and _0xED34.ActiveQuestKey and _0xAFFA - _0xED34.LastQuestAttempt<_0xED34.QuestGrace then
_0x59B4=true
end
_0xED34.ActiveQuestCache.value=_0x59B4
_0xED34.ActiveQuestCache.t=_0xAFFA
return _0x59B4
end
_0xED34.CharParts=setmetatable({},{__mode=string.char(107)})
_0xED34.OrigCollide=setmetatable({},{__mode=string.char(107)})
_0xED34.NoclipOn=false
_0xED34.NoclipConn=nil
_0xED34.PartAddedConn=nil
function rebuildCharParts(_0x1FCC)
_0xED34.CharParts=setmetatable({},{__mode=string.char(107)})
if _0xED34.PartAddedConn then
_0xED34.PartAddedConn:Disconnect()
_0xED34.PartAddedConn=nil
end
if not _0x1FCC then return end
for _0x9A4D,_0xA7B7 in ipairs(_0x1FCC:GetDescendants())do
if _0xA7B7:IsA(string.char(66,97,115,101,80,97,114,116))then _0xED34.CharParts[_0xA7B7]=true end
end
_0xED34.PartAddedConn=_0x1FCC.DescendantAdded:Connect(function(_0xA7B7)
if _0xA7B7:IsA(string.char(66,97,115,101,80,97,114,116))then _0xED34.CharParts[_0xA7B7]=true end
end)
end
function setNoclip(_0xB8B3)
_0xB8B3=_0xB8B3 and true or false
if _0xB8B3==_0xED34.NoclipOn then return end
_0xED34.NoclipOn=_0xB8B3
if _0xB8B3 then
_0xED34.NoclipConn=_0xED34.RunService.Stepped:Connect(function()
for _0x441D in pairs(_0xED34.CharParts)do
if _0x441D.Parent then
if _0xED34.OrigCollide[_0x441D]==nil then _0xED34.OrigCollide[_0x441D]=_0x441D.CanCollide end
if _0x441D.CanCollide then _0x441D.CanCollide=false end
end
end
end)
else
if _0xED34.NoclipConn then
_0xED34.NoclipConn:Disconnect()
_0xED34.NoclipConn=nil
end
for _0x441D,original in pairs(_0xED34.OrigCollide)do
if _0x441D.Parent then _0x441D.CanCollide=original end
end
table.clear(_0xED34.OrigCollide)
end
end
_0xED34.FlyHighlight=nil
function setFlyHighlight(_0xB8B3)
if _0xED34.FlyHighlight then
_0xED34.FlyHighlight:Destroy()
_0xED34.FlyHighlight=nil
end
local _0x1FCC=_0xED34.LocalPlayer.Character
local _0x1FCA=_0x1FCC and _0x1FCC:FindFirstChild(string.char(67,114,121,115,116,97,108,70,108,121,72,105,103,104,108,105,103,104,116))
if _0x1FCA then _0x1FCA:Destroy()end
if not _0xB8B3 or not _0x1FCC then return end
local _0x8670=Instance.new(string.char(72,105,103,104,108,105,103,104,116))
_0x8670.Name=string.char(67,114,121,115,116,97,108,70,108,121,72,105,103,104,108,105,103,104,116)_0x8670.FillColor=Color3.fromRGB(150,60,255)
_0x8670.OutlineColor=Color3.fromRGB(190,120,255)
_0x8670.FillTransparency=0.5
_0x8670.OutlineTransparency=0
_0x8670.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
_0x8670.Adornee=_0x1FCC
_0x8670.Parent=_0x1FCC
_0xED34.FlyHighlight=_0x8670
end
function lockAnim(_0xB8B3)
if not _0xB8B3 then return end
local _0x1FCC=_0xED34.LocalPlayer.Character
local _0x3201=getHumanoid()
local _0x43E2=_0x3201 and _0x3201:FindFirstChildOfClass(string.char(65,110,105,109,97,116,111,114))
if not _0x43E2 then return end
local _0x66B0={}
local _0x6D4A=_0x1FCC and _0x1FCC:FindFirstChild(string.char(65,110,105,109,97,116,101))
if _0x6D4A then
for _0x9A4D,_0x09D5 in ipairs({string.char(114,117,110),string.char(119,97,108,107)})do
local _0x0C73=_0x6D4A:FindFirstChild(_0x09D5)
if _0x0C73 then
for _0x9A4D,a in ipairs(_0x0C73:GetChildren())do
if a:IsA(string.char(65,110,105,109,97,116,105,111,110))then _0x66B0[a.AnimationId]=true end
end
end
end
end
for _0x9A4D,track in ipairs(_0x43E2:GetPlayingAnimationTracks())do
local _0x1283=track.Animation
local _0x880E=string.lower(track.Name ..string.char(32)..(_0x1283 and _0x1283.Name or""))
if(_0x1283 and _0x66B0[_0x1283.AnimationId])or _0x880E:find(string.char(114,117,110))or _0x880E:find(string.char(119,97,108,107))then
track:Stop(0)
end
end
end
function clearHoverVelocity()
if _0xED34.HoverBV then
_0xED34.HoverBV:Destroy()
_0xED34.HoverBV=nil
end
local _0x397C=getCharacterRoot()
if _0x397C then
local _0x1FCA=_0x397C:FindFirstChild(string.char(67,114,121,115,116,97,108,72,111,118,101,114,66,86))
if _0x1FCA then _0x1FCA:Destroy()end
local _0xF50D=_0x397C:FindFirstChild(string.char(67,114,121,115,116,97,108,72,111,118,101,114,66,71))
if _0xF50D then _0xF50D:Destroy()end
local _0x0F54=_0x397C:FindFirstChild(string.char(67,114,121,115,116,97,108,72,111,118,101,114,65,116,116))
if _0x0F54 then _0x0F54:Destroy()end
_0x397C.AssemblyLinearVelocity=Vector3.zero
_0x397C.AssemblyAngularVelocity=Vector3.zero
end
local _0x3201=getHumanoid()
if _0x3201 then
_0x3201.PlatformStand=false
_0x3201.AutoRotate=true
end
end
function farmOffset()
return Vector3.new(_0xED34.FarmOffsetX,_0xED34.FarmHeightOffset,_0xED34.FarmOffsetZ)
end
function getHoverOffset(_0x7318)
if _0x7318 and game:GetService(string.char(80,108,97,121,101,114,115)):GetPlayerFromCharacter(_0x7318)then
local _0x441D=getHitPart(_0x7318)
if _0x441D then
return _0x441D.CFrame:VectorToWorldSpace(Vector3.new(0,0,3))
end
return Vector3.new(0,0,3)
end
return farmOffset()
end
function updateHoverPosition(_0x397C)
local _0x7686=_0x397C:FindFirstChild(string.char(67,114,121,115,116,97,108,72,111,118,101,114,66,71))
if not _0x7686 then
_0x7686=Instance.new(string.char(66,111,100,121,71,121,114,111))
_0x7686.Name=string.char(67,114,121,115,116,97,108,72,111,118,101,114,66,71)_0x7686.MaxTorque=Vector3.new(math.huge,math.huge,math.huge)
_0x7686.P=10000
_0x7686.D=500
_0x7686.Parent=_0x397C
end
local _0xF54A=_0x397C.CFrame.LookVector
local _0x636A=Vector3.new(_0xF54A.X,0,_0xF54A.Z)
if _0x636A.Magnitude>0.01 then
_0x7686.CFrame=CFrame.lookAt(_0x397C.Position,_0x397C.Position+_0x636A)
end
end
if _0xED34.env.CrystalSitConn then
_0xED34.env.CrystalSitConn:Disconnect()
_0xED34.env.CrystalSitConn=nil
end
do
local _0xA120=true
_0xED34.env.CrystalSitConn={Disconnect=function()_0xA120=false end}
local function _0xBC71()
if not(_0xED34.IsFlying or isAnyAutomationActive())then return end
local _0x3201=getHumanoid()
if _0x3201 and _0x3201.Health>0 and _0x3201.Sit then
_0x3201.Sit=false
_0x3201.Jump=true
pcall(function()_0x3201:ChangeState(Enum.HumanoidStateType.Jumping)end)
end
end
task.spawn(function()
while _0xA120 do
pcall(_0xBC71)
task.wait(0.2)
end
end)
end
if _0xED34.env.CrystalFollowConn then
_0xED34.env.CrystalFollowConn:Disconnect()
_0xED34.env.CrystalFollowConn=nil
end
_0xED34.env.CrystalFollowConn=game:GetService(string.char(82,117,110,83,101,114,118,105,99,101)).Heartbeat:Connect(function()
local _0x7318=_0xED34.AttackTarget
if not _0x7318 or not isAnyAutomationActive()then return end
local _0x397C=getCharacterRoot()
local _0x3201=getHumanoid()
local _0x441D=_0x7318.Parent and isAlive(_0x7318)and getHitPart(_0x7318)
if not(_0x397C and _0x441D and _0x3201 and _0x3201.Health>0 and _0xED34.HoverBV and _0xED34.HoverBV.Parent==_0x397C)then return end
local _0x03DC,_0xD599=pcall(function()return _0xED34.LocalPlayer:GetNetworkPing()end)
local _0x4F94=math.min(_0x03DC and _0xD599 or 0.1,0.3)
local _0xC8BB=_0x441D.Position+_0x441D.AssemblyLinearVelocity*_0x4F94+getHoverOffset(_0x7318)
if(_0x397C.Position - _0xC8BB).Magnitude>15 then return end
if moveOwner()~=string.char(104,111,108,100)then return end
HoldGoal,HoldAt=_0xC8BB,os.clock()
_0xED34.HoverBV.Velocity=holdVelocity(_0x397C)
updateHoverPosition(_0x397C)
end)
HoldGoal,HoldAt=nil,0
function holdVelocity(_0x397C)
if moveOwner()~=string.char(104,111,108,100)then return Vector3.zero end
if HoldGoal and os.clock()-HoldAt<0.5 then
local _0xA7B7=HoldGoal-_0x397C.Position
if _0xA7B7.Magnitude>0.2 then return _0xA7B7.Unit*math.min(_0xED34.FlySpeed,_0xA7B7.Magnitude*20)end
end
return Vector3.zero
end
function ensureHoverVelocity(_0x397C)
if not _0x397C then return end
if not _0xED34.FlyHighlight or _0xED34.FlyHighlight.Parent ~=_0xED34.LocalPlayer.Character then
setFlyHighlight(true)
end
local _0x3201=getHumanoid()
if _0x3201 then
_0x3201.PlatformStand=false
_0x3201.Sit=false
_0x3201.AutoRotate=false
end
if _0xED34.HoverBV and _0xED34.HoverBV.Parent==_0x397C then
_0xED34.HoverBV.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
_0xED34.HoverBV.Velocity=holdVelocity(_0x397C)
updateHoverPosition(_0x397C)
return
end
clearHoverVelocity()
local _0xF71C=Instance.new(string.char(66,111,100,121,86,101,108,111,99,105,116,121))
_0xF71C.Name=string.char(67,114,121,115,116,97,108,72,111,118,101,114,66,86)_0xF71C.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
_0xF71C.Velocity=Vector3.zero
_0xF71C.Parent=_0x397C
_0xED34.HoverBV=_0xF71C
updateHoverPosition(_0x397C)
end
function flyHold(_0x397C,_0xF7C3)
if moveOwner()==string.char(104,111,108,100)then HoldGoal,HoldAt=_0xF7C3,os.clock()end
ensureHoverVelocity(_0x397C)
updateHoverPosition(_0x397C)
end
function stopFly()
_0xED34.IsFlying=false
HoldGoal=nil
clearHoverVelocity()
setFlyHighlight(false)
setNoclip(false)
end
function isAnyAutomationActive()
return FactoryBusy==true or BountyEnabled==true or _0xED34.FarmEnabled or _0xED34.AutoSecondSeaEnabled or AutoThirdSeaEnabled or _0xED34.BossFarmEnabled or AutoFruitEnabled==true or AutoChestEnabled==true or HopFruitEnabled==true or RaidEnabled==true or TeleportActive==true or AutoRengokuEnabled==true or AutoKenEnabled==true or AutoSaberEnabled==true or SwordActive==true or EventActive==true
end
if _0xED34.env.CrystalFlyUiConn then
_0xED34.env.CrystalFlyUiConn:Disconnect()
_0xED34.env.CrystalFlyUiConn=nil
end
function isFlyToggleOn()
if isAnyAutomationActive()or AutoFactoryEnabled==true then return true end
for _0x9A4D,on in pairs(StyleWant or{})do
if on then return true end
end
if next(EventWant or{})or next(SwordWant or{})then return true end
return false
end
_0xED34.env.CrystalFlyUiConn=game:GetService(string.char(82,117,110,83,101,114,118,105,99,101)).Heartbeat:Connect(function()
local _0x46B6=isFlyToggleOn()
local _0x1FCC=_0xED34.LocalPlayer.Character
if _0x46B6 then
if _0x1FCC and(not _0xED34.FlyHighlight or _0xED34.FlyHighlight.Parent~=_0x1FCC)then setFlyHighlight(true)end
elseif _0xED34.FlyHighlight then
setFlyHighlight(false)
end
if not _0x46B6 and FlyHeld then
FlyHeld=false
Move.stop()
end
if _0x46B6 and not _0xED34.IsFlying then
local _0x397C=getCharacterRoot()
local _0x3201=getHumanoid()
if _0x397C and _0x3201 and _0x3201.Health>0 then
FlyHeld=true
setNoclip(true)
pcall(ensureHoverVelocity,_0x397C)
end
end
end)
WaterPlaneRef,WaterPlaneAt=nil,-math.huge
function getMinFlyY(_0xF7C3)
if _0xF7C3.X>30000 or _0xF7C3.Z>30000 then return nil end
if not(WaterPlaneRef and WaterPlaneRef.Parent)and os.clock()-WaterPlaneAt>2 then
WaterPlaneAt=os.clock()
local _0x084E=workspace:FindFirstChild(string.char(77,97,112))
local _0xFB46=_0x084E and _0x084E:FindFirstChild(string.char(87,97,116,101,114,66,97,115,101,45,80,108,97,110,101))
WaterPlaneRef=_0xFB46 and _0xFB46:IsA(string.char(66,97,115,101,80,97,114,116))and _0xFB46 or nil
end
local _0xFB46=WaterPlaneRef
if not _0xFB46 or not _0xFB46.Parent then return nil end
return _0xFB46.Position.Y+_0xFB46.Size.Y/2+20
end
function flyTo(runId,targetCFrame,abortFn,speedOverride)
if not isAnyAutomationActive()or isFactoryBlocked()then return false end
local _0x397C=getCharacterRoot()
if not _0x397C then return false end
FlyToken+=1
local _0x5BB0=FlyToken
_0xED34.IsFlying=true
HoldGoal=nil
setNoclip(true)
ensureHoverVelocity(_0x397C)
local _0xC8BB=targetCFrame.Position
local _0x40BF,_0x54B2=nil,getHoverOffset(_0xED34.AttackTarget)
local _0x33E4=_0xED34.AttackTarget and _0xED34.AttackTarget.Parent and getHitPart(_0xED34.AttackTarget)
if _0x33E4 and(_0x33E4.Position+_0x54B2-_0xC8BB).Magnitude<1 then
_0x40BF=_0xED34.AttackTarget
end
local _0xFB9C=false
local _0x1A38=os.clock()
local _0xCF88=speedOverride or _0xED34.FlySpeed
local _0x9C7E=(_0x397C.Position - _0xC8BB).Magnitude/math.max(_0xCF88,1)*2+5
local _0xF6BF=_0xED34.LocalPlayer.Character
local _0xDF1C=_0x397C.Position
local _0xDE10=0
while isAnyAutomationActive()do
if _0x5BB0~=FlyToken or ZoneLocked then break end
if _0xED34.LocalPlayer.Character ~=_0xF6BF then break end
_0x397C=getCharacterRoot()
if not _0x397C then break end
if(_0x397C.Position - _0xDF1C).Magnitude>1000 then break end
_0xDF1C=_0x397C.Position
local _0x8A31=getHumanoid()
if not _0x8A31 or _0x8A31.Health<=0 then break end
if isFactoryBlocked()or(abortFn and abortFn())then break end
ensureHoverVelocity(_0x397C)
if os.clock()-_0xDE10>0.25 then
_0xDE10=os.clock()
lockAnim(true)
end
if _0x40BF then
local _0x441D=_0x40BF.Parent and isAlive(_0x40BF)and getHitPart(_0x40BF)
if _0x441D then _0xC8BB=_0x441D.Position+_0x54B2 end
end
local _0x174F=(_0xC8BB - _0x397C.Position).Magnitude
local _0xEF24=speedOverride or _0xED34.FlySpeed
if _0x174F<=math.max(3,_0xEF24/30)then
if _0xED34.HoverBV then _0xED34.HoverBV.Velocity=Vector3.zero end
_0x397C.CFrame=_0x397C.CFrame.Rotation+_0xC8BB
_0x397C.AssemblyLinearVelocity=Vector3.zero
_0xFB9C=true
break
end
if os.clock()- _0x1A38>_0x9C7E then break end
updateHoverPosition(_0x397C)
if _0xED34.HoverBV then
local _0xE758=_0xC8BB
local _0x6ACF=getMinFlyY(_0x397C.Position)
local _0xF7C3=_0x397C.Position
local _0x636A=Vector3.new(_0xC8BB.X - _0xF7C3.X,0,_0xC8BB.Z - _0xF7C3.Z).Magnitude
if _0x6ACF and _0x636A>math.max(5,_0xEF24/30)then
if _0xF7C3.Y<_0x6ACF - 1 then
_0xE758=Vector3.new(_0xF7C3.X,_0x6ACF,_0xF7C3.Z)
else
_0xE758=Vector3.new(_0xC8BB.X,math.max(_0xC8BB.Y,_0x6ACF),_0xC8BB.Z)
end
end
local _0x50C8=_0xE758 - _0xF7C3
if _0x50C8.Magnitude>0.01 then
_0xED34.HoverBV.Velocity=_0x50C8.Unit*_0xEF24
else
_0xED34.HoverBV.Velocity=Vector3.zero
end
end
task.wait()
end
if _0x5BB0~=FlyToken then return false endif _0xED34.HoverBV then _0xED34.HoverBV.Velocity=Vector3.zero end
local _0x083D=getCharacterRoot()
if _0x083D then
_0x083D.AssemblyLinearVelocity=Vector3.zero
_0x083D.AssemblyAngularVelocity=Vector3.zero
end
_0xED34.IsFlying=false
if _0x083D and isAnyAutomationActive()then ensureHoverVelocity(_0x083D)end
return _0xFB9C
end
rebuildCharParts(_0xED34.LocalPlayer.Character)
_0xED34.Zone={cooldown=0}
_0xED34.Zone.portals={
underwater={
enter={_0x9B26=string.char(69,110,116,114,97,110,99,101)},
leave={_0x9B26=string.char(69,120,105,116)},
},
ship={
enter={at=Vector3.new(-6508.56,89.03,-132.84),_0x256F=Vector3.new(923.21,126.98,32852.83)},
leave={at=Vector3.new(923.21,126.98,32852.83),_0x256F=Vector3.new(-6508.56,89.03,-132.84)},
},
}
function _0xED34.Zone.of(_0xF7C3)
if _0xF7C3.X>30000 then returnstring.char(117,110,100,101,114,119,97,116,101,114)end
if _0xF7C3.Z>30000 and math.abs(_0xF7C3.X)<5000 then returnstring.char(115,104,105,112)end
returnstring.char(115,117,114,102,97,99,101)end
function _0xED34.Zone.doorParts(_0x880E)
local _0x084E=workspace:FindFirstChild(string.char(77,97,112))
local _0x885D=_0x084E and _0x084E:FindFirstChild(string.char(84,101,108,101,112,111,114,116,83,112,97,119,110))
local _0x9B26=_0x885D and _0x885D:FindFirstChild(_0x880E)
if not _0x9B26 then return{}end
local _0x2148=_0x9B26:GetDescendants()
table.insert(_0x2148,_0x9B26)
for _0xD33D=#_0x2148,1,-1 do
if not _0x2148[_0xD33D]:IsA(string.char(66,97,115,101,80,97,114,116))then table.remove(_0x2148,_0xD33D)end
end
return _0x2148
end
function _0xED34.Zone.waitArrive(zone,seconds,_0x1FCC)
local _0xACEF=os.clock()
while os.clock()- _0xACEF<seconds do
local _0x083D=getCharacterRoot()
if not _0x083D or _0xED34.LocalPlayer.Character ~=_0x1FCC then return false end
if _0xED34.Zone.of(_0x083D.Position)==zone then
_0x083D.AssemblyLinearVelocity=Vector3.zero
task.wait(0.15)
return true
end
task.wait()
end
return false
end
function _0xED34.Zone.useDoor(runId,_0x880E,zone,abortFn)
local _0x1FCC=_0xED34.LocalPlayer.Character
local function _0xDE0F()
return not isAnyAutomationActive()or _0xED34.LocalPlayer.Character ~=_0x1FCC or(abortFn and abortFn())
end
if _0xDE0F()then return false end
local _0x7BD5=Vector3.new(3864.69,6.74,-1926.21)
if _0x880E==string.char(69,120,105,116)then
task.spawn(invoke,4,string.char(114,101,113,117,101,115,116,69,110,116,114,97,110,99,101),_0x7BD5)
if _0xED34.Zone.waitArrive(zone,1.5,_0x1FCC)then return true end
if _0xDE0F()then return false end
end
local _0x084E=workspace:FindFirstChild(string.char(77,97,112))
local _0x885D=_0x084E and _0x084E:FindFirstChild(string.char(84,101,108,101,112,111,114,116,83,112,97,119,110))
local _0x9B26=_0x885D and _0x885D:FindFirstChild(_0x880E)
if not _0x9B26 then
return false
end
local _0x2148=_0xED34.Zone.doorParts(_0x880E)
local _0x7318=_0x2148[1]
for _0x9A4D,_0x7C8B in ipairs(_0x2148)do
if _0x7C8B:FindFirstChild(string.char(84,111,117,99,104,73,110,116,101,114,101,115,116))then _0x7318=_0x7C8B break end
end
local _0xEA80
if _0x7318 then
_0xEA80=_0x7318.Position
elseif _0x9B26:IsA(string.char(77,111,100,101,108))then
_0xEA80=_0x9B26:GetPivot().Position
end
if not _0xEA80 or _0xEA80.Magnitude<1 then
return false
end
local function _0x5A23()
local _0x083D=getCharacterRoot()
return _0x083D ~=nil and _0xED34.LocalPlayer.Character==_0x1FCC and _0xED34.Zone.of(_0x083D.Position)==zone
end
local _0x256F=_0x880E==string.char(69,110,116,114,97,110,99,101)and Vector3.new(61163.85,5.02,1819.79)or _0x7BD5
local _0x7AC4=flyTo(runId,CFrame.new(_0xEA80+Vector3.new(0,5,0)),abortFn)
if _0x5A23()then return _0xED34.Zone.waitArrive(zone,1,_0x1FCC)end
if not _0x7AC4 or _0xDE0F()then return false end
task.spawn(invoke,4,string.char(114,101,113,117,101,115,116,69,110,116,114,97,110,99,101),_0x256F)
return _0xED34.Zone.waitArrive(zone,4,_0x1FCC)
end
function _0xED34.Zone.use(runId,portal,zone,abortFn)
if portal.door then return _0xED34.Zone.useDoor(runId,portal.door,zone,abortFn)end
local _0x1FCC=_0xED34.LocalPlayer.Character
local function _0xDE0F()
return not isAnyAutomationActive()or _0xED34.LocalPlayer.Character ~=_0x1FCC or(abortFn and abortFn())
end
if _0xDE0F()then return false end
task.spawn(invoke,2,string.char(114,101,113,117,101,115,116,69,110,116,114,97,110,99,101),portal.dest)
if _0xED34.Zone.waitArrive(zone,0.8,_0x1FCC)then return true end
if _0xDE0F()then return false end
pcall(function()_0xED34.LocalPlayer:RequestStreamAroundAsync(portal.at,2)end)
if not flyTo(runId,CFrame.new(portal.at),abortFn)or _0xDE0F()then return false end
task.spawn(invoke,4,string.char(114,101,113,117,101,115,116,69,110,116,114,97,110,99,101),portal.dest)
return _0xED34.Zone.waitArrive(zone,4,_0x1FCC)
end
function _0xED34.Zone.hold()
local _0x083D=getCharacterRoot()
if not _0x083D then return end
_0x083D.CFrame=CFrame.new(61163.85,5.02,1819.79)
_0xED34.Zone.lock,_0xED34.Zone.lockChar=_0x083D.CFrame,_0xED34.LocalPlayer.Character
end
if _0xED34.env.CrystalZoneConn then _0xED34.env.CrystalZoneConn:Disconnect()end
_0xED34.env.CrystalZoneConn=_0xED34.RunService.Heartbeat:Connect(function()
local _0x083D=getCharacterRoot()
local _0x1FCC=_0xED34.LocalPlayer.Character
local _0xAFFA=_0x083D and _0xED34.Zone.of(_0x083D.Position)
if RaidEnabled then _0xED34.Zone.lock=nil end
if not _0xED34.Zone.lock and not RaidEnabled and _0xAFFA==string.char(117,110,100,101,114,119,97,116,101,114)and _0xED34.Zone.last==string.char(115,117,114,102,97,99,101)and _0xED34.Zone.lastChar==_0x1FCC and isAnyAutomationActive()
and(_0x083D.Position-Vector3.new(61163.85,5.02,1819.79)).Magnitude<3000 then
_0xED34.Zone.hold()
end
_0xED34.Zone.last,_0xED34.Zone.lastChar=_0xAFFA,_0x1FCC
ZoneLocked=false
if not _0xED34.Zone.lock then return end
if not _0x083D or not isAnyAutomationActive()or _0xED34.LocalPlayer.Character ~=_0xED34.Zone.lockChar or _0xED34.Zone.of(_0x083D.Position)~=string.char(117,110,100,101,114,119,97,116,101,114)then
_0xED34.Zone.lock=nil
return
end
ZoneLocked=true
_0x083D.CFrame=_0xED34.Zone.lock
_0x083D.AssemblyLinearVelocity=Vector3.zero
if _0xED34.HoverBV then _0xED34.HoverBV.Velocity=Vector3.zero end
end)
function _0xED34.Zone.reset()
local _0x1FCA=_0xED34.LocalPlayer.Character
local _0x3201=getHumanoid()
if not _0x3201 or _0x3201.Health<=0 then return false end
_0x3201.Health=0
local _0xACEF=os.clock()
while isAnyAutomationActive()and os.clock()- _0xACEF<15 do
local _0x083D=getCharacterRoot()
if _0xED34.LocalPlayer.Character ~=_0x1FCA and _0x083D and _0xED34.Zone.of(_0x083D.Position)~=string.char(117,110,100,101,114,119,97,116,101,114)then return true end
task.wait(0.3)
end
return false
end
function isFactoryBlocked()
return FactoryBusy and coroutine.running()~=FactoryThread
end
function travelTo(runId,goalCF,abortFn,speedOverride)
if isFactoryBlocked()then task.wait(0.2)return false end
local _0x397C=getCharacterRoot()
if not _0x397C then return false end
local _0xFE16,_0xBF36=_0xED34.Zone.of(_0x397C.Position),_0xED34.Zone.of(goalCF.Position)
if _0xED34.Zone.lock then
if _0xBF36==string.char(117,110,100,101,114,119,97,116,101,114)then
task.wait(0.2)
return false
end
_0xED34.Zone.lock=nil
ZoneLocked=false
end
if _0xFE16 ~=_0xBF36 then
if os.clock()<_0xED34.Zone.cooldown then
task.wait(0.2)
return false
end
if _0xFE16 ~=string.char(115,117,114,102,97,99,101)then
local _0x2B8C=_0xED34.Zone.use(runId,_0xED34.Zone.portals[_0xFE16].leave,string.char(115,117,114,102,97,99,101),abortFn)
if not _0x2B8C and _0xFE16==string.char(117,110,100,101,114,119,97,116,101,114)and isAnyAutomationActive()and not(abortFn and abortFn())then
_0x2B8C=_0xED34.Zone.reset()
end
if not _0x2B8C then
_0xED34.Zone.cooldown=os.clock()+2
return false
end
end
if _0xBF36 ~=string.char(115,117,114,102,97,99,101)then
if not _0xED34.Zone.use(runId,_0xED34.Zone.portals[_0xBF36].enter,_0xBF36,abortFn)then
_0xED34.Zone.cooldown=os.clock()+2
return false
end
if _0xBF36==string.char(117,110,100,101,114,119,97,116,101,114)then
_0xED34.Zone.hold()
if TeleportActive and TeleportMode==string.char(105,115,108,97,110,100)and not(_0xED34.FarmEnabled or _0xED34.BossFarmEnabled or _0xED34.AutoSecondSeaEnabled)then
TeleportActive=false
stopFly()
return true
end
return false
end
end
end
if _0xBF36==string.char(117,110,100,101,114,119,97,116,101,114)and TeleportActive and TeleportMode==string.char(105,115,108,97,110,100)and not(_0xED34.FarmEnabled or _0xED34.BossFarmEnabled or _0xED34.AutoSecondSeaEnabled)then
TeleportActive=false
stopFly()
return true
end
return flyTo(runId,goalCF,abortFn,speedOverride)
end
function zoneContinue(goalPos)
if _0xED34.Zone.lock and _0xED34.Zone.of(goalPos)==string.char(117,110,100,101,114,119,97,116,101,114)then
local _0x083D=getCharacterRoot()
if _0x083D and _0xED34.Zone.of(_0x083D.Position)==string.char(117,110,100,101,114,119,97,116,101,114)then
_0xED34.Zone.lock=nil
return true
end
end
return false
end
function findNearestMob(mobName)
local _0x397C=getCharacterRoot()
local _0x268C=workspace:FindFirstChild(string.char(69,110,101,109,105,101,115))
if not _0x397C or not _0x268C then return nil end
local _0x5188,_0xB9B4=nil,math.huge
for _0x9A4D,_0x0352 in ipairs(_0x268C:GetChildren())do
if _0x0352:IsA(string.char(77,111,100,101,108))and isAlive(_0x0352)and(not mobName or sameMobName(_0x0352.Name,mobName))then
local _0x441D=getHitPart(_0x0352)
if _0x441D then
local _0xA7B7=(_0x441D.Position - _0x397C.Position).Magnitude
if _0xA7B7<_0xB9B4 then
_0xB9B4=_0xA7B7
_0x5188=_0x0352
end
end
end
end
return _0x5188
end
function findIceAdmiral()
local _0x268C=workspace:FindFirstChild(string.char(69,110,101,109,105,101,115))
if _0x268C then
for _0x9A4D,_0x4312 in ipairs(_0x268C:GetChildren())do
if _0x4312:IsA(string.char(77,111,100,101,108))and string.find(string.lower(_0x4312.Name),string.char(105,99,101,32,97,100,109,105,114,97,108),1,true)and isAlive(_0x4312)then
return _0x4312
end
end
end
return nil
end
function hasValidCombatTarget(_0x7318)
return _0x7318 ~=nil and _0x7318.Parent ~=nil and isAlive(_0x7318)
end
function equipWeapon(_0x7318)
local _0x20E5=_0x7318 or _0xED34.AttackTarget
if not hasValidCombatTarget(_0x20E5)then
return false
end
local _0x01A1,_0x33E4=getCharacterRoot(),getHitPart(_0x20E5)
if not _0x01A1 or not _0x33E4 then return false end
local _0xA3D8=Vector3.new(_0xED34.FarmOffsetX,_0xED34.FarmHeightOffset,_0xED34.FarmOffsetZ).Magnitude
if(_0x01A1.Position - _0x33E4.Position).Magnitude>_0xA3D8+10 then return false end
local _0x1FCC=_0xED34.LocalPlayer.Character
local _0x30B6=_0xED34.LocalPlayer:FindFirstChild(string.char(66,97,99,107,112,97,99,107))
if not _0x1FCC or not _0x30B6 then return false end
local _0x3201=_0x1FCC:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if not _0x3201 then return false end
local _0xB6E7=string.lower(MasteryEnabled and _0xED34.FarmEnabled and masteryWeapon() or _0xED34.SelectedToolTip)
for _0x9A4D,_0xCA6A in ipairs(_0x1FCC:GetChildren())do
if _0xCA6A:IsA(string.char(84,111,111,108))and string.lower(tostring(_0xCA6A.ToolTip))==_0xB6E7 then
return true
end
end
local _0xAFFA=os.clock()
if _0xAFFA - _0xED34.LastEquip<0.2 then return false end
_0xED34.LastEquip=_0xAFFA
for _0x9A4D,_0xCA6A in ipairs(_0x30B6:GetChildren())do
if _0xCA6A:IsA(string.char(84,111,111,108))and string.lower(tostring(_0xCA6A.ToolTip))==_0xB6E7 then
Equip.tool(_0xCA6A)
return true
end
end
return false
end
_0xED34.PosMon=nil
_0xED34.NameM=nil
_0xED34.lastBringErr=0
_0xED34.BringRange=math.hugeSimRadius=5000EverOwned=setmetatable({},{__mode=string.char(107)})
ClaimedOnce=setmetatable({},{__mode=string.char(107)})SimAsked=setmetatable({},{__mode=string.char(107)})LastSimRequest=0
SimConfig={
Radius=5000,
RequestCooldown=0.12,
ReclaimCooldown=0.45,
MaxBringPerTick=12,
BringSnapDist=2.5,
}
OwnedCache=setmetatable({},{__mode=string.char(107)})
ClaimCooldown=setmetatable({},{__mode=string.char(107)})
if _0xED34.env.CrystalSimConn then _0xED34.env.CrystalSimConn:Disconnect()end
function getMobRoot(_0x0352)
if not _0x0352 or not _0x0352.Parent then return nil end
return _0x0352:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))or getHitPart(_0x0352)
end
function isMobBlacklisted(_0x0352)
local _0xF0F3=Blacklist and Blacklist[_0x0352]
return _0xF0F3~=nil and _0xF0F3>os.clock()
end
function setMobCollision(_0x0352,enabled)
for _0x9A4D,_0x7C8B in ipairs(_0x0352:GetDescendants())do
if _0x7C8B:IsA(string.char(66,97,115,101,80,97,114,116))and _0x7C8B.Name~=string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)then
_0x7C8B.CanCollide=enabled
end
end
end
function requestSim(force)
local _0xAFFA=os.clock()
if not force and(_0xAFFA-LastSimRequest)<SimConfig.RequestCooldown then return end
LastSimRequest=_0xAFFA
local _0x80F9=_0xED34.LocalPlayer
if not _0x80F9 then return end
if sethiddenproperty then
pcall(sethiddenproperty,_0x80F9,string.char(83,105,109,117,108,97,116,105,111,110,82,97,100,105,117,115),SimConfig.Radius)
pcall(sethiddenproperty,_0x80F9,string.char(77,97,120,83,105,109,117,108,97,116,105,111,110,82,97,100,105,117,115),SimConfig.Radius)
end
pcall(function()
_0x80F9.SimulationRadius=SimConfig.Radius
_0x80F9.MaxSimulationRadius=SimConfig.Radius
end)
end
function trySetNetworkOwner(_0x441D)
if not _0x441D or not _0x441D.Parent then return false end
if setnetworkowner then
if pcall(setnetworkowner,_0x441D,_0xED34.LocalPlayer)then return true end
if pcall(setnetworkowner,_0x441D,true)then return true end
end
if sethiddenproperty then
pcall(sethiddenproperty,_0x441D,string.char(78,101,116,119,111,114,107,73,115,83,108,101,101,112,105,110,103),false)
end
return false
end
function claimMob(_0x0352)
local _0x441D=getMobRoot(_0x0352)
if not _0x441D then return end
requestSim(true)
trySetNetworkOwner(_0x441D)
end
_0xED34.env.CrystalSimLoop=(_0xED34.env.CrystalSimLoop or 0)+1
_0xED34.simLoopId=_0xED34.env.CrystalSimLoop
task.spawn(function()
local _0x268C=workspace:WaitForChild(string.char(69,110,101,109,105,101,115),60)
if not _0x268C or _0xED34.env.CrystalSimLoop~=_0xED34.simLoopId then return end
_0xED34.env.CrystalSimConn=_0x268C.ChildAdded:Connect(function(_0x0352)
if _0xED34.env.CrystalSimLoop~=_0xED34.simLoopId or not _0x0352:IsA(string.char(77,111,100,101,108))then return end
task.defer(function()
if _0x0352.Parent then ownsMob(_0x0352)end
end)
end)
for _0x9A4D,_0x0352 in ipairs(_0x268C:GetChildren())do
if _0x0352:IsA(string.char(77,111,100,101,108))and ownsMob then ownsMob(_0x0352)end
end
end)
_0xED34.FirstMobPos=nil
_0xED34.Gathered=setmetatable({},{__mode=string.char(107)})
OrigCF=setmetatable({},{__mode=string.char(107)})
Blacklist=setmetatable({},{__mode=string.char(107)})
HitWatch=setmetatable({},{__mode=string.char(107)})
NoHitTimeout=4
BlacklistTime=10
function isEnemyMob(model)
if not model or not model:IsA(string.char(77,111,100,101,108))then return false end
local _0x268C=workspace:FindFirstChild(string.char(69,110,101,109,105,101,115))
if not _0x268C or model.Parent ~=_0x268C then return false end
if _0xED34.Players:GetPlayerFromCharacter(model)then return false end
return isAlive(model)
end
function anchorFirst(_0x7573)
if AnchoredFirst and AnchoredFirst~=_0x7573 then AnchoredFirst.Anchored=false end
AnchoredFirst=_0x7573
if _0x7573 then _0x7573.Anchored=true end
end
function clearPullState()
anchorFirst(nil)
table.clear(_0xED34.Gathered)
FirstMob=nil
_0xED34.FirstMobPos=nil
HoldCF=nil
end
if _0xED34.env.CrystalOwnConn then _0xED34.env.CrystalOwnConn:Disconnect()enddo
local _0xA120=true
_0xED34.env.CrystalOwnConn={Disconnect=function()_0xA120=false end}
local function _0xBC71()
if not(_0xED34.FarmEnabled or _0xED34.BossFarmEnabled)then return end
for _0x0352 in pairs(_0xED34.Gathered)do
if _0x0352~=FirstMob and _0x0352.Parent then ownsMob(_0x0352)endend
end
task.spawn(function()
while _0xA120 do
pcall(_0xBC71)
task.wait(0.1)
end
end)
end
function ownsMob(_0x0352)
local _0x3201=_0x0352:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0x441D=_0x0352:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if not _0x441D or(_0x3201 and _0x3201.Health<=0)then return nil end
local _0x2B8C,_0xD97D
if isnetworkowner then _0x2B8C,_0xD97D=pcall(isnetworkowner,_0x441D)end
if _0x2B8C and _0xD97D then
EverOwned[_0x0352]=true
ClaimedOnce[_0x0352]=true
SimAsked[_0x0352]=nilreturn true
end
if not ClaimedOnce[_0x0352]thenClaimedOnce[_0x0352]=true
claimMob(_0x0352)
elseif EverOwned[_0x0352]and not SimAsked[_0x0352]thenSimAsked[_0x0352]=true
claimMob(_0x0352)
end
if _0x2B8C then return false end
return nil
endrequestSim(true)
task.defer(function()
local _0x268C=workspace:WaitForChild(string.char(69,110,101,109,105,101,115),60)
if not _0x268C then return end
for _0x9A4D,_0x0352 in ipairs(_0x268C:GetChildren())do
if _0x0352:IsA(string.char(77,111,100,101,108))then pcall(ownsMob,_0x0352)end
end
end)
function canPull(_0x0352)
return ownsMob(_0x0352)==true
endfunction inQuestArea(_0xF7C3)
if not(_0xED34.FarmEnabled and _0xED34.FarmCfg.Mode~=string.char(78,101,97,114,101,115,116)and FarmAnchor)then return true end
return(_0xF7C3-FarmAnchor).Magnitude<=3000
end
function getAliveMobs(mobName)
local _0x9FF5={}
local _0x268C=workspace:FindFirstChild(string.char(69,110,101,109,105,101,115))
if not _0x268C then return _0x9FF5 end
for _0x9A4D,_0x0352 in ipairs(_0x268C:GetChildren())do
if isEnemyMob(_0x0352)and sameMobName(_0x0352.Name,mobName)and getHitPart(_0x0352)
and(mobName~=_0xED34.NameM or inQuestArea(getHitPart(_0x0352).Position))
and not(Blacklist[_0x0352] and Blacklist[_0x0352]>os.clock())then
_0x9FF5[#_0x9FF5+1]=_0x0352
learnSpawn(mobName,_0x0352)
end
end
return _0x9FF5
end
function pickTarget(mobName)
local _0x397C=getCharacterRoot()
if not _0x397C then return nil,false end
local _0xAA17=getAliveMobs(mobName)
local _0xE24B=FirstMob
if not(_0xE24B and isEnemyMob(_0xE24B)and sameMobName(_0xE24B.Name,mobName)and getHitPart(_0xE24B)
and inQuestArea(getHitPart(_0xE24B).Position)
and not(Blacklist[_0xE24B] and Blacklist[_0xE24B]>os.clock()))then
FirstMob=nil
_0xE24B=nil
local _0xCDC7={}
for _0x9A4D,_0x0352 in ipairs(_0xAA17)do
if _0xED34.Gathered[_0x0352]then _0xCDC7[#_0xCDC7+1]=_0x0352 end
end
if #_0xCDC7==0 then
clearPullState()
BatchStart=os.clock()
_0xCDC7=_0xAA17
end
local _0xD97D={}
for _0x9A4D,_0x0352 in ipairs(_0xCDC7)do
if canPull(_0x0352)then _0xD97D[#_0xD97D+1]=_0x0352 end
end
if #_0xD97D>0 then _0xCDC7=_0xD97D end
local _0x9932=math.huge
for _0x9A4D,_0x0352 in ipairs(_0xCDC7)do
local _0xA7B7=(getHitPart(_0x0352).Position - _0x397C.Position).Magnitude
if _0xA7B7<_0x9932 then
_0xE24B,_0x9932=_0x0352,_0xA7B7
end
end
if not _0xE24B then return nil,false end
FirstMob=_0xE24B
_0xED34.FirstMobPos=getHitPart(_0xE24B).Position
local _0x7573=_0xE24B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0x7573 then
OrigCF[_0xE24B]=OrigCF[_0xE24B] or _0x7573.CFrame
HoldCF=_0x7573.CFrame
end
end
_0xED34.Gathered[_0xE24B]=_0xED34.Gathered[_0xE24B] or os.clock()
for _0x9A4D,_0x0352 in ipairs(_0xAA17)do
if _0x0352 ~=_0xE24B then
if canPull(_0x0352)and(_0xED34.Gathered[_0x0352]or(getHitPart(_0x0352).Position-getHitPart(_0xE24B).Position).Magnitude<=_0xED34.BringRange)then
_0xED34.Gathered[_0x0352]=_0xED34.Gathered[_0x0352] or os.clock()
else
end
end
end
return _0xE24B,false
end
function BringMobs(_0x7318,_0x4B78,range)
local _0xCD5A=_0x7318 and isEnemyMob(_0x7318)and _0x7318:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if not _0xCD5A then return end
anchorFirst(_0xCD5A)local _0xB4A1=_0xCD5A.CFrame
for _0x9A4D,_0xBE4C in pairs(workspace.Enemies:GetChildren())do
local _0x3201=_0xBE4C~=_0x7318 and _0xBE4C:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0x7573=_0x3201 and _0xBE4C:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0x7573 and _0x3201.Health>0 and not(Blacklist[_0xBE4C] and Blacklist[_0xBE4C]>os.clock())
and(_0x7573.Position-_0xB4A1.Position).Magnitude<=(range or math.huge)then
for _0x9A4D,_0x880E in ipairs(_0x4B78)do
if sameMobName(_0xBE4C.Name,_0x880E)then
if canPull(_0xBE4C)thenOrigCF[_0xBE4C]=OrigCF[_0xBE4C] or _0x7573.CFrame
_0xED34.Gathered[_0xBE4C]=_0xED34.Gathered[_0xBE4C] or os.clock()
_0x7573.CanCollide=false
_0x7573.CFrame=_0xB4A1
end
break
end
end
end
end
end
function restoreMob(_0x0352)
local _0x7573=_0x0352:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
HitWatch[_0x0352]=nil
_0xED34.Gathered[_0x0352]=nil
Blacklist[_0x0352]=os.clock()+BlacklistTime
if _0x0352==FirstMob then
clearPullState()
end
end
function checkNoHit()
local _0x397C=getCharacterRoot()
if not _0x397C or not hasToolEquipped()then return end
local _0xAFFA=os.clock()
local _0x861C={}
for _0x0352 in pairs(_0xED34.Gathered)do _0x861C[_0x0352]=true end
if FirstMob then _0x861C[FirstMob]=true end
if _0xED34.AttackTarget then _0x861C[_0xED34.AttackTarget]=true end
for _0x0352 in pairs(_0x861C)do
local _0x3201=isEnemyMob(_0x0352)and _0x0352:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0x441D=_0x3201 and getHitPart(_0x0352)
if not _0x441D or _0x0352==SkipMob or(_0x441D.Position - _0x397C.Position).Magnitude>_0xED34.AttackRange thenHitWatch[_0x0352]=nil
else
local _0xC519=HitWatch[_0x0352]
if not _0xC519 or _0x3201.Health<_0xC519.hp then
HitWatch[_0x0352]={hp=_0x3201.Health,_0x030A=_0xAFFA}
elseif _0xAFFA - _0xC519.since>NoHitTimeout and not(MasteryEnabled and MasteryFinishing)then
restoreMob(_0x0352)
end
end
end
end
_0xED34.CharAddedConn=_0xED34.LocalPlayer.CharacterAdded:Connect(function(_0x1FCC)
_0xED34.HoverBV=nil
_0xED34.IsFlying=false
_0xED34.AttackTarget=nil
_0xED34.NameM=nil
_0xED34.PosMon=nil
_0xED34.SecondSeaBusyKey=false
clearPullState()
rebuildCharParts(_0x1FCC)
_0xED34.LastEquip=0
_0x1FCC:WaitForChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116),10)
task.wait(0.5)
if _0xED34.FarmEnabled or _0xED34.AutoSecondSeaEnabled or AutoThirdSeaEnabled or _0xED34.BossFarmEnabled then
setFlyHighlight(true)
end
end)if _0xED34.env.CrystalFollowFirst then _0xED34.env.CrystalFollowFirst:Disconnect()end
_0xED34.env.CrystalFollowFirst=game:GetService(string.char(82,117,110,83,101,114,118,105,99,101)).Heartbeat:Connect(function()
if not(_0xED34.FarmEnabled and _0xED34.BringMobEnabled)then return end
if ZoneLocked or _0xED34.IsFlying then return end
if not(_0xED34.FarmCfg.Mode==string.char(78,101,97,114,101,115,116)or hasActiveQuest())then return endif not(FirstMob and isEnemyMob(FirstMob))and _0xED34.NameM then pickTarget(_0xED34.NameM)endlocal _0xE24B=FirstMob
if not(_0xE24B and isEnemyMob(_0xE24B))then return end
local _0x397C,_0x441D=getCharacterRoot(),getHitPart(_0xE24B)
if not _0x397C or not _0x441D then return end
_0xED34.AttackTarget=_0xE24Blocal _0xC8BB=_0x441D.Position+farmOffset()
if(_0x397C.Position-_0xC8BB).Magnitude>100 then return endFollowFirstAt,HoldGoal=os.clock(),nil
if _0xED34.HoverBV then _0xED34.HoverBV.Velocity=Vector3.zero end
_0x397C.CFrame=_0x397C.CFrame.Rotation+_0xC8BB
_0x397C.AssemblyLinearVelocity=Vector3.zero
end)
_0xED34.bringLoopId=(_0xED34.env.CrystalBringLoop or 0)+1
_0xED34.env.CrystalBringLoop=_0xED34.bringLoopId
task.spawn(function()
local _0x7CA4=0
while _0xED34.env.CrystalBringLoop==_0xED34.bringLoopId do
if _0xED34.FarmEnabled and _0xED34.BringMobEnabled then
local _0x2B8C,_0x818C=pcall(function()
local _0x880E,_0x4B78=_0xED34.NameM,{_0xED34.NameM}
if _0xED34.FarmCfg.Mode==string.char(78,101,97,114,101,115,116)thenlocal _0x4F94=(FirstMob and isEnemyMob(FirstMob)and FirstMob)
or(_0xED34.AttackTarget and isEnemyMob(_0xED34.AttackTarget)and _0xED34.AttackTarget)
or findNearestMob(nil)
_0x880E,_0x4B78=_0x4F94 and _0x4F94.Name,{}
local _0x268C=workspace:FindFirstChild(string.char(69,110,101,109,105,101,115))
for _0x9A4D,_0x0352 in ipairs(_0x268C and _0x268C:GetChildren()or{})do
_0x4B78[#_0x4B78+1]=_0x0352.Name
end
end
if not _0x880E then return end
pickTarget(_0x880E)
local _0x35FB=FirstMob and _0xED34.Gathered[FirstMob] and isEnemyMob(FirstMob)
and FirstMob:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
_0xED34.PosMon=_0x35FB and _0x35FB.CFrame or nil
if _0x35FB then BringMobs(FirstMob,_0x4B78,_0xED34.BringRange)endend)
if not _0x2B8C and os.clock()-_0x7CA4>=5 then
_0x7CA4=os.clock()
warn(string.char(91,67,114,121,115,116,97,108,93,32,98,114,105,110,103,32,109,111,98,32,101,114,114,111,114,58),_0x818C)
end
else
anchorFirst(nil)end
task.wait()
end
end)
function hasToolEquipped()
local _0x1FCC=_0xED34.LocalPlayer.Character
return _0x1FCC ~=nil and _0x1FCC:FindFirstChildOfClass(string.char(84,111,111,108))~=nil
end
function collectTargets(mobName, includeMobs)
local _0x397C = getCharacterRoot()
local _0x268C = workspace:FindFirstChild(string.char(69,110,101,109,105,101,115))
if not _0x397C then return nil end
local _0x948C = _0x397C.Position
local _0xC4FB = {}
if _0x268C and includeMobs ~= false then
for _0x9A4D, _0x0352 in ipairs(_0x268C:GetChildren()) do
if _0x0352:IsA(string.char(77,111,100,101,108)) and (not mobName or sameMobName(_0x0352.Name, mobName)) and isAlive(_0x0352) then
local _0x441D = getHitPart(_0x0352)
if _0x441D then
local _0xA7B7 = (_0x441D.Position - _0x948C).Magnitude
if _0xA7B7 <= _0xED34.AttackRange then
local _0x3201 = _0x0352:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
_0xC4FB[#_0xC4FB + 1] = { _0x0352 = _0x0352, _0x441D = _0x441D, _0x174F = _0xA7B7, hp = _0x3201 and _0x3201.Health or math.huge }
end
end
end
end
end
if #_0xC4FB == 0 then return nil end
table.sort(_0xC4FB, function(a, _0xFA12) return a.dist < _0xFA12.dist end)TargetRound = (TargetRound or 0) + 1
local _0x8A7A = {}
for _0xD33D = 1, #_0xC4FB do
_0x8A7A[_0xD33D] = _0xC4FB[(TargetRound + _0xD33D - 2) % #_0xC4FB + 1]
end
return _0x8A7A
end
_0xED34.ComboIndex=0
GunLastShot=0
GunLastDebug=0
function gunAttackRemotes(_0x441D,force)
if not _0x441D or not _0x441D.Parent then return false end
if not force and os.clock()-GunLastShot<0.25 then return false end
local _0xBA03=_0xED34.Net:FindFirstChild(string.char(82,69,47,83,104,111,111,116,71,117,110,69,118,101,110,116))
if not _0xBA03 then return false end
GunLastShot=os.clock()
return(pcall(function()_0xBA03:FireServer(_0x441D.Position,{_0x441D})end))
end
MaxHitsPerCall=10HitSender,HitSenderTriedAt=nil,-math.huge
_0xED34.ComboIndex,PrimaryIndex=0,0
function getHitSender()
if HitSender or os.clock()-HitSenderTriedAt<5 then return HitSender end
HitSenderTriedAt=os.clock()
local _0x3953=_0xED34.ReplicatedStorage:FindFirstChild(string.char(71,108,111,98,97,108))
local _0x934C=_0x3953 and needModule(_0x3953)
if type(_0x934C)==string.char(116,97,98,108,101)and type(_0x934C.SendHitsToServer)==string.char(102,117,110,99,116,105,111,110)then
HitSender=_0x934C.SendHitsToServer
else
local _0x2B8C,_0x3148=pcall(function()return(getsenv or getmenv)(_0xED34.Net)._G.SendHitsToServer end)
if _0x2B8C and type(_0x3148)==string.char(102,117,110,99,116,105,111,110)then HitSender=_0x3148 end
end
return HitSender
end
function toExtra(_0x9FF5,_0xA9BA)
local _0x1773={}
for _0xD33D,_0x5F2B in ipairs(_0x9FF5)do
if _0xD33D~=_0xA9BA then _0x1773[#_0x1773+1]={_0x5F2B.mob,_0x5F2B.part}end
end
return _0x1773
end
LastSwingAt,LastPlayerSwingAt=-math.huge,-math.huge
function swing(_0x3B54)
if not _0x3B54 then return false end
local _0x94B2 = {}
for _0x9A4D, _0x5F2B in ipairs(_0x3B54) do
if _0x5F2B.part and _0x5F2B.part:IsDescendantOf(workspace) and isAlive(_0x5F2B.mob) then
_0x94B2[#_0x94B2 + 1] = _0x5F2B
end
end
if #_0x94B2 == 0 then return false endif os.clock() - LastSwingAt < _0xED34.AttackCfg.DelayMs / 1000 * 0.9 then return true end
LastSwingAt = os.clock()
local _0x92FB = getHitSender()
_0xED34.ComboIndex = _0xED34.ComboIndex % 3 + 1
local _0x2B8C = false
for _0xFE16 = 1, #_0x94B2, MaxHitsPerCall do
local _0x681C = _0x94B2[_0xFE16].part
local _0x1773 = {}
for _0xB28A = _0xFE16 + 1, math.min(_0xFE16 + MaxHitsPerCall - 1, #_0x94B2) do
_0x1773[#_0x1773 + 1] = { _0x94B2[_0xB28A].mob, _0x94B2[_0xB28A].part }
end
local _0x4CC8 = pcall(function()
_0xED34.RegisterAttack:FireServer(0.5, _0xED34.ComboIndex)
if not (_0x92FB and pcall(_0x92FB, _0x681C, _0x1773)) then
_0xED34.RegisterHit:FireServer(_0x681C, _0x1773, nil, _0xED34.HitToken)
end
end)
_0x2B8C = _0x2B8C or _0x4CC8
end
return _0x2B8C
end
function FastAttack()
local _0x1FCC = _0xED34.LocalPlayer.Character
local _0x397C = getCharacterRoot()
if not _0x1FCC or not _0x397C then return false end
if not _0x1FCC:FindFirstChildOfClass(string.char(84,111,111,108)) then return false end
if os.clock() - (NetCheckedAt or -math.huge) > 5 then
NetCheckedAt = os.clock()
local _0xF4BC = _0xED34.ReplicatedStorage:FindFirstChild(string.char(77,111,100,117,108,101,115))
NetOk = _0xF4BC ~= nil and _0xF4BC:FindFirstChild(string.char(78,101,116)) == _0xED34.Net
end
if not NetOk or not workspace:FindFirstChild(string.char(69,110,101,109,105,101,115)) then return false end
local _0x5F2B = _0xED34.AttackTarget
local _0x145F = _0x5F2B ~= nil and _0x5F2B.Parent ~= nil and isAlive(_0x5F2B)
if _0x145F and _0x1FCC:FindFirstChildOfClass(string.char(84,111,111,108)).ToolTip ==string.char(71,117,110)then
return gunAttackRemotes(getHitPart(_0x5F2B))
end
local _0x3B54 = collectTargets(nil, _0x145F)
if not _0x3B54 then return false end
local _0x541B = _0xED34.AttackCfg.Fast and _0xED34.MultiAttack.Burst or 1
for _0x9A4D = 1, _0x541B do
swing(_0x3B54)
end
return true
end
_0xED34.attackLoopId = (_0xED34.env.CrystalAttackLoop or 0) + 1
_0xED34.env.CrystalAttackLoop = _0xED34.attackLoopId
task.spawn(function()
local _0xF7BA = 0
while _0xED34.env.CrystalAttackLoop == _0xED34.attackLoopId do
local _0x2B8C, _0x818C = pcall(function()
if HopBusy then return endif not(_0xED34.FarmEnabled or _0xED34.BossFarmEnabled or _0xED34.AutoSecondSeaEnabled or AutoThirdSeaEnabled
or AutoSaberEnabled or RaidEnabled or AutoRengokuEnabled or SwordActive or EventActive or FactoryActive)then return endlocal _0x01A1 = getCharacterRoot()
local _0x441D = hasValidCombatTarget(_0xED34.AttackTarget) and getHitPart(_0xED34.AttackTarget)
if not _0x01A1 or not _0x441D then return end
local _0xF92A = Vector3.new(_0xED34.FarmOffsetX, _0xED34.FarmHeightOffset, _0xED34.FarmOffsetZ).Magnitude + 20
if (_0x01A1.Position - _0x441D.Position).Magnitude > _0xF92A then return end
if MasteryEnabled and _0xED34.FarmEnabled and hasValidCombatTarget(_0xED34.AttackTarget) then
masteryAttack()
return
end
if _0xED34.AttackTarget and not _0xED34.SecondSeaBusyKey then equipWeapon(_0xED34.AttackTarget) end
local _0x1FCC = _0xED34.LocalPlayer.Character
local _0xCA6A = _0x1FCC and _0x1FCC:FindFirstChildOfClass(string.char(84,111,111,108))
if not _0xCA6A then return endlocal _0x1C47 = nil
if _0xED34.FarmEnabled and _0xED34.FarmCfg.Mode ~=string.char(78,101,97,114,101,115,116)and not (_0xED34.BossFarmEnabled or _0xED34.AutoSecondSeaEnabled or AutoThirdSeaEnabled
or AutoSaberEnabled or RaidEnabled or AutoRengokuEnabled or SwordActive or EventActive or FactoryActive) then
if not _0xED34.NameM then return end
_0x1C47 = _0xED34.NameM
end
local _0x3B54 = collectTargets(_0x1C47, true)
if not _0x3B54 then return end
if _0xCA6A.ToolTip ==string.char(71,117,110)then
gunTap()
else
for _0x9A4D=1,getBurstCount() do swing(_0x3B54) end
end
end)
if not _0x2B8C and os.clock() - _0xF7BA > 5 then
_0xF7BA = os.clock()
warn(string.char(91,67,114,121,115,116,97,108,93,32,97,116,116,97,99,107,32,108,111,111,112,32,101,114,114,111,114,58), _0x818C)
end
local _0x50ED = _0xED34.AttackCfg.Fast and math.max(_0xED34.AttackCfg.DelayMs / 1000, 0.03) or 0.5
local _0xACEF = os.clock()
repeat task.wait() until os.clock() - _0xACEF >= _0x50ED
end
end)
_0xED34.SeaLockedUntil={}
function tryTravelToExpectedSea(_0xC252)
return false
end
function nearestFarmStep(_0xC252)
local _0x397C=getCharacterRoot()
local _0x3201=getHumanoid()
if not _0x397C or not _0x3201 or _0x3201.Health<=0 then return end
_0xED34.FarmMobName=nil
_0xED34.NameM=nil
_0xED34.PosMon=nil
local _0x0352=_0xED34.AttackTargetif not(_0x0352 and _0x0352.Parent and isEnemyMob(_0x0352)and getHitPart(_0x0352))
or(Blacklist[_0x0352] and Blacklist[_0x0352]>os.clock())then
_0x0352=findNearestMob(nil)
end
local _0x441D=_0x0352 and getHitPart(_0x0352)
if not _0x441D or(Blacklist[_0x0352] and Blacklist[_0x0352]>os.clock())then
_0xED34.AttackTarget=nil
return
end
setNoclip(true)
ensureHoverVelocity(_0x397C)
_0xED34.AttackTarget=_0x0352
equipWeapon(_0x0352)
local _0xA2A8=CFrame.new(_0x441D.Position+farmOffset())
Combat.approach(_0xA2A8,4,function()
return not _0xED34.FarmEnabled or _0xC252~=_0xED34.FarmRun or not isAlive(_0x0352)or _0xED34.FarmCfg.Mode~=string.char(78,101,97,114,101,115,116)end)
end
function farmLoopInner(_0xC252)
while _0xED34.FarmEnabled and _0xC252==_0xED34.FarmRun do
if FactoryBusy or BoltPending then
if os.clock()-(_0xED34.env.CrystalPauseLog or 0)>10 then
_0xED34.env.CrystalPauseLog=os.clock()
warn(string.char(91,67,114,121,115,116,97,108,93,32,224,184,159,224,184,178,224,184,163,224,185,140,224,184,161,224,184,150,224,184,185,224,184,129,224,184,158,224,184,177,224,184,129,58,32)..(BoltPending andstring.char(224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,184,151,224,184,179,224,185,128,224,184,132,224,184,167,224,184,170,32,69,108,101,99,116,114,111)orstring.char(224,185,130,224,184,163,224,184,135,224,184,135,224,184,178,224,184,153,47,65,117,116,111,32,71,101,116,32,224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,184,151,224,184,179,224,184,135,224,184,178,224,184,153)))
end
end
if FactoryBusy then task.wait(0.3)continue end
if _0xED34.FarmCfg.Mode==string.char(78,101,97,114,101,115,116)then
nearestFarmStep(_0xC252)
task.wait()
continue
end
if tryTravelToExpectedSea(_0xC252)then
task.wait(1)
continue
end
local _0x81AE=getQuestForLevel()
_0xED34.FarmMobName=_0x81AE and _0x81AE.MobName or nil
_0xED34.NameM=_0xED34.FarmMobName
local _0x2CC3=_0x81AE and getQuestEntry(_0x81AE.QuestName)
FarmAnchor=_0x81AE and((_0x2CC3 and _0x2CC3.Pos)or _0xED34.QuestGoalCache[_0x81AE.QuestName])or nil
if LastPullMobName ~=_0xED34.NameM then
LastPullMobName=_0xED34.NameM
clearPullState()
end
local _0x397C=getCharacterRoot()
local _0x3201=getHumanoid()
if _0x397C and _0x3201 and _0x3201.Health>0 and _0x81AE then
setNoclip(true)
ensureHoverVelocity(_0x397C)
local _0x0577=_0x81AE.QuestName ..string.char(58).. tostring(_0x81AE.QuestId)
local _0x46B6=hasActiveQuest()
if _0xED34.ActiveQuestKey and _0xED34.ActiveQuestKey ~=_0x0577 and _0x46B6 then
invoke(3,string.char(65,98,97,110,100,111,110,81,117,101,115,116))
_0xED34.ActiveQuestKey=nil
invalidateQuestCache()
task.wait(0.4)
_0x46B6=hasActiveQuest(true)
end
if _0x46B6 and _0x81AE.QuestName ~=string.char(77,97,114,105,110,101,81,117,101,115,116,51)and(_0xED34.QuestMismatchCount[_0x0577] or 0)<2 and os.clock()- _0xED34.LastMismatchCheck>1
and(_0xED34.ActiveQuestKey ~=_0x0577 or os.clock()- _0xED34.LastQuestAttempt>5)then
_0xED34.LastMismatchCheck=os.clock()
if not questTextMatches(_0x81AE)then
_0xED34.QuestMismatchCount[_0x0577]=(_0xED34.QuestMismatchCount[_0x0577] or 0)+1
invoke(3,string.char(65,98,97,110,100,111,110,81,117,101,115,116))
_0xED34.ActiveQuestKey=nil
invalidateQuestCache()
task.wait(0.4)
_0x46B6=hasActiveQuest(true)
end
end
if not _0x46B6 then
_0xED34.AttackTarget=nil
_0xED34.PosMon=nil
_0xED34.ActiveQuestKey=nil
local _0xC8BB=getQuestNpcDirectGoal(_0x81AE)
logDest(string.char(224,184,163,224,184,177,224,184,154,224,185,128,224,184,132,224,184,167,224,184,170,32)..quest.QuestName,_0xC8BB)
if _0xC8BB then
while _0xED34.FarmEnabled and _0xC252==_0xED34.FarmRun and not hasActiveQuest()do
local _0x949B=getCharacterRoot()
if not _0x949B then break end
_0xC8BB=getQuestNpcDirectGoal(_0x81AE)or _0xC8BB
local _0x8F72=(_0x949B.Position - _0xC8BB).Magnitude
if _0x8F72>3 then
Move.to(CFrame.new(_0xC8BB),function()
return not _0xED34.FarmEnabled or _0xC252 ~=_0xED34.FarmRun or hasActiveQuest()
end)
else
ensureHoverVelocity(_0x949B)
_0x949B.AssemblyLinearVelocity=Vector3.zero
break
end
task.wait()
end
local _0xA741=getCharacterRoot()
local _0x6230=_0xA741 and(_0xA741.Position - _0xC8BB).Magnitude<=30
if _0x6230 and not _0xED34.QuestIslandSince[_0x0577] then
_0xED34.QuestIslandSince[_0x0577]=os.clock()
end
local _0xC3DE=_0xED34.QuestIslandSince[_0x0577] and os.clock()- _0xED34.QuestIslandSince[_0x0577]>0.5
if _0xED34.FarmEnabled and _0xC252==_0xED34.FarmRun and(_0x6230 or _0xC3DE)and(os.clock()- _0xED34.LastQuestAttempt)>_0xED34.QuestRetryDelay then
_0xED34.LastQuestAttempt=os.clock()
_0xED34.QuestNpcVisited[_0x0577]=true
invoke(3,string.char(83,116,97,114,116,81,117,101,115,116),_0x81AE.QuestName,_0x81AE.QuestId)
_0xED34.QuestIslandSince[_0x0577]=nil
_0xED34.ActiveQuestKey=_0x0577
invalidateQuestCache()
_0xED34.QuestStartFails+=1
if _0xED34.QuestStartFails>=3 and not _0xED34.QuestDetectBroken then
_0xED34.QuestDetectBroken=true
end
task.wait(0.05)
end
end
_0x46B6=hasActiveQuest(true)
else
_0xED34.ActiveQuestKey=_0xED34.ActiveQuestKey or _0x0577
end
if _0xED34.FarmEnabled and _0xC252==_0xED34.FarmRun and not _0x46B6 then
_0xED34.AttackTarget=nil
_0xED34.PosMon=nil
end
if _0xED34.FarmEnabled and _0xC252==_0xED34.FarmRun and _0x46B6 then
local _0x0352=pickTarget(_0x81AE.MobName)
local _0x0E56=_0x0352 and getHitPart(_0x0352)
if _0x0352 and _0x0E56 then
_0x397C=getCharacterRoot()
if _0x397C thenlocal _0xE758,_0xAFFA=_0x0E56.Position,os.clock()
if HoverMob==_0x0352 and(_0xE758-HoverAim).Magnitude>15 then
AwaySince=AwaySince or _0xAFFA
if _0xAFFA-AwaySince<1.5 then _0xE758=HoverAim else HoverAim,AwaySince=_0xE758,nil end
else
HoverMob,HoverAim,AwaySince=_0x0352,_0xE758,nil
end
local _0x5987=_0xE758+farmOffset()
logDest(string.char(224,184,149,224,184,181,224,184,161,224,184,173,224,184,153,32)..mob.Name,_0x5987)
local _0x9A4D,_0x45A8,_0x9A4D=_0x397C.CFrame:ToEulerAnglesYXZ()
local _0xA2A8=CFrame.new(_0x5987)*CFrame.Angles(0,_0x45A8,0)
local _0x174F=(_0x397C.Position - _0x5987).Magnitude
_0xED34.AttackTarget=_0x0352
LastMobSeen=LastMobSeen or{}
LastMobSeen[_0x81AE.MobName]={_0xF7C3=_0x0E56.Position,_0x5F2B=os.clock()}
local _0x35FB=FirstMob and _0xED34.Gathered[FirstMob] and isEnemyMob(FirstMob)
and FirstMob:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
_0xED34.PosMon=_0x35FB and _0x35FB.CFrame or nil
equipWeapon(_0x0352)
Combat.approach(_0xA2A8,4,function()
return not isAlive(_0x0352)or(FirstMob ~=nil and FirstMob ~=_0x0352)or not hasActiveQuest()
end)
end
else
_0xED34.AttackTarget=nil
_0xED34.PosMon=nillocal _0xF8EA=getPatrolPos(_0x81AE.MobName,1)or getExactSpawnPos(_0x81AE)
logDest(string.char(224,184,163,224,184,173,224,184,161,224,184,173,224,184,153,32)..quest.MobName,_0xF8EA)
_0x397C=getCharacterRoot()
if _0xF8EA and _0x397C then
if(_0x397C.Position - _0xF8EA).Magnitude>8 then
local _0xE780=0
Move.to(CFrame.new(_0xF8EA),function()
local _0x5F2B=os.clock()
if _0x5F2B - _0xE780<0.2 then return false end
_0xE780=_0x5F2B
return not hasActiveQuest()or #getAliveMobs(_0x81AE.MobName)>0
end)
else
ensureHoverVelocity(_0x397C)
end
end
end
end
end
task.wait()
end
if _0xC252==_0xED34.FarmRun then
_0xED34.FarmMobName=nil
_0xED34.AttackTarget=nil
_0xED34.NameM=nil
_0xED34.PosMon=nil
clearPullState()
if not _0xED34.AutoSecondSeaEnabled then
setFlyHighlight(false)
Move.stop()
end
end
end
function farmLoop(_0xC252)
local _0xF7BA=0
while _0xED34.FarmEnabled and _0xC252==_0xED34.FarmRun do
local _0x2B8C,_0x818C=pcall(farmLoopInner,_0xC252)
if _0x2B8C then return end
if os.clock()- _0xF7BA>5 then
_0xF7BA=os.clock()
end
_0xED34.IsFlying=false
task.wait(0.5)
end
end
_0xED34.DetectiveFallbackPos=Vector3.new(4850.5,7.2,716.8)
_0xED34.IceAdmiralFallbackPos=Vector3.new(1347.0,38.0,-1325.0)
_0xED34.IceDoorCFrame=CFrame.new(
1288.73328,35.8959961,-1361.06274,
-0.70963943,0,-0.704565167,
0,1,0,
0.704565167,0,-0.70963943
)
function getIceDoor()
local _0x084E=workspace:FindFirstChild(string.char(77,97,112))
local _0xA57E=_0x084E and _0x084E:FindFirstChild(string.char(73,99,101))
if not _0xA57E then return nil end
return _0xA57E:FindFirstChild(string.char(68,111,111,114))or _0xA57E:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116),true)
end
function isDoorOpen(_0x9B26)
if not _0x9B26 or not _0x9B26.Parent then return true end
if _0x9B26:IsA(string.char(66,97,115,101,80,97,114,116))then
return(not _0x9B26.CanCollide)or _0x9B26.Transparency>=0.85
end
for _0x9A4D,_0xA7B7 in ipairs(_0x9B26:GetDescendants())do
if _0xA7B7:IsA(string.char(66,97,115,101,80,97,114,116))and _0xA7B7.CanCollide and _0xA7B7.Transparency<0.85 then
return false
end
end
return true
end
function findKeyTool()
local _0x1FCC=_0xED34.LocalPlayer.Character
local _0x30B6=_0xED34.LocalPlayer:FindFirstChild(string.char(66,97,99,107,112,97,99,107))
for _0x9A4D,_0xEDDB in ipairs({_0x1FCC,_0x30B6})do
if _0xEDDB then
for _0x9A4D,_0x3025 in ipairs(_0xEDDB:GetChildren())do
if _0x3025:IsA(string.char(84,111,111,108))and(_0x3025.Name==string.char(75,101,121)or string.find(string.lower(_0x3025.Name),string.char(107,101,121),1,true))then
return _0x3025
end
end
end
end
return nil
end
function equipKey()
local _0x3201=getHumanoid()
local _0x1FCC=_0xED34.LocalPlayer.Character
local _0x7FDF=findKeyTool()
if not _0x3201 or not _0x1FCC or not _0x7FDF then return false end
if _0x7FDF.Parent ~=_0x1FCC then
Equip.tool(_0x7FDF)
end
return true
end
function isSecondSeaQuestCompleted(force)
if _0xED34.Sea ~=1 then
_0xED34.SecondSeaDone=true
return true
end
if _0xED34.SecondSeaDone and not force then
return true
end
local _0xAFFA=os.clock()
if not force and _0xAFFA - _0xED34.LastProgressCheck<5 then
return _0xED34.CachedProgress==2 or _0xED34.CachedProgress==true
end
_0xED34.LastProgressCheck=_0xAFFA
local _0x2B8C,_0xB59A=invoke(4,string.char(68,114,101,115,115,114,111,115,97,81,117,101,115,116,80,114,111,103,114,101,115,115),string.char(68,101,116,101,99,116,105,118,101))
if _0x2B8C then
_0xED34.CachedProgress=_0xB59A
if _0xB59A==2 or _0xB59A==true or(type(_0xB59A)==string.char(115,116,114,105,110,103)and(string.lower(_0xB59A)==string.char(100,111,110,101)or string.lower(_0xB59A)==string.char(99,111,109,112,108,101,116,101,100)))then
_0xED34.SecondSeaDone=true
return true
end
end
return false
end
function travelToDetective(runId)
local _0xA917=_0xED34.DetectiveFallbackPos
local _0x397C=getCharacterRoot()
if _0x397C and(_0x397C.Position - _0xA917).Magnitude>10 then
Move.to(CFrame.new(_0xA917+Vector3.new(0,3,0)),function()
return not _0xED34.AutoSecondSeaEnabled or runId ~=_0xED34.AutoSecondSeaRun or isSecondSeaQuestCompleted(false)
end)
end
end
function unlockIceDoorWithKey(runId)
local _0x7FDF=findKeyTool()
local _0x9B26=getIceDoor()
if not _0x7FDF and isDoorOpen(_0x9B26)then
return true
end
_0xED34.SecondSeaBusyKey=true
local _0x2FE5=os.clock()
local _0x8E9D=0
local _0xC5A1=false
while _0xED34.AutoSecondSeaEnabled and runId==_0xED34.AutoSecondSeaRun and os.clock()- _0x2FE5<45 do
if isSecondSeaQuestCompleted(false)then
_0xC5A1=true
break
end
_0x9B26=getIceDoor()
_0x7FDF=findKeyTool()
if isDoorOpen(_0x9B26)and not _0x7FDF then
_0xC5A1=true
break
end
local _0x397C=getCharacterRoot()
if _0x397C then
if(_0x397C.Position - _0xED34.IceDoorCFrame.Position).Magnitude>5 then
if _0x7FDF then
equipKey()
end
Move.to(_0xED34.IceDoorCFrame,function()
local _0xA7B7=getIceDoor()
return not _0xED34.AutoSecondSeaEnabled or runId ~=_0xED34.AutoSecondSeaRun or(isDoorOpen(_0xA7B7)and not findKeyTool())
end)
else
ensureHoverVelocity(_0x397C)
_0x397C.AssemblyLinearVelocity=Vector3.zero
Move.snap(_0xED34.IceDoorCFrame)
updateHoverPosition(_0x397C)
if _0x7FDF and os.clock()- _0x8E9D>=3 then
_0x8E9D=os.clock()
local _0x3201=getHumanoid()
if _0x3201 then
pcall(function()_0x3201:UnequipTools()end)
task.wait(0.25)
_0x7FDF=findKeyTool()
if _0x7FDF then
Equip.tool(_0x7FDF)
end
end
end
end
end
if isDoorOpen(_0x9B26)and os.clock()- _0x2FE5>1.5 then
_0xC5A1=true
break
end
task.wait(0.2)
end
_0xED34.SecondSeaBusyKey=false
return _0xC5A1 or isDoorOpen(getIceDoor())
end
function doSecondSeaQuest(runId)
if _0xED34.Sea ~=1 or getPlayerLevel()<700 then return end
if isSecondSeaQuestCompleted(false)then return end
_0xED34.SecondSeaBusyKey=false
local _0x852D=_0xED34.CachedProgress
if _0x852D==nil then
local _0x2B8C,_0xB59A=invoke(4,string.char(68,114,101,115,115,114,111,115,97,81,117,101,115,116,80,114,111,103,114,101,115,115),string.char(68,101,116,101,99,116,105,118,101))
if _0x2B8C then
_0x852D=_0xB59A
_0xED34.CachedProgress=_0xB59A
end
end
if _0x852D==2 then
_0xED34.SecondSeaDone=true
return
end
if _0x852D ~=1 then
travelToDetective(runId)
if not _0xED34.AutoSecondSeaEnabled or runId ~=_0xED34.AutoSecondSeaRun then return end
invoke(4,string.char(68,114,101,115,115,114,111,115,97,81,117,101,115,116,80,114,111,103,114,101,115,115),string.char(68,101,116,101,99,116,105,118,101))
task.wait(0.6)
end
if isSecondSeaQuestCompleted(false)then return end
if findKeyTool()or not isDoorOpen(getIceDoor())then
unlockIceDoorWithKey(runId)
task.wait(0.4)
end
if not _0xED34.AutoSecondSeaEnabled or runId ~=_0xED34.AutoSecondSeaRun or isSecondSeaQuestCompleted(false)then return end
local _0x2FE5=os.clock()
local _0x3184=false
while _0xED34.AutoSecondSeaEnabled and runId==_0xED34.AutoSecondSeaRun and os.clock()- _0x2FE5<180 do
local _0xED32=findIceAdmiral()
local _0x397C=getCharacterRoot()
if not _0xED32 then
_0xED34.AttackTarget=nil
local _0xFC63=CFrame.new(_0xED34.IceAdmiralFallbackPos+Vector3.new(0,_0xED34.FarmHeightOffset,0))
if _0x397C and(_0x397C.Position - _0xFC63.Position).Magnitude>16 then
Move.to(_0xFC63,function()
return not _0xED34.AutoSecondSeaEnabled or runId ~=_0xED34.AutoSecondSeaRun or findIceAdmiral()~=nil
end)
else
ensureHoverVelocity(_0x397C)
end
task.wait(1)
if _0x3184 or(os.clock()- _0x2FE5>25 and not findIceAdmiral())then
break
end
else
local _0x441D=getHitPart(_0xED32)
if _0x441D and _0x397C then
local _0xA2A8=CFrame.new(_0x441D.Position+farmOffset())
Combat.approach(_0xA2A8,6,function()
return not _0xED34.AutoSecondSeaEnabled or runId ~=_0xED34.AutoSecondSeaRun or not isAlive(_0xED32)
end)
_0xED34.AttackTarget=_0xED32
equipWeapon(_0xED32)
local _0x3B54=collectTargets(string.char(73,99,101,32,65,100,109,105,114,97,108),true)
if _0x3B54 then
swing(_0x3B54)
end
local _0x3201=_0xED32:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if not _0x3201 or _0x3201.Health<=0 then
_0x3184=true
end
end
task.wait()
end
end
_0xED34.AttackTarget=nil
if not _0xED34.AutoSecondSeaEnabled or runId ~=_0xED34.AutoSecondSeaRun then return end
travelToDetective(runId)
if not _0xED34.AutoSecondSeaEnabled or runId ~=_0xED34.AutoSecondSeaRun then return end
invoke(4,string.char(68,114,101,115,115,114,111,115,97,81,117,101,115,116,80,114,111,103,114,101,115,115),string.char(68,101,116,101,99,116,105,118,101))
_0xED34.SecondSeaDone=true
task.wait(0.8)
invoke(5,string.char(84,114,97,118,101,108,68,114,101,115,115,114,111,115,97))
end
_0xED34.Logic.AutoHaki=function(_0xBE4C)
_0xED34.AutoHakiEnabled=_0xBE4C
_0xED34.AutoHakiRun+=1
local _0xC252=_0xED34.AutoHakiRun
if not _0xBE4C then return end
task.spawn(function()
while _0xED34.AutoHakiEnabled and _0xC252==_0xED34.AutoHakiRun do
pcall(function()local _0x1FCC=_0xED34.LocalPlayer.Character
if _0x1FCC and _0x1FCC:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))and not _0x1FCC:FindFirstChild(string.char(72,97,115,66,117,115,111))then
invoke(3,string.char(66,117,115,111))
end
end)
task.wait(1)
end
end)
end
_0xED34.Logic.FarmToggle=function(_0xBE4C)
PreGatherRun=nil
_0xED34.FarmEnabled=_0xBE4C
_0xED34.FarmRun+=1
local _0xC252=_0xED34.FarmRun
if not _0xBE4C then
_0xED34.FarmMobName=nil
_0xED34.AttackTarget=nil
_0xED34.NameM=nil
_0xED34.PosMon=nil
local _0xA569={}
for _0x0352 in pairs(OrigCF)do _0xA569[#_0xA569+1]=_0x0352 end
for _0x9A4D,_0x0352 in ipairs(_0xA569)do
pcall(restoreMob,_0x0352)
Blacklist[_0x0352]=nil
end
clearPullState()
if not _0xED34.AutoSecondSeaEnabled then
setFlyHighlight(false)
Move.stop()
end
return
end
_0xED34.QuestNpcVisited={}
_0xED34.QuestIslandSince={}
_0xED34.QuestMismatchCount={}
task.spawn(function()
tryTravelToExpectedSea(_0xC252)
if _0xED34.FarmEnabled and _0xC252==_0xED34.FarmRun then
farmLoop(_0xC252)
end
end)
end
function masteryHighTargets()
local _0x5F2B=_0xED34.AttackTarget
if not hasValidCombatTarget(_0x5F2B)then return nil,nil end
local _0x260B=collectTargets(_0x5F2B.Name,true)
local _0xBF41={}
for _0x9A4D,e in ipairs(_0x260B or {})do
local _0x3201=e.mob:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if _0x3201 and _0x3201.Health/_0x3201.MaxHealth*100>MasteryHealth then _0xBF41[#_0xBF41+1]=e end
end
return _0xBF41,_0x260B
end
function masteryWeapon()
local _0xBF41,_0x260B=masteryHighTargets()
MasteryFinishing=_0x260B~=nil and #_0xBF41==0
if MasteryFinishing then return MasteryType end
return _0xED34.SelectedToolTip==string.char(83,119,111,114,100)andstring.char(83,119,111,114,100)orstring.char(77,101,108,101,101)end
_0xED34.MasteryLastLog=0function gunTap()
local _0x441D=_0xED34.AttackTarget and getHitPart(_0xED34.AttackTarget)
if not _0x441D then return end
local _0x4CC8=gunAttackRemotes(_0x441D)
if _0x4CC8 and os.clock()-GunLastDebug>5 then
GunLastDebug=os.clock()
print(string.char(91,67,114,121,115,116,97,108,93,32,103,117,110,58,32,224,184,170,224,185,136,224,184,135,224,184,163,224,184,181,224,185,130,224,184,161,224,184,151,224,184,162,224,184,180,224,184,135,32)..L.AttackTarget.Name)
end
end
function masteryAttack()
local _0xD5F4=equipWeapon(_0xED34.AttackTarget)
if os.clock()-_0xED34.MasteryLastLog>5 then
_0xED34.MasteryLastLog=os.clock()
local _0xF116=_0xED34.LocalPlayer.Character
local _0xB5E3=_0xF116 and _0xF116:FindFirstChildOfClass(string.char(84,111,111,108))
local _0x8670=_0xED34.AttackTarget and _0xED34.AttackTarget:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
end
if not _0xD5F4 then return end
local _0xBF41=masteryHighTargets()
if not _0xBF41 then return end
if not MasteryFinishing then
if #_0xBF41>0 then
for _0x9A4D=1,getBurstCount() do swing(_0xBF41)end
end
return
end
local _0x1FCC=_0xED34.LocalPlayer.Character
local _0x397C=getCharacterRoot()
local _0xCA6A=_0x1FCC and _0x1FCC:FindFirstChildOfClass(string.char(84,111,111,108))
local _0x441D=getHitPart(_0xED34.AttackTarget)
if not _0x397C or not _0xCA6A or _0xCA6A.ToolTip~=MasteryType or not _0x441D then return end
local _0x2B8C,_0x818C=pcall(function()
if MasteryType==string.char(71,117,110)then
gunTap()
else
local _0xB628=_0xCA6A:FindFirstChild(string.char(76,101,102,116,67,108,105,99,107,82,101,109,111,116,101))
if _0xB628 then _0xB628:FireServer((_0x441D.Position-_0x397C.Position).Unit,1)else swing(_0xBF41)end
end
end)
if not _0x2B8C then end
end
_0xED34.MasteryStartedFarm=false
_0xED34.Logic.AutoMastery=function(_0xBE4C)
MasteryEnabled=_0xBE4C
MasteryFinishing=false
_0xED34.QuestChoice=nil
_0xED34.LastEquip=0
if _0xBE4C then
task.defer(function()
if MasteryEnabled and not _0xED34.FarmEnabled then
_0xED34.MasteryStartedFarm=true
_0xED34.Logic.FarmToggle(true)
end
end)
elseif _0xED34.MasteryStartedFarm then
_0xED34.MasteryStartedFarm=false
_0xED34.Logic.FarmToggle(false)
end
end
function hasRaidChip()
for _0x9A4D,_0xF116 in ipairs({_0xED34.LocalPlayer.Character,_0xED34.LocalPlayer:FindFirstChild(string.char(66,97,99,107,112,97,99,107))})do
if _0xF116 and _0xF116:FindFirstChild(string.char(83,112,101,99,105,97,108,32,77,105,99,114,111,99,104,105,112))then return true end
end
return false
end
function raidIsland()
local _0x397C=getCharacterRoot()
local _0x948C=workspace:FindFirstChild(string.char(95,87,111,114,108,100,79,114,105,103,105,110))
local _0xFA1F=_0x948C and _0x948C:FindFirstChild(string.char(76,111,99,97,116,105,111,110,115))
if not _0x397C or not _0xFA1F then return nil end
local _0x5188,_0x9E38=nil,0
for _0x9A4D,_0x2FB3 in ipairs(_0xFA1F:GetChildren())do
local _0xD106=tonumber(string.match(_0x2FB3.Name,string.char(94,73,115,108,97,110,100,32,40,37,100,41,36)))
if _0xD106 and _0xD106>_0x9E38 and _0x2FB3:IsA(string.char(66,97,115,101,80,97,114,116))and(_0x2FB3.Position-_0x397C.Position).Magnitude<3000 then
_0x5188,_0x9E38=_0x2FB3,_0xD106
end
end
return _0x5188
end
function auraAttack()
local _0x3B54=collectTargets(nil,true)
local _0x1FCC=_0xED34.LocalPlayer.Character
local _0x3201=getHumanoid()
if not _0x3B54 or not _0x1FCC or not _0x3201 then return end
local _0xB6E7=_0xED34.SelectedToolTip==string.char(83,119,111,114,100)andstring.char(83,119,111,114,100)orstring.char(77,101,108,101,101)local _0xB5E3=_0x1FCC:FindFirstChildOfClass(string.char(84,111,111,108))
if not _0xB5E3 or _0xB5E3.ToolTip~=_0xB6E7 then
Equip.byTooltip(_0xB6E7)
end
for _0x9A4D=1,getBurstCount() do swing(_0x3B54)end
end
function killAuraMobs()
local _0x268C=workspace:FindFirstChild(string.char(69,110,101,109,105,101,115))
if not _0x268C then return end
for _0x9A4D,_0x0352 in ipairs(_0x268C:GetChildren())do
local _0x3201=_0x0352:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0x441D=_0x3201 and getHitPart(_0x0352)
if _0x441D and _0x3201.Health>0 and not _0xED34.Players:GetPlayerFromCharacter(_0x0352)
and(not isnetworkowner or isnetworkowner(_0x441D))then
_0x3201.Health=0
end
end
end
_0xED34.Logic.KillAura=function(_0xBE4C)
KillAuraEnabled=_0xBE4C
KillAuraRun+=1
local _0x438B=KillAuraRun
if not _0xBE4C then return end
task.spawn(function()
while KillAuraEnabled and _0x438B==KillAuraRun do
local _0x2B8C,_0x818C=pcall(function()
if FactoryBusy or HopBusy then return end
if not(_0xED34.FarmEnabled or _0xED34.BossFarmEnabled or _0xED34.AutoSecondSeaEnabled or AutoThirdSeaEnabled or RaidEnabled)then
auraAttack()
end
local _0xB720=raidIsland()
local _0x9F5B=_0xB720 and(tonumber(string.match(_0xB720.Name,string.char(37,100,43)))or 0)<3
if not(MasteryEnabled and _0xED34.FarmEnabled)and not RaidEnabled and not _0x9F5B then killAuraMobs()end
end)
if not _0x2B8C then task.wait(2)end
task.wait(0.1)
end
end)
end
BountyKenCache={}
BountyKenLogged={}
function hasKen(_0x1FCC)
if not _0x1FCC then return false end
local _0xAFFA=os.clock()
local _0xF116=BountyKenCache[_0x1FCC]
if _0xF116 and _0xAFFA-_0xF116.at<0.25 then return _0xF116.on end
local function _0xD724(_0x880E)
return _0x880E==string.char(75,101,110)or _0x880E==string.char(75,101,110,65,99,116,105,118,101)or _0x880E==string.char(75,101,110,72,105,103,104,108,105,103,104,116)or _0x880E==string.char(75,101,110,79,110)or string.find(string.lower(_0x880E),string.char(111,98,115,101,114,118,97,116,105,111,110),1,true)~=nil
end
local _0xC4FB=nil
for _0x880E,_0x59B4 in pairs(_0x1FCC:GetAttributes())do
if _0xD724(_0x880E)and _0x59B4==true then _0xC4FB=string.char(97,116,116,114,58)..name break end
end
if not _0xC4FB then
for _0x9A4D,child in ipairs(_0x1FCC:GetChildren())do
if _0xD724(child.Name)and(not child:IsA(string.char(86,97,108,117,101,66,97,115,101))or child.Value==true)then _0xC4FB=string.char(99,104,105,108,100,58)..child.Name break end
end
end
BountyKenCache[_0x1FCC]={at=_0xAFFA,on=_0xC4FB~=nil}
if _0xC4FB and not BountyKenLogged[_0xC4FB]then
BountyKenLogged[_0xC4FB]=true
end
return _0xC4FB~=nil
end
BountySpawnAt=setmetatable({},{__mode=string.char(107)})
if _0xED34.env.CrystalSpawnConns then
for _0x9A4D,_0xF116 in ipairs(_0xED34.env.CrystalSpawnConns)do pcall(function()_0xF116:Disconnect()end)end
end
_0xED34.env.CrystalSpawnConns={}
function trackSpawn(_0x1149)
if _0x1149==_0xED34.LocalPlayer then return end
if _0x1149.Character then BountySpawnAt[_0x1149]=os.clock()-60 end
table.insert(_0xED34.env.CrystalSpawnConns,_0x1149.CharacterAdded:Connect(function()BountySpawnAt[_0x1149]=os.clock()end))
end
for _0x9A4D,_0x1149 in ipairs(_0xED34.Players:GetPlayers())do trackSpawn(_0x1149)end
table.insert(_0xED34.env.CrystalSpawnConns,_0xED34.Players.PlayerAdded:Connect(trackSpawn))
BountyPvpLogged={}
function isPvpOff(_0x1149,_0x1FCC)
for _0x9A4D,_0x35FB in ipairs({_0x1149,_0x1FCC})do
for _0x880E,_0x59B4 in pairs(_0x35FB:GetAttributes())do
local _0xCEB4=string.lower(_0x880E)
if string.find(_0xCEB4,string.char(112,118,112),1,true)then
local _0x07E8=(string.find(_0xCEB4,string.char(100,105,115,97,98,108,101,100),1,true)and _0x59B4==true)or(string.find(_0xCEB4,string.char(101,110,97,98,108,101,100),1,true)and _0x59B4==false)
if _0x07E8 then
if not BountyPvpLogged[_0x880E]then BountyPvpLogged[_0x880E]=true end
return true
end
end
end
for _0x9A4D,child in ipairs(_0x35FB:GetChildren())do
local _0xCEB4=string.lower(child.Name)
if child:IsA(string.char(66,111,111,108,86,97,108,117,101))and string.find(_0xCEB4,string.char(112,118,112),1,true)then
local _0x07E8=(string.find(_0xCEB4,string.char(100,105,115,97,98,108,101,100),1,true)and child.Value==true)or(string.find(_0xCEB4,string.char(101,110,97,98,108,101,100),1,true)and child.Value==false)
if _0x07E8 then
if not BountyPvpLogged[child.Name]then BountyPvpLogged[child.Name]=true end
return true
end
end
end
end
return false
end
BountyLevelRatio=0.77
function levelOutOfRange(_0x1149)
local _0x7A73=_0x1149:FindFirstChild(string.char(68,97,116,97))
local _0x65F9=_0x7A73 and _0x7A73:FindFirstChild(string.char(76,101,118,101,108))
local _0x7EA1=_0x65F9 and tonumber(_0x65F9.Value)
if not _0x7EA1 or _0x7EA1<=0 then return false end
local _0xF7DA=getPlayerLevel()
return math.min(_0xF7DA,_0x7EA1)/math.max(_0xF7DA,_0x7EA1)<BountyLevelRatio
end
function isBountyBlocked(_0x1149,_0x1FCC)
return(os.clock()-(BountySpawnAt[_0x1149]or -math.huge))<8 or levelOutOfRange(_0x1149)or isInSafeZone(_0x1FCC)or isPvpOff(_0x1149,_0x1FCC)
end
BountySafeWarned=false
function isInSafeZone(_0x1FCC)
local _0x441D=_0x1FCC and getHitPart(_0x1FCC)
if not _0x441D then return false end
local _0x948C=workspace:FindFirstChild(string.char(95,87,111,114,108,100,79,114,105,103,105,110))
local _0x1E69=_0x948C and _0x948C:FindFirstChild(string.char(83,97,102,101,90,111,110,101,115))
if not _0x1E69 then
if not BountySafeWarned then
BountySafeWarned=true
end
return false
end
local _0xF7C3=_0x441D.Position
for _0x9A4D,zone in ipairs(_0x1E69:GetChildren())do
if zone:IsA(string.char(66,97,115,101,80,97,114,116))then
local _0xBD52=zone.CFrame:PointToObjectSpace(_0xF7C3)
local _0x8670=zone.Size/2
if math.abs(_0xBD52.X)<=_0x8670.X and math.abs(_0xBD52.Y)<=_0x8670.Y and math.abs(_0xBD52.Z)<=_0x8670.Z then
return true
end
end
end
return false
end
_0xED34.Logic.JoinTeam=function(team)
task.spawn(function()invoke(5,string.char(83,101,116,84,101,97,109),team)end)
end
FactoryPos=Vector3.new(448.47,199.36,-441.39)
function findFactoryCore()
for _0x9A4D,_0x0C73 in ipairs({workspace:FindFirstChild(string.char(69,110,101,109,105,101,115)),_0xED34.ReplicatedStorage})do
local _0xC7E4=_0x0C73 and _0x0C73:FindFirstChild(string.char(67,111,114,101))
if _0xC7E4 and _0xC7E4:IsA(string.char(77,111,100,101,108))and isAlive(_0xC7E4)then return _0xC7E4 end
end
return nil
end
function endFactory()
if not FactoryActive then return end
FactoryActive,FactoryBusy=false,false
_0xED34.AttackTarget=nil
_0xED34.LastEquip=0
if not isAnyAutomationActive()then Move.stop()end
end
function strikeBoss(_0x0352,_0x441D,_0x397C,_0x3201)
local _0x1FCC=_0xED34.LocalPlayer.Character
local _0xCA6A=_0x1FCC:FindFirstChildOfClass(string.char(84,111,111,108))
if not _0xCA6A or _0xCA6A.ToolTip~=_0xED34.SelectedToolTip then
_0xCA6A=Equip.byTooltip(_0xED34.SelectedToolTip)or _0xCA6A
end
if not _0xCA6A then return end
if _0xCA6A.ToolTip==string.char(66,108,111,120,32,70,114,117,105,116)then
local _0xB628=_0xCA6A:FindFirstChild(string.char(76,101,102,116,67,108,105,99,107,82,101,109,111,116,101))
if _0xB628 then _0xB628:FireServer((_0x441D.Position-_0x397C.Position).Unit,1)end
end
for _0x9A4D=1,getBurstCount()do swing({{_0x0352=_0x0352,_0x441D=_0x441D,_0x174F=0}})end
end
function factoryStep(_0x438B)
local function _0xE254()return not AutoFactoryEnabled or _0x438B~=AutoFactoryRun end
local _0xC7E4=_0xED34.Sea==2 and not RaidEnabled and findFactoryCore()
if not _0xC7E4 then return endFactory()end
local _0x397C,_0x3201=getCharacterRoot(),getHumanoid()
if not _0x397C or not _0x3201 or _0x3201.Health<=0 then return end
if not FactoryActive then
FactoryActive,FactoryBusy=true,true
FactoryThread=coroutine.running()
_0xED34.AttackTarget,_0xED34.NameM,_0xED34.PosMon=nil,nil,nil
clearPullState()
task.wait(0.3)return
end
setNoclip(true)
ensureHoverVelocity(_0x397C)
local _0x441D=_0xC7E4.Parent==workspace:FindFirstChild(string.char(69,110,101,109,105,101,115))and(getHitPart(_0xC7E4)or _0xC7E4:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116),true))
_0xED34.AttackTarget=_0x441D and _0xC7E4 or nil
local _0xC8BB=_0x441D and _0x441D.Position+farmOffset()or FactoryPos
if not Combat.approach(CFrame.new(_0xC8BB),6,function()return _0xE254()or not isAlive(_0xC7E4)end)then return end
if not _0x441D then return end
strikeBoss(_0xC7E4,_0x441D,_0x397C,_0x3201)
end
;(function()local _0xA58E=0
local function _0xE8B7()
for _0x9A4D,box in ipairs({_0xED34.LocalPlayer.Character,_0xED34.LocalPlayer:FindFirstChild(string.char(66,97,99,107,112,97,99,107))})do
local _0x09D5=box and box:FindFirstChild(string.char(72,105,100,100,101,110,32,75,101,121))
if _0x09D5 then return _0x09D5 end
end
end
local _0x5405,_0xD97D=-math.huge,false
local function _0x8F96()
for _0x9A4D,box in ipairs({_0xED34.LocalPlayer.Character,_0xED34.LocalPlayer:FindFirstChild(string.char(66,97,99,107,112,97,99,107))})do
if box and box:FindFirstChild(string.char(82,101,110,103,111,107,117))then return true end
end
if not _0xD97D and os.clock()-_0x5405>=10 then
_0x5405=os.clock()
local _0x2B8C,_0xC12C=invoke(5,string.char(103,101,116,73,110,118,101,110,116,111,114,121))
if _0x2B8C and type(_0xC12C)==string.char(116,97,98,108,101)then
for _0x9A4D,_0x3025 in pairs(_0xC12C)do
if type(_0x3025)==string.char(116,97,98,108,101)and _0x3025.Name==string.char(82,101,110,103,111,107,117)then _0xD97D=true end
end
end
end
return _0xD97D
end
local _0x9CF2={string.char(83,110,111,119,32,76,117,114,107,101,114),string.char(65,114,99,116,105,99,32,87,97,114,114,105,111,114)}
local _0x2A22=350
local _0x88BF=nil
local function _0x27AF(_0x4312)
for _0x9A4D,_0x880E in ipairs(_0x9CF2)do
if sameMobName(_0x4312.Name,_0x880E)then return isEnemyMob(_0x4312)and getHitPart(_0x4312)~=nil end
end
return false
end
local function _0x0A80()
if _0x88BF then end
_0x88BF=nil
end
local function _0x319A(_0x438B,_0xE254)
local _0x397C,_0x3201=getCharacterRoot(),getHumanoid()
if not _0x397C or not _0x3201 or _0x3201.Health<=0 then return end
local _0x09D5=_0xE8B7()
if _0x09D5 then
_0x0A80()
_0xED34.AttackTarget=nil
local _0x9B26=CFrame.new(6571.12,299.23,-6967.84)
Move.to(_0x9B26,_0xE254)
if not _0xE254()and(getCharacterRoot().Position-_0x9B26.Position).Magnitude<15 then
Equip.tool(_0x09D5)
task.wait(1)
end
return
end
local _0x0352=_0x88BF
if not(_0x0352 and _0x27AF(_0x0352))then
_0x0A80()
_0x0352=nil
local _0x5188=math.huge
for _0x9A4D,_0x4312 in ipairs(workspace.Enemies:GetChildren())do
local _0xA7B7=_0x27AF(_0x4312)and(getHitPart(_0x4312).Position-_0x397C.Position).Magnitude
if _0xA7B7 and _0xA7B7<_0x5188 then _0x0352,_0x5188=_0x4312,_0xA7B7 end
end
_0x88BF=_0x0352
end
if not _0x0352 then
_0xED34.AttackTarget=nil
Move.to(CFrame.new(5439.72,84.42,-6715.16),_0xE254)
return task.wait(0.5)
end
_0xED34.AttackTarget=_0x0352
equipWeapon(_0x0352)
local _0xC8BB=CFrame.new(getHitPart(_0x0352).Position+farmOffset())
Move.to(_0xC8BB,function()return _0xE254()or not isAlive(_0x0352)end)
if _0xE254()or not _0x27AF(_0x0352)then return end
local _0x3B54={}
for _0x9A4D,_0x5F2B in ipairs(collectTargets(nil,true)or{})do
if _0x27AF(_0x5F2B.mob)then _0x3B54[#_0x3B54+1]=_0x5F2B end
end
swing(_0x3B54)
end
_0xED34.Logic.AutoRengoku=function(_0xBE4C)
AutoRengokuEnabled=_0xBE4C
_0xA58E+=1
local _0x438B=_0xA58E
_0x0A80()
if not _0xBE4C then
_0xED34.AttackTarget=nil
Move.stop()
return
end
if _0xED34.Sea~=2 then return end
local function _0xE254()return _0x438B~=_0xA58E or FactoryBusy==true end
task.spawn(function()
while _0x438B==_0xA58E do
local _0x7318=_0x88BF
if _0x7318 and not _0xE254()and not(_0xED34.FarmEnabled or _0xED34.BossFarmEnabled or RaidEnabled)and _0x27AF(_0x7318)then
local _0x2B8C,_0x818C=pcall(BringMobs,_0x7318,_0x9CF2,_0x2A22)
if not _0x2B8C then task.wait(2)end
end
task.wait()
end
end)
task.spawn(function()
while _0x438B==_0xA58E do
if _0xED34.Sea==2 and not _0xE254()and not(_0xED34.FarmEnabled or _0xED34.BossFarmEnabled or RaidEnabled)then
if _0x8F96()then
AutoRengokuEnabled=false
_0x0A80()
_0xED34.AttackTarget=nil
Move.stop()
break
end
local _0x2B8C,_0x818C=pcall(_0x319A,_0x438B,_0xE254)
if not _0x2B8C then task.wait(2)end
task.wait()
else
_0x0A80()
task.wait(0.5)
end
end
end)
end
end)()
;(function()
local _0x8956=0
local _0xC33E=logOnly
_0xED34.Logic.BuyKen=function()
if notEnoughMoney(string.char(79,98,115,101,114,118,97,116,105,111,110,32,72,97,107,105))then return _0xC33E(string.char(224,185,128,224,184,135,224,184,180,224,184,153,224,185,132,224,184,161,224,185,136,224,184,158,224,184,173,32,40,55,53,48,44,48,48,48,41))end
task.spawn(function()
local _0xA0AC,_0xB59A=invoke(5,string.char(75,101,110,84,97,108,107),string.char(66,117,121))
_0xC33E(string.char(224,185,128,224,184,129,224,184,161,224,184,149,224,184,173,224,184,154,58,32)..tostring(_0xA0AC and _0xB59A))
end)
end
local function _0xFAF1(_0x397C)
local _0x0352,_0x5188=nil,math.huge
local _0x268C=workspace:FindFirstChild(string.char(69,110,101,109,105,101,115))
for _0x9A4D,_0x4312 in ipairs(_0x268C and _0x268C:GetChildren()or{})do
local _0x441D=isAlive(_0x4312)and getHitPart(_0x4312)
local _0xA7B7=_0x441D and(_0x441D.Position-_0x397C.Position).Magnitude
if _0xA7B7 and _0xA7B7<_0x5188 then _0x0352,_0x5188=_0x4312,_0xA7B7 end
end
return _0x0352
end
_0xED34.Logic.AutoKen=function(_0xBE4C)
AutoKenEnabled=_0xBE4C
_0x8956+=1
local _0x438B=_0x8956
if not _0xBE4C then
if not isAnyAutomationActive()then Move.stop()end
return
end
local function _0xE254()return _0x438B~=_0x8956 end
task.spawn(function()
local _0x9377,_0xC48A,_0x9048=nil,0,os.clock()
while not _0xE254()do
local _0x2B8C=pcall(function()
local _0x397C,_0x3201=getCharacterRoot(),getHumanoid()
if not _0x397C or not _0x3201 or _0x3201.Health<=0 then _0x9377=nil return end
if _0xED34.FarmEnabled or _0xED34.BossFarmEnabled or RaidEnabled or TeleportActive or FactoryBusy then return end
if os.clock()-_0xC48A>3 then
_0xC48A=os.clock()
_0xED34.ReplicatedStorage.Remotes.CommE:FireServer(string.char(75,101,110),true)
end
local _0x0352=_0xFAF1(_0x397C)
if not _0x0352 then _0x9377=nil return end
local _0xC8BB=getHitPart(_0x0352).Position+Vector3.new(3,1,0)
if not Combat.approach(CFrame.new(_0xC8BB),12,function()return _0xE254()or not isAlive(_0x0352)end)then _0x9377=nil return end
_0xED34.AttackTarget=nil
local _0xC97E=_0x9377 and _0x3201.Health<_0x9377-1
_0x9377=_0x3201.Health
if _0xC97E or _0x3201.Health<_0x3201.MaxHealth*0.4 then
_0x9377=nil
Move.snap(CFrame.new(_0xC8BB+Vector3.new(0,150,0)))
if HopKenEnabled and os.clock()-_0x9048>20 then
hopServer()
task.wait(10)
else
local _0x5CC2=os.clock()+30
while not _0xE254()and os.clock()<_0x5CC2 do task.wait(0.5)end
end
end
end)
task.wait(_0x2B8C and 0.1 or 2)
end
end)
end
end)()
;(function()
local _0x4D36=0
local _0x5C57,_0xF3D1="",0
local _0xC33E=logOnly
local function _0xE254(_0x438B)return _0x438B~=_0x4D36 end
local function _0xCA6A(_0x880E)
local _0x1FCC,_0x2DAF=_0xED34.LocalPlayer.Character,_0xED34.LocalPlayer:FindFirstChild(string.char(66,97,99,107,112,97,99,107))
return _0x1FCC and _0x1FCC:FindFirstChild(_0x880E)or _0x2DAF and _0x2DAF:FindFirstChild(_0x880E)
end
local function _0x2AF6(_0x880E)
local _0x5F2B,_0x3201=_0xCA6A(_0x880E),getHumanoid()
if _0x5F2B and _0x3201 then Equip.tool(_0x5F2B)task.wait(0.5)end
return _0x5F2B
end
local function _0x81AE(...)
local _0xA0AC,_0xB59A=invoke(5,string.char(80,114,111,81,117,101,115,116,80,114,111,103,114,101,115,115),...)
return _0xB59A,_0xA0AC
end
local function _0xBF84(_0x438B,_0xF7C3)
local _0x397C=getCharacterRoot()
if _0x397C and(_0x397C.Position-_0xF7C3).Magnitude>6 then
Move.to(CFrame.new(_0xF7C3),function()return _0xE254(_0x438B)end)
_0x397C=getCharacterRoot()
end
return not _0xE254(_0x438B)and _0x397C~=nil and(_0x397C.Position-_0xF7C3).Magnitude<=15
end
local function _0xBD1D(_0x438B,_0x441D)
if not _0x441D or not _0xBF84(_0x438B,_0x441D.Position)then return end
Move.stop()
local _0x397C=getCharacterRoot()
Move.snap(_0x441D.CFrame+Vector3.new(0,3,0))
task.wait(0.3)
Move.snap(_0x441D.CFrame)
if firetouchinterest then
firetouchinterest(_0x397C,_0x441D,0)
task.wait(0.1)
firetouchinterest(_0x397C,_0x441D,1)
end
task.wait(0.7)
end
local function _0xC7B4(_0x438B,_0x880E,fallback)
local _0x0352=findThirdMob(_0x880E)
if not _0x0352 then
_0xC33E(string.char(224,184,163,224,184,173,224,184,154,224,184,173,224,184,170,32)..name..string.char(32,224,185,128,224,184,129,224,184,180,224,184,148))
_0xBF84(_0x438B,fallback)
return
end
_0xC33E(string.char(224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,184,149,224,184,181,32)..name)
while not _0xE254(_0x438B)and isAlive(_0x0352)do
local _0x397C,_0x441D=getCharacterRoot(),getHitPart(_0x0352)
if not _0x397C or not _0x441D then break end
local _0xC8BB=_0x441D.Position+farmOffset()
local _0x4DDA=(_0x397C.Position-_0xC8BB).Magnitude<=6
_0xED34.AttackTarget=_0x4DDA and _0x0352 or nil
Combat.approach(CFrame.new(_0xC8BB),6,function()return _0xE254(_0x438B)or not isAlive(_0x0352)end)
if _0x4DDA then equipWeapon(_0x0352)end
task.wait(0.1)
end
_0xED34.AttackTarget=nil
end
local function _0x7B36(_0x49F6)
return not _0x49F6.Parent or not _0x49F6:FindFirstChild(string.char(84,111,117,99,104,73,110,116,101,114,101,115,116))
end
local function _0xE89D(_0x438B,_0x49F6)
local _0x397C=getCharacterRoot()
if not _0x397C then return end
if(_0x397C.Position-_0x49F6.Position).Magnitude>6 then
Move.to(CFrame.new(_0x49F6.Position+Vector3.new(0,3,0)),function()return _0xE254(_0x438B)or _0x7B36(_0x49F6)end)
_0x397C=getCharacterRoot()
end
if _0xE254(_0x438B)or _0x7B36(_0x49F6)or not _0x397C then return end
Move.stop()
Move.snap(_0x49F6.CFrame+Vector3.new(0,3,0))
if firetouchinterest then
firetouchinterest(_0x397C,_0x49F6,0)
firetouchinterest(_0x397C,_0x49F6,1)
end
local _0xACEF=os.clock()
while not _0x7B36(_0x49F6)and not _0xE254(_0x438B)and os.clock()-_0xACEF<1 do
task.wait()
end
end
local function _0x1052(keyword)
for _0x9A4D,rootFolder in ipairs({workspace,_0xED34.ReplicatedStorage})do
local _0x0C73=rootFolder:FindFirstChild(string.char(78,80,67,115))
for _0x9A4D,_0xB319 in ipairs(_0x0C73 and _0x0C73:GetChildren()or{})do
if string.find(string.lower(_0xB319.Name),keyword,1,true)then
if _0xB319:IsA(string.char(77,111,100,101,108))then return _0xB319:GetPivot().Position end
if _0xB319:IsA(string.char(66,97,115,101,80,97,114,116))then return _0xB319.Position end
end
end
end
return nil
end
local _0x682B
local function _0x5985()
if _0x682B and _0x682B.Parent then return _0x682B end
local _0x5188,_0xDC59
local _0xA9BA={_0xED34.LocalPlayer.Character,workspace:FindFirstChild(string.char(69,110,101,109,105,101,115)),workspace:FindFirstChild(string.char(67,104,97,114,97,99,116,101,114,115))}
for _0x9A4D,_0xA7B7 in ipairs(workspace:GetDescendants())do
local _0xC448=string.lower(_0xA7B7.Name)
if(string.find(_0xC448,string.char(99,117,112),1,true)or string.find(_0xC448,string.char(103,111,98,108,101,116),1,true))and(_0xA7B7:IsA(string.char(66,97,115,101,80,97,114,116))or _0xA7B7:IsA(string.char(77,111,100,101,108)))then
local _0x782B=false
for _0x9A4D,_0x7113 in ipairs(_0xA9BA)do if _0x7113 and _0xA7B7:IsDescendantOf(_0x7113)then _0x782B=true break end end
if not _0x782B then
local _0x441D=_0xA7B7:IsA(string.char(77,111,100,101,108))and(_0xA7B7.PrimaryPart or _0xA7B7:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116),true))or _0xA7B7
if _0x441D then
local _0x8E05=(_0xA7B7.Name==string.char(67,117,112)and 0 or 5)
if _0xA7B7:FindFirstAncestor(string.char(68,101,115,101,114,116))then _0x8E05=_0x8E05-2 end
if not(_0xA7B7:FindFirstChildWhichIsA(string.char(67,108,105,99,107,68,101,116,101,99,116,111,114),true)or _0xA7B7:FindFirstChildWhichIsA(string.char(80,114,111,120,105,109,105,116,121,80,114,111,109,112,116),true)or _0xA7B7:FindFirstChildWhichIsA(string.char(84,111,117,99,104,84,114,97,110,115,109,105,116,116,101,114),true))then _0x8E05=_0x8E05+3 end
if not _0xDC59 or _0x8E05<_0xDC59 then _0x5188,_0xDC59=_0x441D,_0x8E05 end
end
end
end
end
_0x682B=_0x5188
warn(string.char(91,83,97,98,101,114,93,32,224,184,151,224,184,181,224,185,136,224,185,128,224,184,129,224,185,135,224,184,154,224,184,150,224,185,137,224,184,167,224,184,162,58),_0x5188 and _0x5188:GetFullName()orstring.char(224,185,132,224,184,161,224,185,136,224,184,158,224,184,154))
return _0x5188
end
local function _0x5489(_0xD01C)
local _0x397C=getCharacterRoot()
if not _0xD01C or not _0x397C then return end
local _0x35FB=_0xD01C:FindFirstAncestorOfClass(string.char(77,111,100,101,108))or _0xD01C
for _0x9A4D,_0xA7B7 in ipairs(_0x35FB:GetDescendants())do
if _0xA7B7:IsA(string.char(67,108,105,99,107,68,101,116,101,99,116,111,114))and fireclickdetector then pcall(fireclickdetector,_0xA7B7)
elseif _0xA7B7:IsA(string.char(80,114,111,120,105,109,105,116,121,80,114,111,109,112,116))and fireproximityprompt then pcall(fireproximityprompt,_0xA7B7)
elseif _0xA7B7:IsA(string.char(84,111,117,99,104,84,114,97,110,115,109,105,116,116,101,114))and firetouchinterest then
pcall(function()
firetouchinterest(_0x397C,_0xA7B7.Parent,0)
firetouchinterest(_0x397C,_0xA7B7.Parent,1)
end)
end
end
end
local function _0x068C(_0x441D)
local _0x397C=getCharacterRoot()
if not _0x441D or not _0x397C then return end
local _0x35FB=_0x441D:FindFirstAncestorOfClass(string.char(77,111,100,101,108))or _0x441D
for _0x9A4D,_0xA7B7 in ipairs(_0x35FB:GetDescendants())do
if _0xA7B7:IsA(string.char(67,108,105,99,107,68,101,116,101,99,116,111,114))and fireclickdetector then pcall(fireclickdetector,_0xA7B7)
elseif _0xA7B7:IsA(string.char(80,114,111,120,105,109,105,116,121,80,114,111,109,112,116))and fireproximityprompt then pcall(fireproximityprompt,_0xA7B7)
elseif _0xA7B7:IsA(string.char(84,111,117,99,104,84,114,97,110,115,109,105,116,116,101,114))and firetouchinterest then
pcall(function()
firetouchinterest(_0x397C,_0xA7B7.Parent,0)
firetouchinterest(_0x397C,_0xA7B7.Parent,1)
end)
end
end
end
local function _0x6395(_0x4DDA)
local _0x084E=workspace:FindFirstChild(string.char(77,97,112))
local _0x5188,_0x6B1F
for _0x9A4D,_0xA7B7 in ipairs(_0x084E and _0x084E:GetDescendants()or{})do
if _0xA7B7:IsA(string.char(66,97,115,101,80,97,114,116))then
local _0xD106=string.lower(_0xA7B7.Name)
if string.find(_0xD106,string.char(100,114,105,112),1,true)or string.find(_0xD106,string.char(119,97,116,101,114),1,true)then
local _0x174F=_0x4DDA and(_0xA7B7.Position-_0x4DDA).Magnitude or 0
if(not _0x4DDA or _0x174F<500)and(not _0x6B1F or _0x174F<_0x6B1F)then _0x5188,_0x6B1F=_0xA7B7,_0x174F end
end
end
end
return _0x5188
end
local function _0x40FF(_0x438B,_0x441D)
if not _0x441D or not _0x441D.Parent then return end
requestNpcStream(_0x441D.Position)
local _0x397C=getCharacterRoot()
if _0x397C and(_0x397C.Position-_0x441D.Position).Magnitude>8 then
Move.to(CFrame.new(_0x441D.Position+Vector3.new(0,4,0)),function()return _0xE254(_0x438B)or _0xCA6A(string.char(84,111,114,99,104))~=nil end)
end
local _0xACEF=os.clock()
while not _0xE254(_0x438B)and _0x441D.Parent and not _0xCA6A(string.char(84,111,114,99,104))and os.clock()-_0xACEF<2 do
_0x397C=getCharacterRoot()
if not _0x397C then break end
Move.snap(_0x441D.CFrame)
if firetouchinterest then
firetouchinterest(_0x397C,_0x441D,0)
firetouchinterest(_0x397C,_0x441D,1)
end
task.wait()
end
end
local function _0xD7E7(_0x438B,_0xDD00,_0x52B8)
local _0xACEF=os.clock()
while not _0xE254(_0x438B)and _0x52B8.Parent and _0x52B8.CanCollide and os.clock()-_0xACEF<3 do
local _0x397C=getCharacterRoot()
local _0xB5E3=_0xCA6A(string.char(84,111,114,99,104))
local _0x3201=getHumanoid()
if not _0x397C then break end
if _0xB5E3 and _0xB5E3.Parent~=_0xED34.LocalPlayer.Character and _0x3201 then Equip.tool(_0xB5E3)end
local _0x0BE3=_0xB5E3 and _0xB5E3:FindFirstChild(string.char(72,97,110,100,108,101))
Move.snap(_0x52B8.CFrame)
if _0x0BE3 then
pcall(function()_0x0BE3.CFrame=_0x52B8.CFrame end)
if firetouchinterest then
firetouchinterest(_0x0BE3,_0x52B8,0)
firetouchinterest(_0x0BE3,_0x52B8,1)
for _0x9A4D,_0xA7B7 in ipairs(_0xDD00:GetDescendants())do
if _0xA7B7:IsA(string.char(66,97,115,101,80,97,114,116))and _0xA7B7~=_0x52B8 then
firetouchinterest(_0x0BE3,_0xA7B7,0)
firetouchinterest(_0x0BE3,_0xA7B7,1)
end
end
end
end
task.wait()
end
end
local _0xACCE=false
local function _0xBC71(_0x438B)
if _0xED34.FarmEnabled or _0xED34.BossFarmEnabled or RaidEnabled then return _0xC33E(string.char(224,184,155,224,184,180,224,184,148,32,97,117,116,111,32,102,97,114,109,32,224,184,129,224,185,136,224,184,173,224,184,153))end
if _0xED34.Sea~=1 then return _0xC33E(string.char(224,184,149,224,185,137,224,184,173,224,184,135,224,184,173,224,184,162,224,184,185,224,185,136,32,83,101,97,32,49))end
if getPlayerLevel()<200 then return _0xC33E(string.char(224,184,149,224,185,137,224,184,173,224,184,135,224,185,128,224,184,165,224,185,128,224,184,167,224,184,165,32,50,48,48,32,224,184,130,224,184,182,224,185,137,224,184,153,224,185,132,224,184,155))end
local _0x084E=workspace:FindFirstChild(string.char(77,97,112))
local _0x961A=_0x084E and _0x084E:FindFirstChild(string.char(74,117,110,103,108,101))
local _0xBBA2=_0x961A and _0x961A:FindFirstChild(string.char(70,105,110,97,108))
local _0xF6D2=_0xBBA2 and _0xBBA2:FindFirstChild(string.char(80,97,114,116))
if not _0xF6D2 then
_0xC33E(string.char(224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,185,132,224,184,155,224,185,128,224,184,129,224,184,178,224,184,176,32,74,117,110,103,108,101))
return _0xBF84(_0x438B,Vector3.new(-1612,40,150))
end
if _0xF6D2.Transparency>0 then return _0xC7B4(_0x438B,string.char(83,97,98,101,114,32,69,120,112,101,114,116),Vector3.new(-1461,45,-51))end
local _0x6F1E=_0x961A:FindFirstChild(string.char(81,117,101,115,116,80,108,97,116,101,115))
local _0x9B26=_0x6F1E and _0x6F1E:FindFirstChild(string.char(68,111,111,114))
if _0x9B26 and _0x9B26.CanCollide then
local _0xBE60=false
for _0xD33D=1,5 do
local _0x9508=_0x6F1E:FindFirstChild(string.char(80,108,97,116,101)..i)
local _0x49F6=_0x9508 and _0x9508:FindFirstChild(string.char(66,117,116,116,111,110))
if _0x49F6 and _0x49F6:FindFirstChild(string.char(84,111,117,99,104,73,110,116,101,114,101,115,116))then
_0xBE60=true
_0xE89D(_0x438B,_0x49F6)
if _0xE254(_0x438B)then return end
end
end
if not _0xBE60 then task.wait(0.2)end
return
end
local _0x2520=_0x084E:FindFirstChild(string.char(68,101,115,101,114,116))
local _0xDD00=_0x2520 and _0x2520:FindFirstChild(string.char(66,117,114,110))
local _0x52B8=_0xDD00 and(_0xDD00:IsA(string.char(66,97,115,101,80,97,114,116))and _0xDD00 or _0xDD00:FindFirstChild(string.char(80,97,114,116))or _0xDD00:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116),true))
if _0x52B8 and _0x52B8.CanCollide then
if not _0x2AF6(string.char(84,111,114,99,104))then
_0xC33E(string.char(224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,185,132,224,184,155,224,185,128,224,184,129,224,185,135,224,184,154,224,184,132,224,184,154,224,185,128,224,184,158,224,184,165,224,184,180,224,184,135))
local _0xD4CC=_0x961A:FindFirstChild(string.char(84,111,114,99,104))or _0x961A:FindFirstChild(string.char(84,111,114,99,104),true)
local _0x441D=_0xD4CC and(_0xD4CC:IsA(string.char(66,97,115,101,80,97,114,116))and _0xD4CC or _0xD4CC:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116),true))
if not _0x441D then return _0xBF84(_0x438B,Vector3.new(-1610,12,163))end
_0x40FF(_0x438B,_0x441D)
return
end
_0xC33E(string.char(224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,184,136,224,184,184,224,184,148,224,185,132,224,184,159,224,184,151,224,184,181,224,185,136,32,68,101,115,101,114,116))
if _0xBF84(_0x438B,_0x52B8.Position)then
_0x2AF6(string.char(84,111,114,99,104))
_0xD7E7(_0x438B,_0xDD00,_0x52B8)
end
return
end
local _0x4689,_0xA0AC=_0x81AE(string.char(83,105,99,107,77,97,110))
if not _0xA0AC then return _0xC33E(string.char(224,185,128,224,184,129,224,184,161,224,185,132,224,184,161,224,185,136,224,184,149,224,184,173,224,184,154))end
if _0x4689~=0 then
if not _0xCA6A(string.char(67,117,112))then
_0xACCE=false
local _0xD01C=_0x5985()
local _0xF7C3=_0xD01C and _0xD01C.Position or _0x1052(string.char(115,105,99,107))
if _0xF7C3 then
requestNpcStream(_0xF7C3)
_0xBF84(_0x438B,_0xF7C3+Vector3.new(0,3,0))
if _0xE254(_0x438B)then return end
end
_0x068C(_0xD01C)
local _0x2086,_0xD112=_0x81AE(string.char(71,101,116,67,117,112))
warn(string.char(91,83,97,98,101,114,93,32,71,101,116,67,117,112,32,45,62),_0xD112,_0x2086)
local _0xACEF=os.clock()
while not _0xCA6A(string.char(67,117,112))and not _0xE254(_0x438B)and os.clock()-_0xACEF<3 do task.wait(0.1)end
return
end
local _0xDD5D=_0x2AF6(string.char(67,117,112))
if not _0xDD5D then return end
if not _0xACCE then
local _0xB81A=getIslandPosByName(string.char(70,114,111,122,101,110,32,86,105,108,108,97,103,101))or _0x1052(string.char(115,105,99,107))
local _0x1AD3=_0x6395(_0xB81A)
local _0x7318=_0x1AD3 and _0x1AD3.Position or _0xB81A
if _0x7318 then
requestNpcStream(_0x7318)
_0xBF84(_0x438B,_0x7318+Vector3.new(0,3,0))
if _0xE254(_0x438B)then return end
end
_0x068C(_0x1AD3)
_0x2AF6(string.char(67,117,112))
local _0x1B4C,_0xEFC4=_0x81AE(string.char(70,105,108,108,67,117,112),_0xDD5D)
warn(string.char(91,83,97,98,101,114,93,32,70,105,108,108,67,117,112,32,45,62),_0xEFC4,_0x1B4C)
task.wait(0.3)
_0xACCE=true
end
local _0x1809=_0x1052(string.char(115,105,99,107))
if _0x1809 then
requestNpcStream(_0x1809)
_0xBF84(_0x438B,_0x1809+Vector3.new(0,3,0))
if _0xE254(_0x438B)then return end
end
local _0xB13D=_0x81AE(string.char(83,105,99,107,77,97,110))
warn(string.char(91,83,97,98,101,114,93,32,83,105,99,107,77,97,110,32,45,62),_0xB13D)
return task.wait(0.3)
end
local _0x5F95=_0x81AE(string.char(82,105,99,104,83,111,110))
if _0x5F95==nil then
_0x81AE(string.char(82,105,99,104,83,111,110))
elseif _0x5F95==0 then
return _0xC7B4(_0x438B,string.char(77,111,98,32,76,101,97,100,101,114),Vector3.new(-2850,25,5355))
elseif _0x5F95==1 then
_0xC33E(string.char(224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,185,128,224,184,173,224,184,178,32,82,101,108,105,99,32,224,185,132,224,184,155,224,185,128,224,184,155,224,184,180,224,184,148,224,184,171,224,185,137,224,184,173,224,184,135))
_0x81AE(string.char(82,105,99,104,83,111,110))
task.wait(0.5)
if _0x2AF6(string.char(82,101,108,105,99))and _0xBF84(_0x438B,Vector3.new(-1404.9,30,3.8))then
_0x2AF6(string.char(82,101,108,105,99))
task.wait(1)
end
end
end
local _0xB129,_0xCE6C=false,-math.huge
local function _0xBB43()
if _0xB129 or _0xCA6A(string.char(83,97,98,101,114))then _0xB129=true return true end
if os.clock()-_0xCE6C>=5 then
_0xCE6C=os.clock()
local _0x2B8C,_0xC12C=invoke(5,string.char(103,101,116,73,110,118,101,110,116,111,114,121))
if _0x2B8C and type(_0xC12C)==string.char(116,97,98,108,101)then
for _0x9A4D,_0x3025 in pairs(_0xC12C)do
if type(_0x3025)==string.char(116,97,98,108,101)and _0x3025.Name==string.char(83,97,98,101,114)then _0xB129=true end
end
end
end
return _0xB129
end
local function _0x4F36(_0x438B,_0x880E,fallback,_0x9C7E)
local _0xACEF=os.clock()
while not _0xE254(_0x438B)and os.clock()-_0xACEF<_0x9C7E do
if findThirdMob(_0x880E)then
_0xC7B4(_0x438B,_0x880E,fallback)
return true
end
_0xBF84(_0x438B,fallback)
task.wait(1)
end
return false
end
local function _0x8246()
local _0x4312=workspace:FindFirstChild(string.char(77,97,112))
local _0xB28A=_0x4312 and _0x4312:FindFirstChild(string.char(74,117,110,103,108,101))
local _0x7113=_0xB28A and _0xB28A:FindFirstChild(string.char(70,105,110,97,108))
local _0xF6D2=_0x7113 and(_0x7113:FindFirstChild(string.char(80,97,114,116))or _0x7113:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116),true))
local _0x3120=_0x7113~=nil and _0x7113:FindFirstChild(string.char(72,97,110,100,108,101))~=nil
return _0x4312,_0xB28A,_0xF6D2,_0x3120
end
local function _0x32BD()
local _0x4312=workspace:FindFirstChild(string.char(77,97,112))
local _0xA7B7=_0x4312 and _0x4312:FindFirstChild(string.char(68,101,115,101,114,116))
local _0xFA12=_0xA7B7 and _0xA7B7:FindFirstChild(string.char(66,117,114,110))
local _0x7C8B=_0xFA12 and(_0xFA12:IsA(string.char(66,97,115,101,80,97,114,116))and _0xFA12 or _0xFA12:FindFirstChild(string.char(80,97,114,116))or _0xFA12:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116),true))
return _0xFA12,_0x7C8B
end
local function _0xDB71(_0x438B)
if _0xBB43()then return end
if _0xED34.FarmEnabled or _0xED34.BossFarmEnabled or RaidEnabled then return end
if _0xED34.Sea~=1 then
if getPlayerLevel()>=200 then travelToSea(1)end
return
end
if getPlayerLevel()<200 then return end
local _0x084E,_0x961A,_0xF6D2,_0x3120=_0x8246()
if not _0x961A then
_0xBF84(_0x438B,Vector3.new(-1612,40,150))
return
end
if not _0x3120 then
local _0x6F1E=_0x961A:FindFirstChild(string.char(81,117,101,115,116,80,108,97,116,101,115))
local _0x9B26=_0x6F1E and _0x6F1E:FindFirstChild(string.char(68,111,111,114))
if _0x9B26 and _0x9B26.CanCollide then
for _0xD33D=1,5 do
local _0x9508=_0x6F1E:FindFirstChild(string.char(80,108,97,116,101)..i)
local _0x49F6=_0x9508 and _0x9508:FindFirstChild(string.char(66,117,116,116,111,110))
if _0x49F6 and _0x49F6:FindFirstChild(string.char(84,111,117,99,104,73,110,116,101,114,101,115,116))then
_0xE89D(_0x438B,_0x49F6)
if _0xE254(_0x438B)then return end
end
end
return
end
local _0xDD00,_0x52B8=_0x32BD()
if not _0x52B8 and not _0xCA6A(string.char(84,111,114,99,104))then
local _0xCF70=getIslandPosByName(string.char(68,101,115,101,114,116))
if _0xCF70 then
requestNpcStream(_0xCF70)
_0xBF84(_0x438B,_0xCF70)
end
local _0xACEF=os.clock()
while not _0x52B8 and not _0xE254(_0x438B)and os.clock()-_0xACEF<8 do
task.wait(0.2)
_0xDD00,_0x52B8=_0x32BD()
end
if _0xE254(_0x438B)then return end
end
if _0x52B8 and _0x52B8.CanCollide then
if not _0xCA6A(string.char(84,111,114,99,104))then
local _0xD4CC=_0x961A:FindFirstChild(string.char(84,111,114,99,104))or _0x961A:FindFirstChild(string.char(84,111,114,99,104),true)
local _0x441D=_0xD4CC and(_0xD4CC:IsA(string.char(66,97,115,101,80,97,114,116))and _0xD4CC or _0xD4CC:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116),true))
if _0x441D then _0x40FF(_0x438B,_0x441D)else _0xBF84(_0x438B,Vector3.new(-1610,12,163))end
return
end
requestNpcStream(_0x52B8.Position)
if _0xBF84(_0x438B,_0x52B8.Position)then
_0x2AF6(string.char(84,111,114,99,104))
_0xD7E7(_0x438B,_0xDD00,_0x52B8)
end
return
end
local _0x4689,_0xA0AC=_0x81AE(string.char(83,105,99,107,77,97,110))
if not _0xA0AC then return end
if _0x4689~=0 then
if not _0xCA6A(string.char(67,117,112))then
local _0xD01C=_0x5985()
local _0xF7C3=_0xD01C and _0xD01C.Position or _0x1052(string.char(115,105,99,107))
if _0xF7C3 then
requestNpcStream(_0xF7C3)
_0xBF84(_0x438B,_0xF7C3+Vector3.new(0,3,0))
if _0xE254(_0x438B)then return end
end
_0x068C(_0xD01C)
local _0x2086,_0xD112=_0x81AE(string.char(71,101,116,67,117,112))
warn(string.char(91,83,97,98,101,114,93,32,71,101,116,67,117,112,32,45,62),_0xD112,_0x2086)
local _0xACEF=os.clock()
while not _0xCA6A(string.char(67,117,112))and not _0xE254(_0x438B)and os.clock()-_0xACEF<3 do task.wait(0.1)end
end
local _0xDD5D=_0x2AF6(string.char(67,117,112))
if not _0xDD5D then return end
if not _0xACCE then
local _0xB81A=getIslandPosByName(string.char(70,114,111,122,101,110,32,86,105,108,108,97,103,101))or _0x1052(string.char(115,105,99,107))
local _0x1AD3=_0x6395(_0xB81A)
local _0x7318=_0x1AD3 and _0x1AD3.Position or _0xB81A
if _0x7318 then
requestNpcStream(_0x7318)
_0xBF84(_0x438B,_0x7318+Vector3.new(0,3,0))
if _0xE254(_0x438B)then return end
end
if not _0x1AD3 then
task.wait(0.5)
_0x1AD3=_0x6395(_0xB81A)
if _0x1AD3 then _0xBF84(_0x438B,_0x1AD3.Position+Vector3.new(0,3,0))end
end
_0x068C(_0x1AD3)
_0x2AF6(string.char(67,117,112))
local _0x1B4C,_0xEFC4=_0x81AE(string.char(70,105,108,108,67,117,112),_0xDD5D)
warn(string.char(91,83,97,98,101,114,93,32,70,105,108,108,67,117,112,32,45,62),_0xEFC4,_0x1B4C)
task.wait(0.3)
_0xACCE=true
end
local _0x1809=_0x1052(string.char(115,105,99,107))
if _0x1809 then
requestNpcStream(_0x1809)
_0xBF84(_0x438B,_0x1809+Vector3.new(0,3,0))
if _0xE254(_0x438B)then return end
end
warn(string.char(91,83,97,98,101,114,93,32,83,105,99,107,77,97,110,32,45,62),_0x81AE(string.char(83,105,99,107,77,97,110)))
return
end
_0xACCE=false
local _0x5F95=_0x81AE(string.char(82,105,99,104,83,111,110))
if _0x5F95==nil then
_0x81AE(string.char(82,105,99,104,83,111,110))
return
elseif _0x5F95==0 then
_0x4F36(_0x438B,string.char(77,111,98,32,76,101,97,100,101,114),Vector3.new(-2850,25,5355),120)
return
elseif _0x5F95==1 then
_0x81AE(string.char(82,105,99,104,83,111,110))
task.wait(0.5)
local _0x4C10=_0xF6D2 and _0xF6D2.Position or Vector3.new(-1404.9,30,3.8)
requestNpcStream(_0x4C10)
if _0x2AF6(string.char(82,101,108,105,99))and _0xBF84(_0x438B,_0x4C10)then
_0x2AF6(string.char(82,101,108,105,99))
local _0xACEF=os.clock()
while not _0xE254(_0x438B)and os.clock()-_0xACEF<6 do
local _0x9A4D,_0x9A4D,_0x9A4D,_0xF030=_0x8246()
if _0xF030 then break end
task.wait(0.2)
end
end
return
end
return
end
_0x4F36(_0x438B,string.char(83,97,98,101,114,32,69,120,112,101,114,116),Vector3.new(-1461,45,-51),120)
end
_0xED34.Logic.AutoSaber=function(_0xBE4C)
AutoSaberEnabled=_0xBE4C
_0x4D36+=1
local _0x438B=_0x4D36
if not _0xBE4C then
_0xED34.AttackTarget=nil
if not isAnyAutomationActive()then Move.stop()end
return
end
task.spawn(function()
while not _0xE254(_0x438B)do
if _0xBB43()then
_0xC33E(string.char(224,185,132,224,184,148,224,185,137,224,184,148,224,184,178,224,184,154,32,83,97,98,101,114,32,224,185,129,224,184,165,224,185,137,224,184,167))
AutoSaberEnabled=false
_0xED34.AttackTarget=nil
Move.stop()
break
end
local _0x2B8C=pcall(_0xDB71,_0x438B)
task.wait(_0x2B8C and 1 or 3)
end
end)
end
end)()
_0xED34.Logic.AutoFactory=function(_0xBE4C)
AutoFactoryEnabled=_0xBE4C
AutoFactoryRun+=1
local _0x438B=AutoFactoryRun
if not _0xBE4C then endFactory()return end
if _0xED34.Sea~=2 then travelToSea(2)return end
task.spawn(function()
while AutoFactoryEnabled and _0x438B==AutoFactoryRun do
local _0x2B8C,_0x818C=pcall(factoryStep,_0x438B)
if not _0x2B8C then task.wait(2)end
task.wait(FactoryActive and 0 or 1)
end
end)
end
_0xED34.RarityNames={[0]=string.char(67,111,109,109,111,110),[1]=string.char(85,110,99,111,109,109,111,110),[2]=string.char(82,97,114,101),[3]=string.char(76,101,103,101,110,100,97,114,121),[4]=string.char(77,121,116,104,105,99,97,108)}
_0xED34.FruitsByRarity={
Common=string.char(82,111,99,107,101,116,44,83,112,105,110,44,66,108,97,100,101,44,83,112,114,105,110,103,44,66,111,109,98,44,83,109,111,107,101,44,83,112,105,107,101),
Uncommon=string.char(70,108,97,109,101,44,73,99,101,44,83,97,110,100,44,68,97,114,107,44,69,97,103,108,101,44,68,105,97,109,111,110,100),
Rare=string.char(76,105,103,104,116,44,82,117,98,98,101,114,44,71,104,111,115,116,44,77,97,103,109,97),
Legendary=string.char(81,117,97,107,101,44,66,117,100,100,104,97,44,76,111,118,101,44,67,114,101,97,116,105,111,110,44,83,112,105,100,101,114,44,83,111,117,110,100,44,80,104,111,101,110,105,120,44,80,111,114,116,97,108,44,76,105,103,104,116,110,105,110,103,44,80,97,105,110,44,66,108,105,122,122,97,114,100),
Mythical=string.char(71,114,97,118,105,116,121,44,77,97,109,109,111,116,104,44,84,45,82,101,120,44,68,111,117,103,104,44,83,104,97,100,111,119,44,86,101,110,111,109,44,71,97,115,44,83,112,105,114,105,116,44,84,105,103,101,114,44,89,101,116,105,44,77,97,103,110,101,116,44,75,105,116,115,117,110,101,44,67,111,110,116,114,111,108,44,68,114,97,103,111,110),
}
function _0xED34.rarityOf(_0x3025)
for _0xDDAD,_0x4B78 in pairs(_0xED34.FruitsByRarity)do
for _0x880E in string.gmatch(_0x4B78,string.char(91,94,44,93,43))do
if string.sub(_0x3025.Name,1,#_0x880E+1)==_0x880E..string.char(45)then return _0xDDAD end
end
end
return _0xED34.RarityNames[tonumber(_0x3025.Rarity)or -1]
end
function _0xED34.heldChipFruit()
for _0x9A4D,_0x5F2B in ipairs(backpackFruits())do
local _0x0147=string.match(_0x5F2B.Name,string.char(94,40,46,45,41,32,70,114,117,105,116,36))
local _0x880E=_0x5F2B:GetAttribute(string.char(79,114,105,103,105,110,97,108,78,97,109,101))or(_0x0147 and _0x0147..string.char(45)..base)
local _0xDDAD=_0x880E and _0xED34.rarityOf({Name=_0x880E})
if _0xDDAD and table.find(ChipRarity,_0xDDAD)then return _0x5F2B,_0x880E end
end
end
function _0xED34.tradeFruitChip(_0x46B6)
local _0xCA6A,_0x7239=_0xED34.heldChipFruit()
if not _0xCA6A then
storeFruits(fruitPrices()or{},function()return true end)
task.wait(0.5)
if #backpackFruits()>0 then
return
end
local _0xC12C=readStoredFruits()
if not _0xC12C then return end
local _0x5188=math.huge
for _0x9A4D,_0x3025 in ipairs(_0xC12C)do
local _0xDDAD=_0xED34.rarityOf(_0x3025)
local _0xE560=tonumber(_0x3025.Value)or tonumber(_0x3025.Price)or 0
if _0xDDAD and table.find(ChipRarity,_0xDDAD)and _0xE560<_0x5188 then
_0x7239,_0x5188=_0x3025.Name,_0xE560
end
end
if not _0x7239 then
return
end
if not _0x46B6()then return end
local _0xA0AC,_0xB59A=invoke(8,string.char(76,111,97,100,70,114,117,105,116),_0x7239)
local _0xACEF=os.clock()
while #backpackFruits()==0 and os.clock()-_0xACEF<5 do task.wait(0.2)end
_0xCA6A=backpackFruits()[1]
if not _0xCA6A then return end
end
local _0x3201=getHumanoid()
if not _0x3201 or not _0x46B6()then return end
Equip.tool(_0xCA6A)
task.wait(0.5)
local _0x9A4D,_0xB59A=invoke(5,string.char(82,97,105,100,115,78,112,99),string.char(83,101,108,101,99,116),RaidChip)
end
_0xED34.Logic.AutoBuyChip=function(_0xBE4C)
RaidBuyEnabled=_0xBE4C
RaidBuyRun+=1
local _0x438B=RaidBuyRun
if not _0xBE4C then return end
local function _0x46B6()return RaidBuyEnabled and _0x438B==RaidBuyRun end
local function _0xCA4E(_0x42E7)Notify(string.char(65,117,116,111,32,66,117,121,32,67,104,105,112),_0x42E7,8)end
local function _0xFA70()
if _0xED34.FarmEnabled or _0xED34.BossFarmEnabled or _0xED34.AutoSecondSeaEnabled or AutoThirdSeaEnabled then return false end
local _0xF7C3=getNpcPosByName(string.char(77,121,115,116,101,114,105,111,117,115,32,83,99,105,101,110,116,105,115,116))
if not _0xF7C3 then
local _0x084E=workspace:FindFirstChild(string.char(77,97,112))
local _0x0147=_0x084E and _0x084E:FindFirstChild(_0xED34.Sea==3 andstring.char(66,111,97,116,32,67,97,115,116,108,101)orstring.char(67,105,114,99,108,101,73,115,108,97,110,100))
_0xF7C3=_0x0147 and _0x0147:GetPivot().Position
end
if not _0xF7C3 then return false end
ChipTravel=true
pcall(function()
Move.to(CFrame.new(_0xF7C3+Vector3.new(0,4,0)),function()return not _0x46B6()end)
task.wait(1)
local _0xB319=getNpcPosByName(string.char(77,121,115,116,101,114,105,111,117,115,32,83,99,105,101,110,116,105,115,116))
if _0xB319 then
Move.to(CFrame.new(_0xB319+Vector3.new(0,4,0)),function()return not _0x46B6()end)
task.wait(0.5)
end
end)
ChipTravel=false
return _0x46B6()
end
task.spawn(function()
local _0x9ED6=-math.huge
while _0x46B6()do
local _0x50ED=1
if raidIsland()and not hasRaidChip()and not RaidEnabled then
_0xCA4E(string.char(224,184,163,224,184,176,224,184,154,224,184,154,224,185,128,224,184,171,224,185,135,224,184,153,224,184,167,224,185,136,224,184,178,224,184,132,224,184,184,224,184,147,224,184,173,224,184,162,224,184,185,224,185,136,224,185,131,224,184,129,224,184,165,224,185,137,224,185,128,224,184,129,224,184,178,224,184,176,32,82,97,105,100,32,224,185,128,224,184,165,224,184,162,224,184,162,224,184,177,224,184,135,224,185,132,224,184,161,224,185,136,224,184,139,224,184,183,224,185,137,224,184,173))
_0x50ED=30
end
if hasRaidChip()or raidIsland()then
_0x9ED6=os.clock()
elseif os.clock()-_0x9ED6>15 then
if _0x46B6()and not hasRaidChip()then
local _0x2B8C,_0xB59A=invoke(5,string.char(82,97,105,100,115,78,112,99),string.char(83,101,108,101,99,116),RaidChip,string.char(66,101,108,105))
task.wait(1)
if _0x46B6()and not hasRaidChip()and _0xFA70()then
if _0x46B6()and not hasRaidChip()then
_0x2B8C,_0xB59A=invoke(5,string.char(82,97,105,100,115,78,112,99),string.char(83,101,108,101,99,116),RaidChip,string.char(66,101,108,105))
task.wait(1)
end
if not isAnyAutomationActive()then Move.stop()end
end
if _0x46B6()and not hasRaidChip()then
_0xCA4E(string.char(224,184,139,224,184,183,224,185,137,224,184,173,224,184,138,224,184,180,224,184,155,32)..tostring(RaidChip)..string.char(32,224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137,32,224,185,128,224,184,129,224,184,161,224,184,149,224,184,173,224,184,154,58,32)..(_0x2B8C and tostring(_0xB59A)orstring.char(224,185,132,224,184,161,224,185,136,224,184,149,224,184,173,224,184,154,224,184,129,224,184,165,224,184,177,224,184,154)))
end
end
_0x50ED=8
end
task.wait(_0x50ED)
end
end)
end
function _0xED34.raidStep(_0x438B)
if ChipTravel then return end
if _0xED34.FarmEnabled or _0xED34.BossFarmEnabled or _0xED34.AutoSecondSeaEnabled or AutoThirdSeaEnabled then
return
end
local _0x397C=getCharacterRoot()
local _0x3201=getHumanoid()
if not _0x397C or not _0x3201 or _0x3201.Health<=0 then return end
local function _0xE254()return not RaidEnabled or _0x438B~=RaidRun end
local _0xB720=raidIsland()
if not _0xB720 then
_0xED34.AttackTarget=nil
Move.stop()
if not hasRaidChip()or os.clock()-(RaidStartAt or -math.huge)<20 then return end
if not fireclickdetector then
RaidStartAt=os.clock()
Notify(string.char(65,117,116,111,32,70,97,114,109,32,82,97,105,100),string.char(224,184,149,224,184,177,224,184,167,224,184,163,224,184,177,224,184,153,224,184,153,224,184,181,224,185,137,224,184,129,224,184,148,224,184,155,224,184,184,224,185,136,224,184,161,224,185,128,224,184,163,224,184,180,224,185,136,224,184,161,224,184,148,224,184,177,224,184,153,224,185,131,224,184,171,224,185,137,224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137,32,224,184,149,224,185,137,224,184,173,224,184,135,224,184,129,224,184,148,224,185,128,224,184,173,224,184,135),8)
return
end
local function _0x35AF()
local _0x084E=workspace:FindFirstChild(string.char(77,97,112))
local _0x0147=_0x084E and _0x084E:FindFirstChild(_0xED34.Sea==3 andstring.char(66,111,97,116,32,67,97,115,116,108,101)orstring.char(67,105,114,99,108,101,73,115,108,97,110,100))
local _0x6BD7=_0x0147 and _0x0147:FindFirstChild(string.char(82,97,105,100,83,117,109,109,111,110,50),true)
local _0xB628=_0x6BD7 and _0x6BD7:FindFirstChildWhichIsA(string.char(67,108,105,99,107,68,101,116,101,99,116,111,114),true)
local _0x441D=_0xB628 and _0xB628.Parent
if _0x441D and _0x441D:IsA(string.char(66,97,115,101,80,97,114,116))then return _0xB628,_0x441D.Position,_0x0147 end
return nil,nil,_0x0147
end
local function _0x3AF6(_0xF7C3)
Move.to(CFrame.new(_0xF7C3+Vector3.new(0,4,0)),_0xE254)
task.wait(0.5)
end
local _0xB628,_0xF7C3,_0x0147=_0x35AF()
if not _0xB628 thenlocal _0x4DDA=getNpcPosByName(string.char(77,121,115,116,101,114,105,111,117,115,32,83,99,105,101,110,116,105,115,116))or(_0x0147 and _0x0147:GetPivot().Position)
if _0x4DDA then _0x3AF6(_0x4DDA)end
_0xB628,_0xF7C3=_0x35AF()
end
if _0xB628 and not _0xE254()and(_0x397C.Position-_0xF7C3).Magnitude>12 then _0x3AF6(_0xF7C3)end
Move.stop()
if _0xE254()or not hasRaidChip()then return end
RaidStartAt=os.clock()
if _0xB628 then
fireclickdetector(_0xB628)
else
Notify(string.char(65,117,116,111,32,70,97,114,109,32,82,97,105,100),string.char(224,184,171,224,184,178,224,184,155,224,184,184,224,185,136,224,184,161,224,185,128,224,184,163,224,184,180,224,185,136,224,184,161,224,184,148,224,184,177,224,184,153,224,185,132,224,184,161,224,185,136,224,185,128,224,184,136,224,184,173),8)
end
return
end
setNoclip(true)
ensureHoverVelocity(_0x397C)
local _0x2958=KillAuraEnabled and(tonumber(string.match(_0xB720.Name,string.char(37,100,43)))or 0)>=4
if _0x2958 then killAuraMobs()end
local _0x0352,_0x5188=nil,1000
local _0x1318=_0xED34.AttackTarget
if _0x1318 and isEnemyMob(_0x1318)and getHitPart(_0x1318)and(getHitPart(_0x1318).Position-_0xB720.Position).Magnitude<_0x5188 then
_0x0352,_0x5188=_0x1318,0
end
local _0x268C=workspace:FindFirstChild(string.char(69,110,101,109,105,101,115))
for _0x9A4D,_0x4312 in ipairs(_0x268C and _0x268C:GetChildren() or {})do
local _0x441D=isAlive(_0x4312)and getHitPart(_0x4312)
if _0x441D then
local _0xA7B7=(_0x441D.Position-_0xB720.Position).Magnitude
if _0xA7B7<_0x5188 then _0x0352,_0x5188=_0x4312,_0xA7B7 end
end
end
_0xED34.AttackTarget=_0x0352
local _0x441D=_0x0352 and getHitPart(_0x0352)
local _0xC8BB=_0x441D and _0x441D.Position+farmOffset()
or _0xB720.Position+Vector3.new(0,60,0)Combat.approach(CFrame.new(_0xC8BB),4,function()
if _0x2958 then killAuraMobs()end
return _0xE254()or(_0x0352~=nil and not isAlive(_0x0352))
end,Move.direct)
end
_0xED34.Logic.AutoRaid=function(_0xBE4C)
RaidEnabled=_0xBE4C
RaidRun+=1
local _0x438B=RaidRun
if not _0xBE4C then
_0xED34.AttackTarget=nil
if not isAnyAutomationActive()then Move.stop()setNoclip(false)end
return
end
if _0xED34.Sea==1 then travelToSea(2)return end
task.spawn(function()
while RaidEnabled and _0x438B==RaidRun do
local _0x2B8C,_0x818C=pcall(_0xED34.raidStep,_0x438B)
if not _0x2B8C then task.wait(2)end
task.wait()end
end)
end
_0xED34.Logic.AutoSecondSea=function(_0xBE4C)
_0xED34.AutoSecondSeaEnabled=_0xBE4C
_0xED34.AutoSecondSeaRun+=1
local _0xC252=_0xED34.AutoSecondSeaRun
if not _0xBE4C then
_0xED34.AttackTarget=nil
_0xED34.SecondSeaBusyKey=false
if not _0xED34.FarmEnabled then
setFlyHighlight(false)
Move.stop()
end
return
end
if isSecondSeaQuestCompleted(true)then
_0xED34.AutoSecondSeaEnabled=false
pcall(function()
logOnly({
Title=string.char(65,117,116,111,32,83,101,99,111,110,100,32,83,101,97),
Content=string.char(224,184,151,224,184,179,224,185,128,224,184,132,224,184,167,224,184,170,224,185,132,224,184,155,224,185,130,224,184,165,224,184,129,32,50,32,224,185,128,224,184,170,224,184,163,224,185,135,224,184,136,224,185,129,224,184,165,224,185,137,224,184,167,32,224,184,130,224,185,137,224,184,178,224,184,161,224,184,129,224,184,178,224,184,163,224,184,151,224,184,179,224,184,135,224,184,178,224,184,153),
Duration=3,
Type=string.char(105,110,102,111),
})
end)
return
end
task.spawn(function()
while _0xED34.AutoSecondSeaEnabled and _0xC252==_0xED34.AutoSecondSeaRun do
if isSecondSeaQuestCompleted(false)then
_0xED34.AutoSecondSeaEnabled=false
break
end
if not FactoryBusy and getPlayerLevel()>=700 then
if _0xED34.Sea~=1 then
travelToSea(1)
else
pcall(doSecondSeaQuest,_0xC252)
end
end
task.wait(3)
end
end)
end
_0xED34.StatBlock={}
_0xED34.Logic.AutoStats=function(_0xBE4C)
_0xED34.AutoStatsEnabled=_0xBE4C
_0xED34.AutoStatsRun+=1
local _0xC252=_0xED34.AutoStatsRun
if not _0xBE4C then return end
task.spawn(function()
while _0xED34.AutoStatsEnabled and _0xC252==_0xED34.AutoStatsRun do
pcall(function()local _0xA266=getStatPoints()
if _0xA266>0 then
local _0x9FF5={}
for _0x9A4D,_0x880E in ipairs(_0xED34.SelectedStats)do
local _0xA0D9=_0xED34.StatMap[_0x880E] or _0x880E
local _0x04DC=_0xED34.StatBlock[_0xA0D9]
if not _0x04DC or os.clock()>=_0x04DC then
local _0x65F9=getStatLevel(_0xA0D9)
if not _0x65F9 or _0x65F9<_0xED34.MaxStat then
_0x9FF5[#_0x9FF5+1]={
_0xA0D9=_0xA0D9,
_0x48A6=_0x65F9,
room=_0x65F9 and(_0xED34.MaxStat - _0x65F9)or math.huge,
}
end
end
end
if #_0x9FF5>0 then
local _0x394F=math.floor(_0xA266/#_0x9FF5)
local _0xB50A=_0xA266 % #_0x9FF5
for _0xD33D,s in ipairs(_0x9FF5)do
if not _0xED34.AutoStatsEnabled or _0xC252 ~=_0xED34.AutoStatsRun then break end
local _0xBA99=math.min(_0x394F+(_0xD33D<=_0xB50A and 1 or 0),s.room)
if _0xBA99>0 then
invoke(3,string.char(65,100,100,80,111,105,110,116),s.arg,_0xBA99)
task.wait(0.15)
local _0x47C6=getStatLevel(s.arg)
if s.level and _0x47C6 and _0x47C6<=s.level then
_0xED34.StatBlock[s.arg]=os.clock()+30
end
end
end
if getStatPoints()>=_0xA266 then
for _0x9A4D,s in ipairs(_0x9FF5)do
if not s.level then
_0xED34.StatBlock[s.arg]=os.clock()+30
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
_0xED34.StyleInfo={
[string.char(68,97,114,107,32,83,116,101,112)]={string.char(66,108,97,99,107,32,76,101,103),{string.char(68,97,114,107,32,83,116,101,112,32,84,101,97,99,104,101,114)}},
[string.char(69,108,101,99,116,114,111)]={string.char(69,108,101,99,116,114,111),{string.char(77,97,100,32,83,99,105,101,110,116,105,115,116)}},
[string.char(87,97,116,101,114,32,75,117,110,103,32,70,117)]={string.char(70,105,115,104,109,97,110,32,75,97,114,97,116,101),{string.char(87,97,116,101,114,32,75,117,110,103,32,70,117,32,84,101,97,99,104,101,114),string.char(87,97,116,101,114,32,75,117,110,103,45,102,117,32,84,101,97,99,104,101,114)}},
[string.char(68,114,97,103,111,110,32,66,114,101,97,116,104)]={string.char(68,114,97,103,111,110,32,67,108,97,119),{string.char(83,97,98,105)}},
[string.char(83,117,112,101,114,104,117,109,97,110)]={string.char(83,117,112,101,114,104,117,109,97,110),{string.char(77,97,114,116,105,97,108,32,65,114,116,115,32,77,97,115,116,101,114)}},
[string.char(68,101,97,116,104,32,83,116,101,112)]={string.char(68,101,97,116,104,32,83,116,101,112),{string.char(80,104,111,101,121,117,44,32,116,104,101,32,82,101,102,111,114,109,101,100),string.char(80,104,111,101,121,117,32,116,104,101,32,82,101,102,111,114,109,101,100)}},
[string.char(83,104,97,114,107,109,97,110,32,75,97,114,97,116,101)]={string.char(83,104,97,114,107,109,97,110,32,75,97,114,97,116,101),{string.char(83,104,97,114,107,109,97,110,32,84,101,97,99,104,101,114),string.char(68,97,105,103,114,111,99,107,44,32,116,104,101,32,83,104,97,114,107,109,97,110)}},
[string.char(69,108,101,99,116,114,105,99,32,67,108,97,119)]={string.char(69,108,101,99,116,114,105,99,32,67,108,97,119),{string.char(80,114,101,118,105,111,117,115,32,72,101,114,111)}},
[string.char(68,114,97,103,111,110,32,84,97,108,111,110)]={string.char(68,114,97,103,111,110,32,84,97,108,111,110),{string.char(85,122,111,116,104)}},
[string.char(71,111,100,104,117,109,97,110)]={string.char(71,111,100,104,117,109,97,110),{string.char(65,110,99,105,101,110,116,32,77,111,110,107)}},
[string.char(83,97,110,103,117,105,110,101,32,65,114,116)]={string.char(83,97,110,103,117,105,110,101,32,65,114,116),{string.char(83,104,97,102,105)}},
}
_0xED34.StyleInfo[string.char(83,108,105,110,103,115,104,111,116)]={string.char(83,108,105,110,103,115,104,111,116),{string.char(87,101,97,112,111,110,32,68,101,97,108,101,114)}}
_0xED34.StyleInfo[string.char(77,117,115,107,101,116)]={string.char(77,117,115,107,101,116),{string.char(87,101,97,112,111,110,32,68,101,97,108,101,114)}}
_0xED34.StyleInfo[string.char(70,108,105,110,116,108,111,99,107)]={string.char(70,108,105,110,116,108,111,99,107),{string.char(87,101,97,112,111,110,32,68,101,97,108,101,114)}}
_0xED34.StyleInfo[string.char(82,101,102,105,110,101,100,32,83,108,105,110,103,115,104,111,116)]={string.char(82,101,102,105,110,101,100,32,83,108,105,110,103,115,104,111,116),{string.char(65,100,118,97,110,99,101,100,32,87,101,97,112,111,110,32,68,101,97,108,101,114)}}
_0xED34.StyleInfo[string.char(68,117,97,108,32,70,108,105,110,116,108,111,99,107)]={string.char(68,117,97,108,32,70,108,105,110,116,108,111,99,107),{string.char(65,100,118,97,110,99,101,100,32,87,101,97,112,111,110,32,68,101,97,108,101,114)}}
_0xED34.StyleInfo[string.char(67,97,110,110,111,110)]={string.char(67,97,110,110,111,110),{string.char(65,100,118,97,110,99,101,100,32,87,101,97,112,111,110,32,68,101,97,108,101,114)}}
_0xED34.BuyingStyle=false
function findStyleTool(_0x880E)
local _0x4B78=_0x880E==string.char(69,108,101,99,116,114,111)and{string.char(69,108,101,99,116,114,111),string.char(69,108,101,99,116,114,105,99)}or{_0x880E}
for _0x9A4D,_0xF116 in ipairs({_0xED34.LocalPlayer.Character,_0xED34.LocalPlayer:FindFirstChildOfClass(string.char(66,97,99,107,112,97,99,107))})do
for _0x9A4D,_0xD106 in ipairs(_0x4B78)do
local _0x5F2B=_0xF116 and _0xF116:FindFirstChild(_0xD106)
if _0x5F2B then return _0x5F2B end
end
end
return nil
end
_0xED34.Logic.BuyStyle=function(_0x6742,_0x948A,_0xB4BC)
if _0xED34.StyleInfo[_0x6742]and not findStyleTool(_0xED34.StyleInfo[_0x6742][1])and notEnoughMoney(_0x6742)then return end
if _0x6742==string.char(69,108,101,99,116,114,111)and RequestElectro then return RequestElectro()end
local _0x6F8F=logOnly
if _0xED34.BuyingStyle then return _0x6F8F(string.char(224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,184,139,224,184,183,224,185,137,224,184,173,224,184,173,224,184,162,224,184,185,224,185,136,32,224,184,163,224,184,173,224,184,170,224,184,177,224,184,129,224,184,132,224,184,163,224,184,185,224,185,136))end
_0xED34.BuyingStyle=true
local _0x2B8C,_0x818C=pcall(function()
local _0xCA6A,_0x6BB8=_0xED34.StyleInfo[_0x6742][1],_0xED34.StyleInfo[_0x6742][2]
local function _0xD97D()
return findStyleTool(_0xCA6A)
end
local _0x0053=string.char(224,185,132,224,184,161,224,185,136,224,184,161,224,184,181,224,184,132,224,184,179,224,184,149,224,184,173,224,184,154)local function _0xE703(_0x74F7)
local _0x55C7=os.clock()
if _0xB4BC then invoke(_0x74F7 or 5,table.unpack(_0xB4BC))end
local _0xFB9C,_0x7B7B=invoke(_0x74F7 or 5,table.unpack(_0x948A))
if _0xFB9C then _0x0053=tostring(_0x7B7B)end
local _0xACEF=os.clock()
if _0x74F7 then _0xACEF=_0x55C7 end
while not _0xD97D()and os.clock()- _0xACEF<(_0x74F7 or 2)do task.wait(0.05)end
return _0xD97D()~=nil
end
if _0xD97D()then return _0x6F8F(string.char(224,184,161,224,184,181,224,184,171,224,184,161,224,184,177,224,184,148,224,184,153,224,184,181,224,185,137,224,184,173,224,184,162,224,184,185,224,185,136,224,185,129,224,184,165,224,185,137,224,184,167))end
if _0xE703(1)then return _0x6F8F(string.char(224,184,139,224,184,183,224,185,137,224,184,173,224,184,170,224,184,179,224,185,128,224,184,163,224,185,135,224,184,136),string.char(115,117,99,99,101,115,115))end
local _0xB319,_0xF7C3
for _0x9A4D,_0xD106 in ipairs(_0x6BB8)do
_0xF7C3=getNpcPosByName(_0xD106)
if _0xF7C3 then _0xB319=_0xD106 break end
end
if not _0xB319 then
return _0x6F8F(string.char(224,185,132,224,184,161,224,185,136,224,184,158,224,184,154,224,184,132,224,184,163,224,184,185,224,184,170,224,184,173,224,184,153,224,185,131,224,184,153,224,184,151,224,184,176,224,185,128,224,184,165,224,184,153,224,184,181,224,185,137,58,32).. table.concat(_0x6BB8,string.char(32,47,32)),string.char(101,114,114,111,114))
end
if _0xED34.FarmEnabled or _0xED34.BossFarmEnabled or _0xED34.AutoSecondSeaEnabled then
return _0x6F8F(string.char(224,184,155,224,184,180,224,184,148,224,184,173,224,184,173,224,185,130,224,184,149,224,185,137,224,184,159,224,184,178,224,184,163,224,185,140,224,184,161,224,184,129,224,185,136,224,184,173,224,184,153,32,224,185,129,224,184,165,224,185,137,224,184,167,224,184,129,224,184,148,224,184,139,224,184,183,224,185,137,224,184,173,224,184,173,224,184,181,224,184,129,224,184,132,224,184,163,224,184,177,224,185,137,224,184,135),string.char(101,114,114,111,114))
end
_0x6F8F(string.char(224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,184,154,224,184,180,224,184,153,224,185,132,224,184,155,224,184,171,224,184,178,32).. _0xB319)
SelectedNpc=_0xB319
_0xED34.Logic.TeleportGo(string.char(110,112,99),true)
local _0x438B,_0x5A23=TeleportRun,false
local _0xACEF=os.clock()
while TeleportActive and TeleportRun==_0x438B and os.clock()- _0xACEF<180 do
local _0x397C=getCharacterRoot()
_0xF7C3=getNpcPosByName(_0xB319)or _0xF7C3
if _0x397C and(_0x397C.Position - _0xF7C3).Magnitude<=10 then _0x5A23=true break end
if _0xED34.Zone.lock and _0xED34.Zone.of(_0xF7C3)==string.char(117,110,100,101,114,119,97,116,101,114)then _0xED34.Zone.lock=nil end
task.wait(0.2)
end
if TeleportRun ~=_0x438B then return end
local _0xFDEC=_0x5A23 and _0xE703()
_0xED34.Logic.TeleportGo(string.char(110,112,99),false)
if _0xFDEC then
_0x6F8F(string.char(224,184,139,224,184,183,224,185,137,224,184,173,224,184,170,224,184,179,224,185,128,224,184,163,224,185,135,224,184,136),string.char(115,117,99,99,101,115,115))
elseif not _0x5A23 then
_0x6F8F(string.char(224,184,154,224,184,180,224,184,153,224,185,132,224,184,155,224,185,132,224,184,161,224,185,136,224,184,150,224,184,182,224,184,135,224,184,132,224,184,163,224,184,185,224,184,170,224,184,173,224,184,153),string.char(101,114,114,111,114))
else
_0x6F8F(string.char(224,184,139,224,184,183,224,185,137,224,184,173,224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137,58,32,224,185,128,224,184,138,224,185,135,224,184,129,224,185,128,224,184,135,224,184,180,224,184,153,32,47,32,70,114,97,103,32,47,32,77,97,115,116,101,114,121,32,47,32,224,185,128,224,184,132,224,184,167,224,184,170,32,40,224,185,128,224,184,129,224,184,161,224,184,149,224,184,173,224,184,154,58,32).. _0x0053 ..string.char(41),string.char(101,114,114,111,114))
end
end)
_0xED34.BuyingStyle=false
if not _0x2B8C then end
end
_0xED34.GunBuy={
[string.char(75,97,98,117,99,104,97)]={{string.char(66,108,97,99,107,98,101,97,114,100,82,101,119,97,114,100),string.char(83,108,105,110,103,115,104,111,116),string.char(49)},{string.char(66,108,97,99,107,98,101,97,114,100,82,101,119,97,114,100),string.char(83,108,105,110,103,115,104,111,116),string.char(50)}},
[string.char(66,105,122,97,114,114,101,32,82,105,102,108,101)]={{string.char(69,99,116,111,112,108,97,115,109),string.char(67,104,101,99,107)},{string.char(69,99,116,111,112,108,97,115,109),string.char(66,117,121),1}},
[string.char(83,107,117,108,108,32,71,117,105,116,97,114)]={{string.char(115,111,117,108,71,117,105,116,97,114,66,117,121)}},
}
_0xED34.Logic.BuyGun=function(_0x880E)
if notEnoughMoney(_0x880E)then return end
if _0xED34.StyleInfo[_0x880E]then
task.spawn(function()
local _0xCA6A=_0xED34.StyleInfo[_0x880E][1]
local function _0xD97D()
local _0x2DAF=_0xED34.LocalPlayer:FindFirstChildOfClass(string.char(66,97,99,107,112,97,99,107))
local _0x1FCC=_0xED34.LocalPlayer.Character
return(_0x2DAF and _0x2DAF:FindFirstChild(_0xCA6A))or(_0x1FCC and _0x1FCC:FindFirstChild(_0xCA6A))
end
if _0xD97D()then
return logOnly({Title=string.char(66,117,121,32)..name,Content=string.char(224,184,161,224,184,181,224,184,155,224,184,183,224,184,153,224,184,153,224,184,181,224,185,137,224,184,173,224,184,162,224,184,185,224,185,136,224,185,129,224,184,165,224,185,137,224,184,167)})
end
invoke(5,string.char(66,117,121,73,116,101,109),_0x880E)
local _0xACEF=os.clock()
while not _0xD97D()and os.clock()-_0xACEF<1.5 do task.wait(0.1)end
if _0xD97D()then
return logOnly({Title=string.char(66,117,121,32)..name,Content=string.char(224,184,139,224,184,183,224,185,137,224,184,173,224,184,170,224,184,179,224,185,128,224,184,163,224,185,135,224,184,136)})
end
_0xED34.Logic.BuyStyle(_0x880E,{string.char(66,117,121,73,116,101,109),_0x880E})
end)
return
end
task.spawn(function()
local _0x64FF,_0x7B7B
for _0x9A4D,_0x7E06 in ipairs(_0xED34.GunBuy[_0x880E]or{{string.char(66,117,121,73,116,101,109),_0x880E}})do
_0x64FF,_0x7B7B=invoke(5,table.unpack(_0x7E06))
end
logOnly({Title=string.char(66,117,121,32)..name,Content=_0x64FF and(string.char(224,185,128,224,184,129,224,184,161,224,184,149,224,184,173,224,184,154,58,32)..tostring(_0x7B7B))orstring.char(224,185,128,224,184,139,224,184,180,224,184,163,224,185,140,224,184,159,224,185,128,224,184,167,224,184,173,224,184,163,224,185,140,224,185,132,224,184,161,224,185,136,224,184,149,224,184,173,224,184,154,224,184,129,224,184,165,224,184,177,224,184,154)})
end)
end
_0xED34.Logic.BuyExtra=function(_0x880E,_0x7E06)
if notEnoughMoney(_0x880E)then return end
task.spawn(function()
local _0xA0AC,_0xB59A=invoke(5,table.unpack(_0x7E06))
end)
end
_0xED34.Logic.BuyHaki=function(_0x6742,_0xA0D9)
if notEnoughMoney(_0x6742)then return end
task.spawn(function()
local _0x64FF=invoke(5,string.char(66,117,121,72,97,107,105),_0xA0D9)
logOnly({
Title=string.char(83,104,111,112),
Content=_0x64FF and(string.char(224,184,170,224,185,136,224,184,135,224,184,132,224,184,179,224,184,170,224,184,177,224,185,136,224,184,135,224,184,139,224,184,183,224,185,137,224,184,173,32).. _0x6742 ..string.char(32,224,185,129,224,184,165,224,185,137,224,184,167))orstring.char(224,185,128,224,184,139,224,184,180,224,184,163,224,185,140,224,184,159,224,185,128,224,184,167,224,184,173,224,184,163,224,185,140,224,185,132,224,184,161,224,185,136,224,184,149,224,184,173,224,184,154,224,184,129,224,184,165,224,184,177,224,184,154),
Duration=3,
Type=_0x64FF andstring.char(115,117,99,99,101,115,115)orstring.char(101,114,114,111,114),
})
end)
end
;(function()
local _0x7D40={[string.char(69,108,101,99,116,114,111)]={500000,0},
[string.char(83,117,112,101,114,104,117,109,97,110)]={3000000,0},[string.char(68,101,97,116,104,32,83,116,101,112)]={2500000,5000},[string.char(83,104,97,114,107,109,97,110,32,75,97,114,97,116,101)]={2500000,5000},
[string.char(69,108,101,99,116,114,105,99,32,67,108,97,119)]={3000000,5000},[string.char(68,114,97,103,111,110,32,84,97,108,111,110)]={3000000,5000},
[string.char(71,111,100,104,117,109,97,110)]={5000000,5000},[string.char(83,97,110,103,117,105,110,101,32,65,114,116)]={5000000,5000},
}
local _0xA3D2={
[string.char(69,108,101,99,116,114,111)]={},
[string.char(83,117,112,101,114,104,117,109,97,110)]={{string.char(68,97,114,107,32,83,116,101,112),300},{string.char(69,108,101,99,116,114,111),300},{string.char(87,97,116,101,114,32,75,117,110,103,32,70,117),300},{string.char(68,114,97,103,111,110,32,66,114,101,97,116,104),300}},
[string.char(68,101,97,116,104,32,83,116,101,112)]={{string.char(68,97,114,107,32,83,116,101,112),400}},
[string.char(83,104,97,114,107,109,97,110,32,75,97,114,97,116,101)]={{string.char(87,97,116,101,114,32,75,117,110,103,32,70,117),400}},
[string.char(69,108,101,99,116,114,105,99,32,67,108,97,119)]={{string.char(69,108,101,99,116,114,111),400}},
[string.char(68,114,97,103,111,110,32,84,97,108,111,110)]={{string.char(68,114,97,103,111,110,32,66,114,101,97,116,104),400}},
[string.char(71,111,100,104,117,109,97,110)]={{string.char(83,117,112,101,114,104,117,109,97,110),400},{string.char(68,101,97,116,104,32,83,116,101,112),400},{string.char(83,104,97,114,107,109,97,110,32,75,97,114,97,116,101),400},{string.char(69,108,101,99,116,114,105,99,32,67,108,97,119),400},{string.char(68,114,97,103,111,110,32,84,97,108,111,110),400}},
[string.char(83,97,110,103,117,105,110,101,32,65,114,116)]={},
}
local _0x1F40={
[string.char(68,97,114,107,32,83,116,101,112)]={{string.char(66,117,121,66,108,97,99,107,76,101,103)}},
[string.char(69,108,101,99,116,114,111)]={{string.char(66,117,121,69,108,101,99,116,114,111)}},
[string.char(87,97,116,101,114,32,75,117,110,103,32,70,117)]={{string.char(66,117,121,70,105,115,104,109,97,110,75,97,114,97,116,101)}},
[string.char(68,114,97,103,111,110,32,66,114,101,97,116,104)]={{string.char(66,108,97,99,107,98,101,97,114,100,82,101,119,97,114,100),string.char(68,114,97,103,111,110,67,108,97,119),string.char(50)},{string.char(66,108,97,99,107,98,101,97,114,100,82,101,119,97,114,100),string.char(68,114,97,103,111,110,67,108,97,119),string.char(49)}},
[string.char(83,117,112,101,114,104,117,109,97,110)]={{string.char(66,117,121,83,117,112,101,114,104,117,109,97,110)}},
[string.char(68,101,97,116,104,32,83,116,101,112)]={{string.char(66,117,121,68,101,97,116,104,83,116,101,112)}},
[string.char(83,104,97,114,107,109,97,110,32,75,97,114,97,116,101)]={{string.char(66,117,121,83,104,97,114,107,109,97,110,75,97,114,97,116,101)},{string.char(66,117,121,83,104,97,114,107,109,97,110,75,97,114,97,116,101),true}},
[string.char(69,108,101,99,116,114,105,99,32,67,108,97,119)]={{string.char(66,117,121,69,108,101,99,116,114,105,99,67,108,97,119)}},
[string.char(68,114,97,103,111,110,32,84,97,108,111,110)]={{string.char(66,117,121,68,114,97,103,111,110,84,97,108,111,110)},{string.char(66,117,121,68,114,97,103,111,110,84,97,108,111,110),true}},
[string.char(71,111,100,104,117,109,97,110)]={{string.char(66,117,121,71,111,100,104,117,109,97,110)}},
[string.char(83,97,110,103,117,105,110,101,32,65,114,116)]={{string.char(66,117,121,83,97,110,103,117,105,110,101,65,114,116)}},
}
local _0xDF66={
[string.char(71,111,100,104,117,109,97,110)]={string.char(68,114,97,103,111,110,32,83,99,97,108,101),string.char(70,105,115,104,32,84,97,105,108),string.char(77,121,115,116,105,99,32,68,114,111,112,108,101,116),string.char(77,97,103,109,97,32,79,114,101)},
[string.char(83,97,110,103,117,105,110,101,32,65,114,116)]={string.char(76,101,118,105,97,116,104,97,110,32,72,101,97,114,116),string.char(68,101,109,111,110,105,99,32,87,105,115,112),string.char(86,97,109,112,105,114,101,32,70,97,110,103),string.char(68,97,114,107,32,70,114,97,103,109,101,110,116)},
}
local _0x69BA=string.char(67,114,121,115,116,97,108,72,117,98,47,115,116,121,108,101,95)..L.LocalPlayer.UserId..string.char(46,106,115,111,110)local _0xB1A0=game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101))
local _0x9589={_0xA53A={},_0x9701={}}
pcall(function()
local _0xA7B7=_0xB1A0:JSONDecode(readfile(_0x69BA))
if type(_0xA7B7.mastery)==string.char(116,97,98,108,101)and type(_0xA7B7.got)==string.char(116,97,98,108,101)then _0x9589=_0xA7B7 end
end)
local function _0x9504()pcall(function()writefile(_0x69BA,_0xB1A0:JSONEncode(_0x9589))end)end
local _0x5C57,_0xF3D1="",0
local _0xC33E=logOnly
local _0xDD1B=findStyleTool
local function _0x48B8()
for _0x880E in pairs(_0x1F40)do
local _0xCA6A=_0xDD1B(_0xED34.StyleInfo[_0x880E][1])
if _0xCA6A then
local _0x65F9=_0xCA6A:FindFirstChild(string.char(76,101,118,101,108))
local _0x4312=_0x65F9 and tonumber(_0x65F9.Value)
if _0x4312 and _0x4312>(_0x9589.mastery[_0x880E]or 0)then _0x9589.mastery[_0x880E]=_0x4312 _0x9504()end
if _0x7D40[_0x880E]and not _0x9589.got[_0x880E]then _0x9589.got[_0x880E]=true _0x9504()end
end
end
end
local function _0x4A11(_0x09D5)
local _0x7A73=_0xED34.LocalPlayer:FindFirstChild(string.char(68,97,116,97))
local _0xBE4C=_0x7A73 and _0x7A73:FindFirstChild(_0x09D5)
return _0xBE4C and tonumber(_0xBE4C.Value)
end
local function _0x01C9()
if FactoryActive then return false end
if FactoryThread~=coroutine.running()or not FactoryBusy then
FactoryThread=coroutine.running()
FactoryBusy=true
_0xED34.AttackTarget,_0xED34.NameM,_0xED34.PosMon=nil,nil,nil
clearPullState()
task.wait(0.3)
end
return true
end
local function _0xFEFE()
if FactoryActive or FactoryThread~=coroutine.running()or not FactoryBusy then return end
FactoryBusy=false
_0xED34.AttackTarget=nil
_0xED34.LastEquip=0
if not isAnyAutomationActive()then Move.stop()end
end
local function _0xB6E7(_0x880E)return(StyleWant[_0x880E]==true or(_0x880E==string.char(69,108,101,99,116,114,111)and _0x9589.boltBuy~=nil))and not FactoryActive end
local function _0xADCA(_0x880E,_0xF7C3,speed)
if not _0x01C9()then return false end
Move.to(CFrame.new(_0xF7C3),function()return not _0xB6E7(_0x880E)end,speed)
local _0x397C=getCharacterRoot()
return _0x397C~=nil and(_0x397C.Position-_0xF7C3).Magnitude<=15
end
local _0x7D1F={}
local function _0x948A(_0x1597,_0xA1B1)
local _0x81BB=_0xED34.StyleInfo[_0x1597][1]
if _0xDD1B(_0x81BB)then return true end
if notEnoughMoney(_0x1597,true)then return false end
if os.clock()<(_0x7D1F[_0x1597]or 0)then return false end
local _0x5641
local function _0x6048(_0x74F7)
local _0x55C7=os.clock()
for _0x9A4D,_0x7E06 in ipairs(_0x1F40[_0x1597])do
local _0xA0AC,_0xB59A=invoke(_0x74F7 or 5,table.unpack(_0x7E06))
if _0xA0AC then _0x5641=_0xB59A end
end
local _0xACEF=_0x74F7 and _0x55C7 or os.clock()
while not _0xDD1B(_0x81BB)and os.clock()-_0xACEF<(_0x74F7 or 1.5)do task.wait(0.05)end
return _0xDD1B(_0x81BB)~=nil
end
if _0x6048(1)then return true end
for _0x9A4D,teacher in ipairs(_0xED34.StyleInfo[_0x1597][2])do
local _0xF7C3=getNpcPosByName(teacher)
if _0xF7C3 then
if _0xADCA(_0xA1B1,_0xF7C3+Vector3.new(0,4,0))and _0x6048()then return true end
break
end
end
_0x7D1F[_0x1597]=os.clock()+60
_0xC33E(string.char(224,184,139,224,184,183,224,185,137,224,184,173,32)..style..string.char(32,224,184,162,224,184,177,224,184,135,224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137,32,40,224,185,128,224,184,129,224,184,161,224,184,149,224,184,173,224,184,154,58,32)..tostring(_0x5641)..string.char(41,32,224,185,128,224,184,138,224,185,135,224,184,129,224,185,128,224,184,135,224,184,180,224,184,153,47,70,114,97,103,32,224,184,171,224,184,163,224,184,183,224,184,173,224,184,173,224,184,178,224,184,136,224,184,149,224,185,137,224,184,173,224,184,135,224,185,132,224,184,155,224,185,130,224,184,165,224,184,129,224,184,151,224,184,181,224,185,136,224,184,161,224,184,181,224,184,132,224,184,163,224,184,185,224,184,170,224,184,173,224,184,153))
return false
end
local function _0xCAEB(_0x880E)
for _0x9A4D,_0x0C73 in ipairs({workspace:FindFirstChild(string.char(69,110,101,109,105,101,115)),_0xED34.ReplicatedStorage})do
for _0x9A4D,_0x4312 in ipairs(_0x0C73 and _0x0C73:GetChildren()or{})do
if _0x4312:IsA(string.char(77,111,100,101,108))and sameMobName(_0x4312.Name,_0x880E)and isAlive(_0x4312)then return _0x4312 end
end
end
return nil
end
local function _0x0537(_0xA1B1,bossName,keyName)
local _0xED32=_0xCAEB(bossName)
if not _0xED32 or not _0x01C9()then return false end
_0xC33E(string.char(224,185,132,224,184,155,224,184,149,224,184,181,32)..bossName..string.char(32,224,185,128,224,184,173,224,184,178,32)..keyName)
local _0xACEF=os.clock()
while _0xB6E7(_0xA1B1)and isAlive(_0xED32)and _0xED32.Parent and os.clock()-_0xACEF<180 and not _0xDD1B(keyName)do
local _0x397C,_0x3201=getCharacterRoot(),getHumanoid()
if not _0x397C or not _0x3201 or _0x3201.Health<=0 then break end
local _0x4945=_0xED32.Parent==workspace:FindFirstChild(string.char(69,110,101,109,105,101,115))
local _0x441D=_0x4945 and getHitPart(_0xED32)
_0xED34.AttackTarget=_0x441D and _0xED32 or nil
local _0xC8BB=(_0x441D and _0x441D.Position or _0xED32:GetPivot().Position)+farmOffset()
if Combat.approach(CFrame.new(_0xC8BB),6,function()return not _0xB6E7(_0xA1B1)or not isAlive(_0xED32)end) and _0x441D then strikeBoss(_0xED32,_0x441D,_0x397C,_0x3201)end
task.wait()end
_0xED34.AttackTarget=nil
return true
end
local function _0xBE87(_0xA1B1,keyName,_0xF7C3)
local _0xCA6A,_0x3201=_0xDD1B(keyName),getHumanoid()
if not _0xCA6A or not _0x3201 or not _0xADCA(_0xA1B1,_0xF7C3)then return end
Equip.tool(_0xCA6A)
task.wait(2)
end
local _0x45A5={}
local function _0xCD52(_0x09D5,sec)
if os.clock()-(_0x45A5[_0x09D5]or -math.huge)<sec then return false end
_0x45A5[_0x09D5]=os.clock()
return true
end
local function _0x4044(_0x880E)
if _0x880E==string.char(68,101,97,116,104,32,83,116,101,112)or _0x880E==string.char(83,104,97,114,107,109,97,110,32,75,97,114,97,116,101)then
local _0x401F=_0x880E==string.char(68,101,97,116,104,32,83,116,101,112)local _0x09D5=_0x401F andstring.char(76,105,98,114,97,114,121,32,75,101,121)orstring.char(87,97,116,101,114,32,75,101,121)local _0xED32=_0x401F andstring.char(65,119,97,107,101,110,101,100,32,73,99,101,32,65,100,109,105,114,97,108)orstring.char(84,105,100,101,32,75,101,101,112,101,114)if _0xDD1B(_0x09D5)then
if _0x401F then
_0xBE87(_0x880E,_0x09D5,Vector3.new(6371.2,296.63,-6841.18))
else
local _0x3201=getHumanoid()
if _0x3201 then Equip.tool(_0xDD1B(_0x09D5))task.wait(1)end
end
_0x7D1F[_0x880E]=nil
elseif _0xED34.Sea~=2 then
_0xC33E(_0x880E..string.char(58,32,224,184,149,224,185,137,224,184,173,224,184,135,224,184,173,224,184,162,224,184,185,224,185,136,32,83,101,97,32,50))
elseif not _0x0537(_0x880E,_0xED32,_0x09D5)then
_0xC33E(string.char(224,184,163,224,184,173,224,184,154,224,184,173,224,184,170,32)..boss..string.char(32,224,185,128,224,184,129,224,184,180,224,184,148,32,40)..key..string.char(41))
end
elseif _0x880E==string.char(69,108,101,99,116,114,105,99,32,67,108,97,119)then
if _0xED34.Sea~=3 then return _0xC33E(_0x880E..string.char(58,32,224,184,149,224,185,137,224,184,173,224,184,135,224,184,173,224,184,162,224,184,185,224,185,136,32,83,101,97,32,51))end
if not _0xCD52(string.char(99,108,97,119),60)then return end
local _0x26AC=getNpcPosByName(string.char(80,114,101,118,105,111,117,115,32,72,101,114,111))
if not _0x26AC or not _0xADCA(_0x880E,_0x26AC+Vector3.new(0,4,0))then return _0xC33E(string.char(224,184,154,224,184,180,224,184,153,224,185,132,224,184,155,224,184,171,224,184,178,32,80,114,101,118,105,111,117,115,32,72,101,114,111,32,224,185,132,224,184,161,224,185,136,224,184,150,224,184,182,224,184,135))end
invoke(5,string.char(66,117,121,69,108,101,99,116,114,105,99,67,108,97,119),string.char(83,116,97,114,116))
_0xADCA(_0x880E,Vector3.new(-12550.53,336.22,-7510.42),400)
task.wait(2)
_0x7D1F[_0x880E]=nil
elseif _0x880E==string.char(68,114,97,103,111,110,32,84,97,108,111,110)then
if _0xED34.Sea~=3 then return _0xC33E(_0x880E..string.char(58,32,224,184,149,224,185,137,224,184,173,224,184,135,224,184,173,224,184,162,224,184,185,224,185,136,32,83,101,97,32,51))end
if _0xCD52(string.char(98,111,110,101,115),30)then
local _0x9A4D,_0xB59A=invoke(5,string.char(66,111,110,101,115),string.char(66,117,121),1,1)
_0xC33E(string.char(224,184,170,224,184,184,224,185,136,224,184,161,32,66,111,110,101,115,32,224,184,171,224,184,178,32,70,105,114,101,32,69,115,115,101,110,99,101,58,32)..tostring(_0xB59A))
_0x7D1F[_0x880E]=nil
end
else
if not _0xCD52(_0x880E,60)then return end
local _0x0FAE={}
local _0xA0AC,_0xB59A=invoke(8,string.char(103,101,116,73,110,118,101,110,116,111,114,121))
if _0xA0AC and type(_0xB59A)==string.char(116,97,98,108,101)then
for _0x9A4D,_0x3025 in pairs(_0xB59A)do
if type(_0x3025)==string.char(116,97,98,108,101)and _0x3025.Name then _0x0FAE[_0x3025.Name]=tonumber(_0x3025.Count)or 1 end
end
end
local _0x2148={}
for _0x9A4D,_0x4312 in ipairs(_0xDF66[_0x880E]or{})do _0x2148[#_0x2148+1]=_0x4312..string.char(32)..(_0x0FAE[_0x4312]or 0)end
_0xC33E(_0x880E..string.char(32,224,184,162,224,184,177,224,184,135,224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137,32,224,184,130,224,184,173,224,184,135,224,184,151,224,184,181,224,185,136,224,184,161,224,184,181,58,32)..table.concat(_0x2148,string.char(44,32))..string.char(32,40,224,184,167,224,184,177,224,184,149,224,184,150,224,184,184,224,184,148,224,184,180,224,184,154,224,184,149,224,185,137,224,184,173,224,184,135,224,184,171,224,184,178,224,185,128,224,184,173,224,184,135,41))
end
end
local _0xCA79=Vector3.new(-4839.53,716.37,-2619.44)
local _0xE1E2=string.char(76,105,103,104,116,110,105,110,103,32,66,111,108,116)local _0xCD7C,_0x0D5F={},-math.huge
local _0x9883=setmetatable({},{__mode=string.char(107)})
local _0x0A47=setmetatable({},{__mode=string.char(107)})
local _0x7DE6=setmetatable({},{__mode=string.char(107)})
local _0xFB6A,_0x46B3,_0xB00D,_0x51D3=-math.huge,false,0,-math.huge
local function _0x5F9E()
BoltPending=false
if _0x9589.bolt or _0x9589.boltBuy then _0x9589.bolt,_0x9589.boltBuy=nil,nil _0x9504()end
end
local _0x09EA=-math.huge
local function _0xD0B3()
if _0xDD1B(_0xE1E2)then return true end
if os.clock()-_0xFB6A<5 then return _0x46B3 end
_0xFB6A,_0x46B3=os.clock(),false
local _0xA0AC,_0xB59A=invoke(8,string.char(103,101,116,73,110,118,101,110,116,111,114,121))
if _0xA0AC and type(_0xB59A)==string.char(116,97,98,108,101)then
for _0x9A4D,_0x3025 in pairs(_0xB59A)do
if type(_0x3025)==string.char(116,97,98,108,101)and _0x3025.Name==_0xE1E2 then _0x46B3=true end
end
end
return _0x46B3
end
local _0x5005=setmetatable({},{__mode=string.char(107)})
local function _0xE2FB(_0x7C8B)
if _0x5005[_0x7C8B]then return end
_0x5005[_0x7C8B]=true
_0x9883[_0x7C8B]=_0x7C8B.Color
_0x7C8B:GetPropertyChangedSignal(string.char(67,111,108,111,114)):Connect(function()
local _0xF116=_0x7C8B.Color
if math.max(_0xF116.R,_0xF116.G,_0xF116.B)<0.5 then _0x0A47[_0x7C8B]=os.clock()end
end)
end
local function _0xB615()
if os.clock()-_0x0D5F>10 then
_0x0D5F,_0xCD7C=os.clock(),{}
for _0x9A4D,_0xA7B7 in ipairs(workspace:GetDescendants())do
if _0xA7B7:IsA(string.char(66,97,115,101,80,97,114,116))then
local _0xD106=string.lower(_0xA7B7.Name..string.char(32)..(_0xA7B7.Parent and _0xA7B7.Parent.Name or""))
if(_0xD106:find(string.char(99,108,111,117,100))or _0xD106:find(string.char(115,116,111,114,109))or _0xD106:find(string.char(108,105,103,104,116,110,105,110,103)))
and(_0xA7B7.Position-(getNpcPosByName(string.char(77,97,100,32,83,99,105,101,110,116,105,115,116))or _0xCA79)).Magnitude<3500 then
_0xCD7C[#_0xCD7C+1]=_0xA7B7
_0xE2FB(_0xA7B7)
end
end
end
end
local _0x397C=getCharacterRoot()
local _0x5188,_0xB9B4=nil,math.huge
for _0x9A4D,_0x7C8B in ipairs(_0xCD7C)do
if _0x7C8B.Parent and(_0x7DE6[_0x7C8B]or 0)<os.clock()then
local _0xF116=_0x7C8B.Color
local _0x1FCA=_0x9883[_0x7C8B]
_0x9883[_0x7C8B]=_0xF116
local _0x8927=math.max(_0xF116.R,_0xF116.G,_0xF116.B)<0.5
if _0x1FCA and _0x1FCA~=_0xF116 then _0x0A47[_0x7C8B]=os.clock()end
local _0xD106=string.lower(_0x7C8B.Name..string.char(32)..p.Parent.Name)
if _0xD106:find(string.char(115,116,111,114,109))or os.clock()-(_0x0A47[_0x7C8B]or -math.huge)<3 then
local _0xA7B7=_0x397C and(_0x7C8B.Position-_0x397C.Position).Magnitude or 0
if _0xA7B7<_0xB9B4 then _0x5188,_0xB9B4=_0x7C8B,_0xA7B7 end
end
end
end
return _0x5188
end
local function _0xBD1D(_0x441D)
local _0x397C=getCharacterRoot()
if _0x397C and firetouchinterest then
firetouchinterest(_0x397C,_0x441D,0)
task.wait()
firetouchinterest(_0x397C,_0x441D,1)
end
end
local function _0xD9B2(_0xA1B1,_0xA25F)
local _0xACEF=os.clock()
local _0x8AB1=_0xACEF
local _0xD33D=0
while _0xB6E7(_0xA1B1)and _0xA25F.Parent and os.clock()-_0xACEF<4 and not _0xD0B3()do
local _0x397C,_0x3201=getCharacterRoot(),getHumanoid()
if not _0x397C or not _0x3201 or _0x3201.Health<=0 then return end
local _0x8322=_0xA25F.Position-_0x397C.Position
if _0x8322.Magnitude>12 then
if not _0x01C9()then return end
_0xED34.IsFlying=true
setNoclip(true)
ensureHoverVelocity(_0x397C)
_0xED34.HoverBV.Velocity=_0x8322.Unit*200
if os.clock()-_0x8AB1>25 then break end
_0xACEF=os.clock()task.wait()
continue
else
_0xED34.IsFlying=false
Move.snap(CFrame.lookAt(_0xA25F.Position+Vector3.new(0,0,3),_0xA25F.Position))
ensureHoverVelocity(_0x397C)
local _0xCA6A=_0xED34.LocalPlayer.Character:FindFirstChildOfClass(string.char(84,111,111,108))
if not _0xCA6A or _0xCA6A.ToolTip~=string.char(77,101,108,101,101)then
_0xCA6A=Equip.byTooltip(string.char(77,101,108,101,101))or _0xCA6A
end
_0xBD1D(_0xA25F)
pcall(function()_0xED34.RegisterAttack:FireServer(0,1)end)
if _0xCA6A then pcall(function()_0xCA6A:Activate()end)end
end
task.wait(0.1)
end
_0xED34.IsFlying=false
local _0xBEB6=_0xA25F.Position
for _0x9A4D,_0x7C8B in ipairs(_0xCD7C)do
if _0x7C8B==_0xA25F or(_0x7C8B.Position-_0xBEB6).Magnitude<60 then _0x7DE6[_0x7C8B]=os.clock()+45 end
end
end
local function _0xC41E(_0xA1B1)
local _0xF7C3=getNpcPosByName(string.char(77,97,100,32,83,99,105,101,110,116,105,115,116))
if not _0xF7C3 or not _0xADCA(_0xA1B1,_0xF7C3+Vector3.new(0,3,0))then return false end
for _0x9A4D,_0x397C in ipairs({workspace,_0xED34.ReplicatedStorage})do
local _0x0C73=_0x397C:FindFirstChild(string.char(78,80,67,115))
local _0xB319=_0x0C73 and _0x0C73:FindFirstChild(string.char(77,97,100,32,83,99,105,101,110,116,105,115,116))
for _0x9A4D,_0xA7B7 in ipairs(_0xB319 and _0xB319:GetDescendants()or{})do
if _0xA7B7:IsA(string.char(80,114,111,120,105,109,105,116,121,80,114,111,109,112,116))and fireproximityprompt then fireproximityprompt(_0xA7B7)
elseif _0xA7B7:IsA(string.char(67,108,105,99,107,68,101,116,101,99,116,111,114))and fireclickdetector then fireclickdetector(_0xA7B7)end
end
end
return true
end
local function _0x6935(_0x42E7)
local _0x489B=_0xED34.LocalPlayer:FindFirstChildOfClass(string.char(80,108,97,121,101,114,71,117,105))
if not _0x489B then return false end
for _0x9A4D,_0xA7B7 in ipairs(_0x489B:GetDescendants())do
if(_0xA7B7:IsA(string.char(84,101,120,116,66,117,116,116,111,110))or _0xA7B7:IsA(string.char(84,101,120,116,76,97,98,101,108)))
and string.find(string.lower((_0xA7B7.Text:gsub(string.char(226,128,153),string.char(39)))),_0x42E7,1,true)then
local _0x1E92,_0x585C=_0xA7B7.AbsoluteSize.X>0,_0xA7B7
while _0x585C and _0x585C~=_0x489B do
if(_0x585C:IsA(string.char(71,117,105,79,98,106,101,99,116))and not _0x585C.Visible)or(_0x585C:IsA(string.char(83,99,114,101,101,110,71,117,105))and not _0x585C.Enabled)then _0x1E92=false break end
_0x585C=_0x585C.Parent
end
if _0x1E92 then
if os.clock()-(ElectroHintAt or -math.huge)>15 then ElectroHintAt=os.clock() Notify(string.char(69,108,101,99,116,114,111),string.char(224,184,129,224,184,148,224,184,149,224,184,177,224,184,167,224,185,128,224,184,165,224,184,183,224,184,173,224,184,129,224,185,131,224,184,153,224,184,154,224,184,151,224,184,170,224,184,153,224,184,151,224,184,153,224,184,178,224,185,128,224,184,173,224,184,135),6) end
return false
end
end
end
return false
end
local function _0xB99C(_0xA1B1,_0x42E7)
if not _0xC41E(_0xA1B1)then return false end
for _0x6048=1,8 do
task.wait(0.5)
if _0x6935(_0x42E7)then task.wait(1)return true end
end
return false
end
local function _0x13BB()
invoke(5,string.char(66,117,121,69,108,101,99,116,114,111))
task.wait(1.5)
if findStyleTool(string.char(69,108,101,99,116,114,111))then
_0x7D1F[string.char(69,108,101,99,116,114,111)]=nil
_0x5F9E()
_0xFEFE()
_0xC33E(string.char(224,184,139,224,184,183,224,185,137,224,184,173,32,69,108,101,99,116,114,111,32,224,184,170,224,184,179,224,185,128,224,184,163,224,185,135,224,184,136))
return true
end
return false
end
local function _0x5176(_0xA1B1,_0xA25F)
while _0xA25F and _0xB6E7(_0xA1B1)do
_0xD9B2(_0xA1B1,_0xA25F)
task.wait(0.8)_0xFB6A=-math.huge
if _0xD0B3()then
if _0xC41E(_0xA1B1)then
for _0x9A4D=1,2 doinvoke(5,string.char(66,117,121,69,108,101,99,116,114,111))
task.wait(1.5)
if _0xDD1B(string.char(69,108,101,99,116,114,111))then break end
end
_0x7D1F[string.char(69,108,101,99,116,114,111)]=nil
if not _0xDD1B(string.char(69,108,101,99,116,114,111))then _0xC33E(string.char(224,184,170,224,185,136,224,184,135,224,184,130,224,184,173,224,184,135,224,184,162,224,184,177,224,184,135,224,185,132,224,184,161,224,185,136,224,184,170,224,184,179,224,185,128,224,184,163,224,185,135,224,184,136,32,224,184,129,224,184,148,224,184,132,224,184,184,224,184,162,224,184,129,224,184,177,224,184,154,32,77,97,100,32,83,99,105,101,110,116,105,115,116,32,224,185,128,224,184,173,224,184,135,32,49,32,224,184,132,224,184,163,224,184,177,224,185,137,224,184,135))end
end
return
end
_0xA25F=_0xB615()
end
end
local function _0x72DF(_0xA1B1)
local _0x5D36=_0x4A11(string.char(66,101,108,105))
if _0x5D36 and _0x5D36<500000 then
BoltPending=false
_0xC33E(string.char(69,108,101,99,116,114,111,32,224,184,149,224,185,137,224,184,173,224,184,135,224,184,161,224,184,181,32,53,48,48,44,48,48,48,32,66,101,108,105))
return false
end
BoltPending=true
if not _0x9589.bolt then _0x9589.bolt=true _0x9504()end
if findStyleTool(string.char(69,108,101,99,116,114,111))then _0x5F9E()_0xFEFE()return true end
local _0x9701=_0xD0B3()
if _0x9701 or _0x9589.boltDone then
if _0xED34.Sea==1 and _0x9701 then
_0xC33E(string.char(224,185,132,224,184,148,224,185,137,32,76,105,103,104,116,110,105,110,103,32,66,111,108,116,32,224,185,129,224,184,165,224,185,137,224,184,167,32,224,184,129,224,184,165,224,184,177,224,184,154,224,185,132,224,184,155,224,184,170,224,185,136,224,184,135,224,185,128,224,184,132,224,184,167,224,184,170))
if _0xB99C(_0xA1B1,string.char(104,97,110,100,32,105,116,32,111,118,101,114))then
_0x9589.boltDone=true _0x9504()
_0xFB6A,_0x46B3=-math.huge,false
if not _0x13BB()then _0xC33E(string.char(224,184,170,224,185,136,224,184,135,224,185,128,224,184,132,224,184,167,224,184,170,224,185,129,224,184,165,224,185,137,224,184,167,32,224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,184,165,224,184,173,224,184,135,224,184,139,224,184,183,224,185,137,224,184,173,224,185,131,224,184,171,224,184,161,224,185,136))end
elseif not _0x13BB()then
_0xC33E(string.char(224,184,171,224,184,178,224,184,155,224,184,184,224,185,136,224,184,161,32,72,97,110,100,32,105,116,32,111,118,101,114,32,224,185,132,224,184,161,224,185,136,224,185,128,224,184,136,224,184,173,32,224,184,129,224,184,148,224,184,132,224,184,184,224,184,162,224,184,170,224,185,136,224,184,135,224,184,130,224,184,173,224,184,135,224,185,128,224,184,173,224,184,135,32,49,32,224,184,132,224,184,163,224,184,177,224,185,137,224,184,135))
task.wait(3)
end
return true
elseif not _0x9701 then
if _0xC41E(_0xA1B1)and not _0x13BB()then task.wait(3)end
return true
end
end
if _0xED34.Sea~=1 then
_0xFEFE()
_0xC33E(string.char(224,185,128,224,184,132,224,184,167,224,184,170,32,76,105,103,104,116,110,105,110,103,32,66,111,108,116,32,224,184,149,224,185,137,224,184,173,224,184,135,224,184,173,224,184,162,224,184,185,224,185,136,32,83,101,97,32,49))
return true
end
local _0x8187=workspace:FindFirstChild(_0xE1E2)
if _0x8187 then
local _0x441D=_0x8187:IsA(string.char(66,97,115,101,80,97,114,116))and _0x8187 or _0x8187:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116),true)
if _0x441D and _0xADCA(_0xA1B1,_0x441D.Position)then _0xBD1D(_0x441D)end
_0xFB6A=-math.huge
return true
end
if _0x51D3<0 then
if not _0xB99C(_0xA1B1,string.char(103,101,116,32,121,111,117,32,111,110,101))then
_0xC33E(string.char(224,184,150,224,185,137,224,184,178,224,184,162,224,184,177,224,184,135,224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137,224,184,163,224,184,177,224,184,154,224,184,135,224,184,178,224,184,153,32,224,185,131,224,184,171,224,185,137,224,184,129,224,184,148,224,184,132,224,184,184,224,184,162,224,184,129,224,184,177,224,184,154,32,77,97,100,32,83,99,105,101,110,116,105,115,116,32,224,185,128,224,184,173,224,184,135))
task.wait(3)
end
_0x51D3=os.clock()
return true
end
local _0xA25F=_0xB615()
if _0xA25F then
_0x5176(_0xA1B1,_0xA25F)
else
_0xC33E(string.char(224,184,162,224,184,183,224,184,153,224,184,163,224,184,173,224,185,128,224,184,161,224,184,134,224,184,148,224,184,179))
local _0xF7C3=getNpcPosByName(string.char(77,97,100,32,83,99,105,101,110,116,105,115,116))
local _0x397C=getCharacterRoot()
if _0xF7C3 and _0x397C then
if(_0x397C.Position-(_0xF7C3+Vector3.new(0,3,0))).Magnitude>8 then
_0xADCA(_0xA1B1,_0xF7C3+Vector3.new(0,3,0))
else
ensureHoverVelocity(_0x397C)
end
end
local _0xACEF=os.clock()
while _0xB6E7(_0xA1B1)and os.clock()-_0xACEF<15 do
task.wait()
local _0xC4FB=_0xB615()
if _0xC4FB then
_0x5176(_0xA1B1,_0xC4FB)
break
end
end
end
return true
end
function RequestElectro()
if findStyleTool(string.char(69,108,101,99,116,114,111))then return _0xC33E(string.char(224,184,161,224,184,181,32,69,108,101,99,116,114,111,32,224,184,173,224,184,162,224,184,185,224,185,136,224,185,129,224,184,165,224,185,137,224,184,167))end
if _0x9589.boltBuy then
_0x5F9E()
_0xFEFE()
return _0xC33E(string.char(224,184,162,224,184,129,224,185,128,224,184,165,224,184,180,224,184,129,224,185,128,224,184,132,224,184,167,224,184,170,32,69,108,101,99,116,114,111))
end
task.spawn(function()
local _0x9A4D,_0xB59A=invoke(5,string.char(66,117,121,69,108,101,99,116,114,111))
task.wait(1.5)
if findStyleTool(string.char(69,108,101,99,116,114,111))then return _0xC33E(string.char(224,185,132,224,184,148,224,185,137,32,69,108,101,99,116,114,111,32,224,185,129,224,184,165,224,185,137,224,184,167))end
_0x9589.boltBuy=os.time()
_0x9504()
end)
end
if _0x9589.boltBuy and os.time()-_0x9589.boltBuy>1800 then _0x9589.boltBuy=nil end
BoltPending=_0x9589.bolt==true
local _0xE76E,_0x3994=false,nil
local function _0x542E()
_0xFEFE()
if _0x3994==nil then _0x3994=_0xED34.SelectedToolTip end
if _0xED34.SelectedToolTip~=string.char(77,101,108,101,101)then _0xED34.SelectedToolTip=string.char(77,101,108,101,101)_0xED34.LastEquip=0 end
if not _0xED34.FarmEnabled and not RaidEnabled then
_0xE76E=true
StyleFarming=true
_0xED34.Logic.FarmToggle(true)
end
end
local function _0x88A9()
_0xFEFE()
if _0x3994 then _0xED34.SelectedToolTip=_0x3994 _0x3994=nil _0xED34.LastEquip=0 end
if _0xE76E then
_0xE76E=false
StyleFarming=false
_0xED34.Logic.FarmToggle(false)
end
end
local function _0xBC71()
_0x48B8()
if findStyleTool(string.char(69,108,101,99,116,114,111))and(BoltPending or _0x9589.boltBuy)then
_0x5F9E()
_0xFEFE()
end
if _0x9589.boltBuy then
if not FactoryActive then _0x72DF(string.char(69,108,101,99,116,114,111))end
return
end
local _0x880E
for _0x9A4D,_0xD106 in ipairs(StyleList)do
if StyleWant[_0xD106]then
if not _0x9589.got[_0xD106]then _0x880E=_0xD106 break end
_0xC33E(string.char(224,184,161,224,184,181,32)..n..string.char(32,224,185,129,224,184,165,224,185,137,224,184,167))
end
end
StyleSea2=_0x880E==string.char(83,117,112,101,114,104,117,109,97,110)if not _0x880E then _0x5F9E()return _0x88A9()end
if FactoryActive then return end
for _0x9A4D,_0x5CA0 in ipairs(_0xA3D2[_0x880E])do
local _0x1597,_0x7318=_0x5CA0[1],_0x5CA0[2]
if(_0x9589.mastery[_0x1597]or 0)<_0x7318 then
if _0x1597~=string.char(69,108,101,99,116,114,111)and BoltPending then _0x5F9E()end
if _0x948A(_0x1597,_0x880E)then
_0x48B8()
if(_0x9589.mastery[_0x1597]or 0)<_0x7318 then
_0xC33E(_0x880E..string.char(58,32,224,184,159,224,184,178,224,184,163,224,185,140,224,184,161,32)..style..string.char(32)..(_0x9589.mastery[_0x1597]or 0)..string.char(47)..target)
_0x542E()
end
elseif not(_0x1597==string.char(69,108,101,99,116,114,111)and _0x72DF(_0x880E))then
_0x542E()
end
return
end
end
if notEnoughMoney(_0x880E,true)then
return _0x542E()
end
if _0x948A(_0x880E,_0x880E)then
_0x48B8()
_0xC33E(string.char(224,185,132,224,184,148,224,185,137,32)..name..string.char(32,224,185,129,224,184,165,224,185,137,224,184,167))
_0xFEFE()
return
end
if _0x880E==string.char(69,108,101,99,116,114,111)then
if _0x72DF(_0x880E)then return end
else
_0x4044(_0x880E)
end
if _0xB6E7(_0x880E)then _0x542E()end
end
_0xED34.env.CrystalStyleLoop=(_0xED34.env.CrystalStyleLoop or 0)+1
local _0x4BE3=_0xED34.env.CrystalStyleLoop
task.spawn(function()
while _0xED34.env.CrystalStyleLoop==_0x4BE3 do
local _0x2803=StyleKick
local _0x2B8C,_0x818C=pcall(_0xBC71)
if not _0x2B8C then task.wait(3)end
local _0xACEF=os.clock()
while StyleKick==_0x2803 and os.clock()-_0xACEF<2 do task.wait(0.05)end
if StyleKick~=_0x2803 then
table.clear(_0x7D1F)
_0xED34.LastSeaTravelAttempt=0
end
end
end)
end)()
StatusStart=os.time()
StatusCards={}
StatusRemote={Elite=string.char(78,47,65),Cake=string.char(78,47,65),PullLever=false}
function makeCard(_0x6742)
local _0x2F4C
for _0x9A4D,kind in ipairs({string.char(80,97,114,97,103,114,97,112,104),string.char(76,97,98,101,108)})do
local _0x2B8C,_0xB59A=pcall(function()
return _0xED34.StatusTab[kind](_0xED34.StatusTab,{Title=_0x6742,Desc=string.char(46,46,46)})
end)
if _0x2B8C and _0xB59A then _0x2F4C=_0xB59A break end
end
StatusCards[_0x6742]={_0x2F4C=_0x2F4C}
end
function setCard(_0x6742,_0x59B4)
local _0xF116=StatusCards[_0x6742]
if not _0xF116 or not _0xF116.obj or _0xF116.last==_0x59B4 then return end
_0xF116.last=_0x59B4
for _0x9A4D,_0x4312 in ipairs({string.char(83,101,116,68,101,115,99),string.char(83,101,116,67,111,110,116,101,110,116),string.char(83,101,116),string.char(83,101,116,84,101,120,116)})do
local _0xB1A1,_0x3148=pcall(function()return _0xF116.obj[_0x4312] end)
if _0xB1A1 and type(_0x3148)==string.char(102,117,110,99,116,105,111,110)and pcall(_0x3148,_0xF116.obj,_0x59B4)then return end
end
end
_0xED34.StatusTab:Section({Title=string.char(83,101,114,118,101,114,32,83,116,97,116,115)})
for _0x9A4D,_0x5F2B in ipairs({string.char(80,108,97,99,101,32,73,100),string.char(83,101,115,115,105,111,110,32,84,105,109,101),string.char(83,101,114,118,101,114,32,65,103,101)})do makeCard(_0x5F2B)end
_0xED34.StatusTab:Section({Title=string.char(76,111,99,97,108,32,83,116,97,116,115)})
for _0x9A4D,_0x5F2B in ipairs({string.char(69,108,105,116,101,32,80,114,111,103,114,101,115,115),string.char(75,101,110,32,76,101,118,101,108),string.char(67,97,107,101,32,80,114,105,110,99,101),string.char(77,121,115,116,105,99,32,73,115,108,97,110,100),string.char(77,111,111,110,32,83,116,97,116,117,115),string.char(80,114,101,104,105,115,116,111,114,105,99,32,73,115,108,97,110,100),string.char(83,112,121,32,83,116,97,116,117,115),string.char(65,119,97,107,101,110,101,100,32,66,111,115,115,101,115),string.char(82,97,99,101,32,84,105,101,114),string.char(80,117,108,108,32,76,101,118,101,114)})do makeCard(_0x5F2B)end
function fmtSession(sec)
return(string.char(37,100,32,77,105,110,117,116,101,40,115,41,44,32,37,100,32,83,101,99,111,110,100,40,115,41)):format(sec//60,sec % 60)
end
function fmtAge(sec)
return(string.char(37,100,32,72,114,40,115,41,44,32,37,100,32,77,105,110,40,115,41,44,32,37,100,32,83,101,99,40,115,41)):format(sec//3600,(sec % 3600)//60,sec % 60)
end
function statusMoon()
local _0x31AF=game:GetService(string.char(76,105,103,104,116,105,110,103))
local _0xF7F3=_0x31AF:FindFirstChildOfClass(string.char(83,107,121))
local _0xBD08=_0xF7F3 and tostring(_0xF7F3.MoonTextureId):match(string.char(37,100,43))orstring.char(63)local _0x01BE=(_0xBD08==string.char(57,55,48,57,49,52,57,52,51,49))andstring.char(56,47,56)or(string.char(63,47,56,32,40,105,100,32).. _0xBD08 ..string.char(41))
local _0x5F2B=_0x31AF.ClockTime
return(string.char(80,104,97,115,101,32,58,32,37,115,32,124,32,67,108,111,99,107,32,37,48,50,100,58,37,48,50,100)):format(_0x01BE,math.floor(_0x5F2B)% 24,math.floor((_0x5F2B % 1)*60))
end
function statusRace()
local _0x7A73=_0xED34.LocalPlayer:FindFirstChild(string.char(68,97,116,97))
local _0x5682=_0x7A73 and _0x7A73:FindFirstChild(string.char(82,97,99,101))
if not _0x5682 then returnstring.char(78,47,65)end
return tostring(_0x5682.Value)..(_0x5682:FindFirstChild(string.char(69,118,111,108,118,101,100))andstring.char(32,86,50,43)orstring.char(32,86,49))
end
function statusKen()
local _0xBE4C=_0xED34.LocalPlayer:FindFirstChild(string.char(86,105,115,105,111,110,82,97,100,105,117,115))
return _0xBE4C and tostring(_0xBE4C.Value)orstring.char(78,47,65)end
function statusIsland(_0x4B78)
if _0xED34.Sea ~=3 then returnstring.char(78,47,65)end
local _0x084E=workspace:FindFirstChild(string.char(77,97,112))
for _0x9A4D,_0xD106 in ipairs(_0x4B78)do
if _0x084E and _0x084E:FindFirstChild(_0xD106)then returnstring.char(83,112,97,119,110,101,100)end
end
returnstring.char(78,111,116,32,115,112,97,119,110,101,100)end
function pollStatusRemotes()
if _0xED34.Sea ~=3 then
StatusRemote.Elite,StatusRemote.Cake,StatusRemote.PullLever=string.char(78,47,65),string.char(78,47,65),false
return
end
local _0x2B8C,_0xB59A=invoke(3,string.char(69,108,105,116,101,72,117,110,116,101,114),string.char(80,114,111,103,114,101,115,115))
if _0x2B8C and _0xB59A ~=nil then StatusRemote.Elite=tostring(_0xB59A)end
_0x2B8C,_0xB59A=invoke(3,string.char(67,97,107,101,80,114,105,110,99,101,83,112,97,119,110,101,114))
if _0x2B8C and _0xB59A ~=nil then StatusRemote.Cake=tostring(_0xB59A)end
_0x2B8C,_0xB59A=invoke(3,string.char(67,104,101,99,107,84,101,109,112,108,101,68,111,111,114))
if _0x2B8C then StatusRemote.PullLever=_0xB59A==true end
end
_0xED34.statusLoopId=(_0xED34.env.CrystalStatusLoop or 0)+1
_0xED34.env.CrystalStatusLoop=_0xED34.statusLoopId
task.spawn(function()
local _0xEEA9=-math.huge
while _0xED34.env.CrystalStatusLoop==_0xED34.statusLoopId do
pcall(function()
if os.clock()- _0xEEA9>=10 then
_0xEEA9=os.clock()
task.spawn(pcall,pollStatusRemotes)
end
setCard(string.char(80,108,97,99,101,32,73,100),tostring(game.PlaceId))
setCard(string.char(83,101,115,115,105,111,110,32,84,105,109,101),fmtSession(os.time()- StatusStart))
setCard(string.char(83,101,114,118,101,114,32,65,103,101),fmtAge(math.floor(workspace.DistributedGameTime)))
setCard(string.char(69,108,105,116,101,32,80,114,111,103,114,101,115,115),StatusRemote.Elite)
setCard(string.char(75,101,110,32,76,101,118,101,108),statusKen())
setCard(string.char(67,97,107,101,32,80,114,105,110,99,101),StatusRemote.Cake)
setCard(string.char(77,121,115,116,105,99,32,73,115,108,97,110,100),statusIsland({string.char(77,121,115,116,105,99,73,115,108,97,110,100),string.char(77,121,115,116,105,99,32,73,115,108,97,110,100)}))
setCard(string.char(77,111,111,110,32,83,116,97,116,117,115),statusMoon())
setCard(string.char(80,114,101,104,105,115,116,111,114,105,99,32,73,115,108,97,110,100),statusIsland({string.char(80,114,101,104,105,115,116,111,114,105,99,73,115,108,97,110,100),string.char(80,114,101,104,105,115,116,111,114,105,99,32,73,115,108,97,110,100)}))
setCard(string.char(83,112,121,32,83,116,97,116,117,115),string.char(78,47,65))
setCard(string.char(65,119,97,107,101,110,101,100,32,66,111,115,115,101,115),string.char(78,111,116,32,115,117,112,112,111,114,116,101,100))
setCard(string.char(82,97,99,101,32,84,105,101,114),statusRace())
setCard(string.char(80,117,108,108,32,76,101,118,101,114),StatusRemote.PullLever andstring.char(226,156,147)orstring.char(226,156,151))
end)
task.wait(1)
end
end)
BossSeaId=({[2753915549]=1,[4442272183]=2,[7449423635]=3})[game.PlaceId] or _0xED34.Sea
BossSeaList={
[1]={
{string.char(71,111,114,105,108,108,97,32,75,105,110,103),string.char(84,104,101,32,71,111,114,105,108,108,97,32,75,105,110,103)},{string.char(66,111,98,98,121)},{string.char(84,104,101,32,83,97,119),string.char(83,97,119)},{string.char(89,101,116,105)},
{string.char(77,111,98,32,76,101,97,100,101,114)},{string.char(86,105,99,101,32,65,100,109,105,114,97,108)},{string.char(83,97,98,101,114,32,69,120,112,101,114,116)},{string.char(87,97,114,100,101,110)},{string.char(67,104,105,101,102,32,87,97,114,100,101,110)},
{string.char(83,119,97,110)},{string.char(77,97,103,109,97,32,71,101,110,101,114,97,108),string.char(77,97,103,109,97,32,65,100,109,105,114,97,108)},{string.char(70,105,115,104,109,97,110,32,76,111,114,100)},
{string.char(83,107,121,32,87,97,114,108,111,114,100),string.char(87,121,115,112,101,114)},{string.char(76,105,103,104,116,110,105,110,103,32,71,111,100),string.char(84,104,117,110,100,101,114,32,71,111,100)},{string.char(67,121,98,111,114,103)},
},
[2]={
{string.char(68,105,97,109,111,110,100)},{string.char(74,101,114,101,109,121)},{string.char(70,97,106,105,116,97)},{string.char(68,111,110,32,83,119,97,110)},{string.char(83,109,111,107,101,32,65,100,109,105,114,97,108)},
{string.char(65,119,97,107,101,110,101,100,32,73,99,101,32,65,100,109,105,114,97,108),string.char(73,99,101,32,65,100,109,105,114,97,108)},{string.char(84,105,100,101,32,75,101,101,112,101,114)},{string.char(67,117,114,115,101,100,32,67,97,112,116,97,105,110)},{string.char(68,97,114,107,98,101,97,114,100)},
},
[3]={
{string.char(83,116,111,110,101)},{string.char(73,115,108,97,110,100,32,69,109,112,114,101,115,115)},{string.char(75,105,108,111,32,65,100,109,105,114,97,108)},{string.char(67,97,112,116,97,105,110,32,69,108,101,112,104,97,110,116)},
{string.char(66,101,97,117,116,105,102,117,108,32,80,105,114,97,116,101)},{string.char(67,97,107,101,32,81,117,101,101,110)},{string.char(76,111,110,103,109,97)},
},
}
BossNames={}
for _0x9A4D,entry in ipairs(BossSeaList[BossSeaId] or{})do BossNames[#BossNames+1]=entry[1] end
SelectedBosses={}
function normBossName(_0xD106)
return(cleanMobName(_0xD106):lower():gsub(string.char(94,116,104,101,37,115,43),""):gsub(string.char(37,115,42,37,91,46,45,37,93),""))
end
function bossEntryFor(mobName)
local _0x5FA3=normBossName(mobName)
for _0x9A4D,entry in ipairs(BossSeaList[BossSeaId] or{})do
if SelectedBosses[entry[1]] then
for _0x9A4D,alias in ipairs(entry)do
if normBossName(alias)==_0x5FA3 then return entry end
end
end
end
return nil
end
function findSelectedBoss()
local _0x397C=getCharacterRoot()
local _0x268C=workspace:FindFirstChild(string.char(69,110,101,109,105,101,115))
if not _0x397C or not _0x268C then return nil end
local _0x5188,_0xB9B4=nil,math.huge
for _0x9A4D,_0x0352 in ipairs(_0x268C:GetChildren())do
if isEnemyMob(_0x0352)and bossEntryFor(_0x0352.Name)then
local _0x441D=getHitPart(_0x0352)
if _0x441D then
local _0xA7B7=(_0x441D.Position - _0x397C.Position).Magnitude
if _0xA7B7<_0xB9B4 then _0x5188,_0xB9B4=_0x0352,_0xA7B7 end
end
end
end
return _0x5188
end
function bossLoop(_0xC252)
local _0x18B5=0
while _0xED34.BossFarmEnabled and _0xC252==_0xED34.BossRun do
local _0x2B8C,_0x818C=pcall(function()
if FactoryBusy then task.wait(0.3)return end
if _0xED34.FarmEnabled then
if os.clock()- _0x18B5>15 then
_0x18B5=os.clock()
end
task.wait(0.5)
return
end
local _0xED32=findSelectedBoss()
local _0x397C=getCharacterRoot()
local _0x441D=_0xED32 and getHitPart(_0xED32)
if not(_0xED32 and _0x441D and _0x397C)then
_0xED34.AttackTarget=nil
if _0x397C then ensureHoverVelocity(_0x397C)end
task.wait(0.3)
return
end
_0xED34.AttackTarget=_0xED32
_0xED34.NameM,_0xED34.PosMon=nil,nil
local _0x5987=_0x441D.Position+farmOffset()
local _0x9A4D,_0x45A8,_0x9A4D=_0x397C.CFrame:ToEulerAnglesYXZ()
local _0xA2A8=CFrame.new(_0x5987)*CFrame.Angles(0,_0x45A8,0)
Combat.approach(_0xA2A8,4,function()
return not _0xED34.BossFarmEnabled or _0xC252 ~=_0xED34.BossRun or _0xED34.FarmEnabled or not isAlive(_0xED32)
end)
end)
if not _0x2B8C then task.wait(1)end
task.wait()
end
if _0xC252==_0xED34.BossRun then
if not _0xED34.FarmEnabled then _0xED34.AttackTarget=nil end
if not _0xED34.FarmEnabled and not _0xED34.AutoSecondSeaEnabled then
setFlyHighlight(false)
Move.stop()
end
end
end
_0xED34.Logic.BossFarm=function(_0xBE4C)
_0xED34.BossFarmEnabled=_0xBE4C
_0xED34.BossRun+=1
local _0xC252=_0xED34.BossRun
if not _0xBE4C then
if not _0xED34.FarmEnabled then _0xED34.AttackTarget=nil end
if not _0xED34.FarmEnabled and not _0xED34.AutoSecondSeaEnabled then
setFlyHighlight(false)
Move.stop()
end
return
end
task.spawn(bossLoop,_0xC252)
end
function setBossSelection(_0x9FF5)
SelectedBosses={}
for _0x9A4D,_0x880E in ipairs(_0x9FF5)do
for _0x9A4D,_0x94B2 in ipairs(BossNames)do
if _0x94B2==_0x880E then SelectedBosses[_0x880E]=true end
end
end
end
BossDropdown=nil
pcall(function()
_0xED34.Main:Section({Title=string.char(66,111,115,115,32,40,83,101,97,32).. tostring(BossSeaId)..string.char(41)})
BossDropdown=_0xED34.Main:Dropdown({
Title=string.char(83,101,108,101,99,116,32,66,111,115,115),
Values=BossNames,
Value={},
Multi=true,
Flag=string.char(83,101,108,101,99,116,66,111,115,115),
Callback=function(_0xBE4C)setBossSelection(normalizeMultiSelection(_0xBE4C))end,
})
_0xED34.Main:Button({
Title=string.char(83,101,108,101,99,116,32,65,108,108),
Callback=function()
setBossSelection(BossNames)
pcall(function()BossDropdown:Set(BossNames)end)
logOnly({Title=string.char(66,111,115,115),Content=string.char(224,185,128,224,184,165,224,184,183,224,184,173,224,184,129,224,184,154,224,184,173,224,184,170,224,184,151,224,184,177,224,185,137,224,184,135,224,184,171,224,184,161,224,184,148,32).. #BossNames ..string.char(32,224,184,149,224,184,177,224,184,167),Duration=2,Type=string.char(115,117,99,99,101,115,115)})
end,
})
_0xED34.Main:Button({
Title=string.char(85,110,115,101,108,101,99,116,32,65,108,108),
Callback=function()
setBossSelection({})
pcall(function()BossDropdown:Set({})end)
logOnly({Title=string.char(66,111,115,115),Content=string.char(224,184,162,224,184,129,224,185,128,224,184,165,224,184,180,224,184,129,224,184,129,224,184,178,224,184,163,224,185,128,224,184,165,224,184,183,224,184,173,224,184,129,224,184,154,224,184,173,224,184,170,224,184,151,224,184,177,224,185,137,224,184,135,224,184,171,224,184,161,224,184,148,224,185,129,224,184,165,224,185,137,224,184,167),Duration=2,Type=string.char(115,117,99,99,101,115,115)})
end,
})
_0xED34.Main:Toggle({
Title=string.char(65,117,116,111,32,70,97,114,109,32,66,111,115,115),
Default=false,
Flag=string.char(65,117,116,111,70,97,114,109,66,111,115,115),
Callback=function(_0xBE4C)_0xED34.Logic.BossFarm(_0xBE4C)end,
})
end)
TeleportActive=false
TeleportRun=0
TeleportMode=nil
SelectedNpc,SelectedIsland=nil,nil
function listNpcNames()
local _0xD984,_0x9FF5={},{}
for _0x9A4D,_0x397C in ipairs({workspace,_0xED34.ReplicatedStorage})do
local _0x0C73=_0x397C:FindFirstChild(string.char(78,80,67,115))
for _0x9A4D,_0xB319 in ipairs(_0x0C73 and _0x0C73:GetChildren()or{})do
if(_0xB319:IsA(string.char(77,111,100,101,108))or _0xB319:IsA(string.char(66,97,115,101,80,97,114,116)))and not _0xD984[_0xB319.Name] then
_0xD984[_0xB319.Name]=true
_0x9FF5[#_0x9FF5+1]=_0xB319.Name
end
end
end
table.sort(_0x9FF5)
return _0x9FF5
end
function listIslandNames()
local _0xD984,_0x9FF5={},{}
local _0x948C=workspace:FindFirstChild(string.char(95,87,111,114,108,100,79,114,105,103,105,110))
local _0xFA1F=_0x948C and _0x948C:FindFirstChild(string.char(76,111,99,97,116,105,111,110,115))
for _0x9A4D,_0x2FB3 in ipairs(_0xFA1F and _0xFA1F:GetChildren()or{})do
if _0x2FB3:IsA(string.char(66,97,115,101,80,97,114,116))and not _0xD984[_0x2FB3.Name] then
_0xD984[_0x2FB3.Name]=true
_0x9FF5[#_0x9FF5+1]=_0x2FB3.Name
end
end
table.sort(_0x9FF5)
return _0x9FF5
end
function getNpcPosByName(_0x880E)
for _0x9A4D,_0x397C in ipairs({workspace,_0xED34.ReplicatedStorage})do
local _0x0C73=_0x397C:FindFirstChild(string.char(78,80,67,115))
local _0xB319=_0x0C73 and _0x0C73:FindFirstChild(_0x880E)
if _0xB319 and _0xB319:IsA(string.char(77,111,100,101,108))and _0xB319:GetPivot().Position.Y>-10000 then return _0xB319:GetPivot().Position end
if _0xB319 and _0xB319:IsA(string.char(66,97,115,101,80,97,114,116))then return _0xB319.Position end
end
return nil
end
function getIslandPosByName(_0x880E)
local _0x948C=workspace:FindFirstChild(string.char(95,87,111,114,108,100,79,114,105,103,105,110))
local _0xFA1F=_0x948C and _0x948C:FindFirstChild(string.char(76,111,99,97,116,105,111,110,115))
local _0x2FB3=_0xFA1F and _0xFA1F:FindFirstChild(_0x880E)
if _0x2FB3 and _0x2FB3:IsA(string.char(66,97,115,101,80,97,114,116))then return _0x2FB3.Position+Vector3.new(0,60,0)end
return nil
end
function teleportGoal()
if TeleportMode==string.char(110,112,99)and SelectedNpc then
local _0xF7C3=getNpcPosByName(SelectedNpc)
if _0xF7C3 then
requestNpcStream(_0xF7C3)
return _0xF7C3+Vector3.new(0,4,0)
end
elseif TeleportMode==string.char(105,115,108,97,110,100)and SelectedIsland then
return getIslandPosByName(SelectedIsland)
end
return nil
end
function teleportLoop(_0xC252)
local _0xF7BA=0
while TeleportActive and _0xC252==TeleportRun do
pcall(function()
if FactoryBusy then task.wait(0.3)return end
if _0xED34.FarmEnabled or _0xED34.BossFarmEnabled or RaidEnabled then
if os.clock()- _0xF7BA>15 then
_0xF7BA=os.clock()
end
task.wait(0.5)
return
end
local _0xC8BB,_0x397C=teleportGoal(),getCharacterRoot()
if not _0xC8BB or not _0x397C then
if os.clock()- _0xF7BA>5 then
_0xF7BA=os.clock()
end
task.wait(0.5)
return
end
if(_0x397C.Position - _0xC8BB).Magnitude>6 then
Move.to(CFrame.new(_0xC8BB),function()
return not TeleportActive or _0xC252 ~=TeleportRun or _0xED34.FarmEnabled or _0xED34.BossFarmEnabled
end)
else
ensureHoverVelocity(_0x397C)
end
end)
task.wait()
end
if _0xC252==TeleportRun and not(_0xED34.FarmEnabled or _0xED34.BossFarmEnabled or _0xED34.AutoSecondSeaEnabled)then
Move.stop()
end
end
_0xED34.Logic.TeleportGo=function(_0x9B03,_0xBE4C)
TeleportRun+=1
local _0xC252=TeleportRun
if not _0xBE4C then
if TeleportMode==_0x9B03 then
TeleportActive=false
if not(_0xED34.FarmEnabled or _0xED34.BossFarmEnabled or _0xED34.AutoSecondSeaEnabled)then Move.stop()end
end
return
end
TeleportMode=_0x9B03
TeleportActive=true
task.spawn(teleportLoop,_0xC252)
end
notifyTele=logOnly
HopBusy=false
HopBlacklist={}
HopMaxPlayers=12
HopDiag=""HopTotal=0
function callTimeout(_0x9C7E,_0x3148,...)
local _0x7E06=table.pack(...)
local _0xA0AC,_0x2B8C,_0xB59A=false,false,nil
task.spawn(function()
_0x2B8C,_0xB59A=pcall(_0x3148,table.unpack(_0x7E06,1,_0x7E06.n))
_0xA0AC=true
end)
local _0xACEF=os.clock()
while not _0xA0AC and os.clock()- _0xACEF<_0x9C7E do task.wait(0.05)end
if not _0xA0AC then return false,string.char(116,105,109,101,111,117,116)end
return _0x2B8C,_0xB59A
end
function findServerBrowser()
local _0xFA12=_0xED34.ReplicatedStorage:FindFirstChild(string.char(95,95,83,101,114,118,101,114,66,114,111,119,115,101,114))
if not _0xFA12 then _0xFA12=_0xED34.ReplicatedStorage:WaitForChild(string.char(95,95,83,101,114,118,101,114,66,114,111,119,115,101,114),3)end
if not _0xFA12 then _0xFA12=_0xED34.ReplicatedStorage:FindFirstChild(string.char(95,95,83,101,114,118,101,114,66,114,111,119,115,101,114),true)end
if _0xFA12 and _0xFA12:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110))then return _0xFA12 end
return nil
end
function collectHopServers(_0x897C,strict)
local _0x9FF5,_0xD984={},{}
local _0x74F7=strict and(HopMaxPlayers - 1)or HopMaxPlayers
local _0xAFFA=os.clock()
local _0xBC22=false
HopTotal=0
HopDiag=string.char(224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137,224,184,163,224,184,177,224,184,154,224,184,163,224,184,178,224,184,162,224,184,129,224,184,178,224,184,163,224,185,128,224,184,139,224,184,180,224,184,163,224,185,140,224,184,159)local _0x6FBC,_0xCD10={},{}
for _0x9A4D=1,8 do
local _0x8892=math.random(1,75)
if not _0xCD10[_0x8892] then _0xCD10[_0x8892]=true _0x6FBC[#_0x6FBC+1]=_0x8892 end
end
for _0x8892=1,4 do
if not _0xCD10[_0x8892] then _0xCD10[_0x8892]=true _0x6FBC[#_0x6FBC+1]=_0x8892 end
end
local _0xD572=0
for _0x9A4D,page in ipairs(_0x6FBC)do
local _0x2B8C,_0xDF89=callTimeout(8,function()return _0x897C:InvokeServer(page)end)
if not _0x2B8C or type(_0xDF89)~=string.char(116,97,98,108,101)then
_0xD572+=1
HopDiag=(string.char(224,184,171,224,184,153,224,185,137,224,184,178,32,37,100,58,32,111,107,61,37,115,32,224,185,132,224,184,148,224,185,137,32,37,115,32,37,115)):format(page,tostring(_0x2B8C),type(_0xDF89),type(_0xDF89)==string.char(115,116,114,105,110,103)and _0xDF89 or"")
if _0xD572>=3 then break end
else
for _0x09D5,_0xCC30 in pairs(_0xDF89)do
HopTotal+=1
if not _0xBC22 then
_0xBC22=true
local _0x8BB9={}
if type(_0xCC30)==string.char(116,97,98,108,101)then
for k in pairs(_0xCC30)do _0x8BB9[#_0x8BB9+1]=tostring(k)end
end
HopDiag=(string.char(224,184,149,224,184,177,224,184,167,224,184,173,224,184,162,224,185,136,224,184,178,224,184,135,32,107,101,121,61,37,115,32,105,110,102,111,61,37,115,32,102,105,101,108,100,115,61,37,115)):format(tostring(_0x09D5):sub(1,8),type(_0xCC30),table.concat(_0x8BB9,string.char(44)))
end
local _0xBD08=nil
if type(_0x09D5)==string.char(115,116,114,105,110,103)and #_0x09D5>=16 then
_0xBD08=_0x09D5
elseif type(_0xCC30)==string.char(116,97,98,108,101)then
_0xBD08=_0xCC30.JobId or _0xCC30.Id
end
if type(_0xBD08)==string.char(115,116,114,105,110,103)and _0xBD08 ~=game.JobId and not _0xD984[_0xBD08] then
_0xD984[_0xBD08]=true
local _0xC70D=HopBlacklist[_0xBD08]
if not(_0xC70D and _0xAFFA - _0xC70D<120)then
local _0x0FAE=type(_0xCC30)==string.char(116,97,98,108,101)and tonumber(_0xCC30.Count or _0xCC30.Players or _0xCC30.PlayerCount)or nil
if not _0x0FAE or _0x0FAE<_0x74F7 then _0x9FF5[#_0x9FF5+1]=_0xBD08 end
end
end
end
end
if #_0x9FF5>=10 then break end
end
return _0x9FF5
end
function watchTeleport()
local _0xE03E=game:GetService(string.char(84,101,108,101,112,111,114,116,83,101,114,118,105,99,101))
local _0xC519={_0xB8B3=nil}
_0xC519.c1=_0xE03E.TeleportInitFailed:Connect(function(_0x9A4D,_0x7B7B,message)
_0xC519.state=string.char(102,97,105,108,101,100)end)
_0xC519.c2=_0xED34.LocalPlayer.OnTeleport:Connect(function(st)
if st==Enum.TeleportState.Failed then
_0xC519.state=string.char(102,97,105,108,101,100)elseif _0xC519.state ~=string.char(102,97,105,108,101,100)then
_0xC519.state=string.char(115,116,97,114,116,101,100)end
end)
function _0xC519.stop()
if _0xC519.c1 then _0xC519.c1:Disconnect()_0xC519.c1=nil end
if _0xC519.c2 then _0xC519.c2:Disconnect()_0xC519.c2=nil end
end
return _0xC519
end
function waitWatch(_0xC519,_0x9C7E)
local _0xACEF=os.clock()
while not _0xC519.state and os.clock()- _0xACEF<_0x9C7E do task.wait(0.1)end
if _0xC519.state==string.char(115,116,97,114,116,101,100)then
local _0x8F3E=os.clock()
while _0xC519.state==string.char(115,116,97,114,116,101,100)and os.clock()- _0x8F3E<3 do task.wait(0.1)end
end
return _0xC519.state
end
HopApiDiag=""function httpGetBody(_0x00C1)
local _0x5CA0=(syn and syn.request)or request or http_request or(http and http.request)or(fluxus and fluxus.request)
if _0x5CA0 then
local _0x2B8C,_0xB59A=pcall(_0x5CA0,{Url=_0x00C1,Method=string.char(71,69,84)})
if _0x2B8C and type(_0xB59A)==string.char(116,97,98,108,101)then
if _0xB59A.Body and(_0xB59A.StatusCode==200 or _0xB59A.Success==true)then return _0xB59A.Body end
HopApiDiag=string.char(72,84,84,80,32).. tostring(_0xB59A.StatusCode or _0xB59A.StatusMessage)
elseif not _0x2B8C then
HopApiDiag=tostring(_0xB59A)
end
end
local _0x410D,_0xE976=pcall(function()return game:HttpGet(_0x00C1)end)
if _0x410D and type(_0xE976)==string.char(115,116,114,105,110,103)and #_0xE976>2 then return _0xE976 end
return nil
end
function fetchApiServers()
local _0xD11F=game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101))
local _0x9FF5,_0x103D={},nil
local _0x242F=math.random(1,2)==1 andstring.char(65,115,99)orstring.char(68,101,115,99)local _0xAFFA=os.clock()
HopApiDiag=string.char(224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137,224,184,130,224,185,137,224,184,173,224,184,161,224,184,185,224,184,165,224,184,136,224,184,178,224,184,129,32,65,80,73)for _0x9A4D=1,3 do
local _0x00C1=(string.char(104,116,116,112,115,58,47,47,103,97,109,101,115,46,114,111,98,108,111,120,46,99,111,109,47,118,49,47,103,97,109,101,115,47,37,100,47,115,101,114,118,101,114,115,47,80,117,98,108,105,99,63,115,111,114,116,79,114,100,101,114,61,37,115,38,101,120,99,108,117,100,101,70,117,108,108,71,97,109,101,115,61,116,114,117,101,38,108,105,109,105,116,61,49,48,48)):format(game.PlaceId,_0x242F)
if _0x103D then _0x00C1=_0x00C1 ..string.char(38,99,117,114,115,111,114,61).. _0x103D end
local _0xE976=httpGetBody(_0x00C1)
if not _0xE976 then break end
local _0x2B8C,_0x7A73=pcall(function()return _0xD11F:JSONDecode(_0xE976)end)
if not _0x2B8C or type(_0x7A73)~=string.char(116,97,98,108,101)or type(_0x7A73.data)~=string.char(116,97,98,108,101)then
HopApiDiag=string.char(224,184,173,224,185,136,224,184,178,224,184,153,32,74,83,79,78,32,224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137)break
end
for _0x9A4D,s in ipairs(_0x7A73.data)do
if type(s)==string.char(116,97,98,108,101)and type(s.id)==string.char(115,116,114,105,110,103)and s.id ~=game.JobId then
local _0x411A,_0x7581=tonumber(s.playing),tonumber(s.maxPlayers)
local _0xC70D=HopBlacklist[s.id]
if _0x411A and _0x7581 and _0x411A<_0x7581 and not(_0xC70D and _0xAFFA - _0xC70D<120)then
_0x9FF5[#_0x9FF5+1]=s.id
end
end
end
HopApiDiag=(string.char(65,80,73,32,224,185,132,224,184,148,224,185,137,32,37,100,32,224,185,128,224,184,139,224,184,180,224,184,163,224,185,140,224,184,159,224,184,151,224,184,181,224,185,136,224,184,167,224,185,136,224,184,178,224,184,135)):format(#_0x9FF5)
_0x103D=_0x7A73.nextPageCursor
if type(_0x103D)~=string.char(115,116,114,105,110,103)or #_0x9FF5>=20 then break end
end
return _0x9FF5
end
function tryDirectTeleport(_0xBD08)
local _0xE03E=game:GetService(string.char(84,101,108,101,112,111,114,116,83,101,114,118,105,99,101))
local _0xC519=watchTeleport()
local _0x2B8C=pcall(function()_0xE03E:TeleportToPlaceInstance(game.PlaceId,_0xBD08,_0xED34.LocalPlayer)end)
local _0xB8B3=_0x2B8C and waitWatch(_0xC519,8)orstring.char(102,97,105,108,101,100)_0xC519.stop()
return _0xB8B3==string.char(115,116,97,114,116,101,100)end
function tryBrowserTeleport(_0x897C,_0xBD08)
local _0xC519=watchTeleport()
local _0x2B8C,_0xB59A=callTimeout(12,function()return _0x897C:InvokeServer(string.char(116,101,108,101,112,111,114,116),_0xBD08)end)
local _0xB8B3=string.char(102,97,105,108,101,100)if _0x2B8C and _0xB59A ~=false then _0xB8B3=waitWatch(_0xC519,10)end
_0xC519.stop()
return _0xB8B3==string.char(115,116,97,114,116,101,100)end
function tryJob(_0x897C,_0xBD08)
if _0x897C and tryBrowserTeleport(_0x897C,_0xBD08)then return true end
if tryDirectTeleport(_0xBD08)then return true end
HopBlacklist[_0xBD08]=os.clock()
return false
end
function browserHop()
local _0x897C=findServerBrowser()
local _0x9FF5={}
if _0x897C then
local _0x2B8C,_0xCEB4=pcall(function()
local _0x083D=collectHopServers(_0x897C,true)
if #_0x083D==0 then _0x083D=collectHopServers(_0x897C,false)end
return _0x083D
end)
if _0x2B8C and type(_0xCEB4)==string.char(116,97,98,108,101)then _0x9FF5=_0xCEB4 end
endif #_0x9FF5==0 then
local _0x2B8C,_0xCEB4=pcall(fetchApiServers)
if _0x2B8C and type(_0xCEB4)==string.char(116,97,98,108,101)then _0x9FF5=_0xCEB4 end
end
if #_0x9FF5==0 then
Notify(string.char(72,111,112,32,83,101,114,118,101,114),string.char(224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137,224,184,163,224,184,178,224,184,162,224,184,138,224,184,183,224,185,136,224,184,173,224,185,128,224,184,139,224,184,180,224,184,163,224,185,140,224,184,159,58,32)..HopDiag..string.char(32,47,32)..HopApiDiag,8)
return false
end
for _0xD33D=#_0x9FF5,2,-1 do
local _0xB28A=math.random(1,_0xD33D)
_0x9FF5[_0xD33D],_0x9FF5[_0xB28A]=_0x9FF5[_0xB28A],_0x9FF5[_0xD33D]
end
for _0xD33D=1,math.min(#_0x9FF5,6)do
if tryJob(_0x897C,_0x9FF5[_0xD33D])then return true end
end
Notify(string.char(72,111,112,32,83,101,114,118,101,114),string.char(224,184,162,224,185,137,224,184,178,224,184,162,224,185,128,224,184,139,224,184,180,224,184,163,224,185,140,224,184,159,224,185,132,224,184,161,224,185,136,224,184,170,224,184,179,224,185,128,224,184,163,224,185,135,224,184,136),6)
return false
endfunction pauseForTeleport(_0x3148)
if HopBusy then return false end
HopBusy=true
local _0x74E7=_0xED34.FarmEnabled
if _0x74E7 then pcall(_0xED34.Logic.FarmToggle,false)end
local _0x438B,_0xA0AC=_0xED34.FarmRun,false
for _0x6048=1,2 do
task.wait(_0x6048==1 and 3 or 12)local _0x87C6,_0x2B8C=pcall(_0x3148)
_0xA0AC=_0x87C6 and _0x2B8C==true
if _0xA0AC then break end
warn(string.char(91,67,114,121,115,116,97,108,93,32,224,184,162,224,185,137,224,184,178,224,184,162,224,185,128,224,184,139,224,184,180,224,184,163,224,185,140,224,184,159,224,185,132,224,184,161,224,185,136,224,184,170,224,184,179,224,185,128,224,184,163,224,185,135,224,184,136,32,224,184,163,224,184,173,224,184,154,224,184,151,224,184,181,224,185,136,32)..try..(_0x87C6 and""or (string.char(58,32)..tostring(_0x2B8C))))
end
HopBusy=falseif _0x74E7 and not _0xA0AC and _0xED34.FarmRun==_0x438B then pcall(_0xED34.Logic.FarmToggle,true)end
return _0xA0AC
end
function hopServer()
return pauseForTeleport(browserHop)
end
function rejoinCurrent()
local _0xBD08=game.JobId
if type(_0xBD08)~=string.char(115,116,114,105,110,103)or _0xBD08==""then return false end
local _0x897C=findServerBrowser()
return tryJob(_0x897C,_0xBD08)
end
function rejoinServer()
return pauseForTeleport(function()
return rejoinCurrent()or browserHop()
end)
end
function safeValues(_0x9FF5)
if type(_0x9FF5)~=string.char(116,97,98,108,101)or #_0x9FF5==0 then return{string.char(45)}end
return _0x9FF5
end
function singleValue(_0xBE4C)
if type(_0xBE4C)==string.char(116,97,98,108,101)then _0xBE4C=_0xBE4C[1] end
if type(_0xBE4C)==string.char(115,116,114,105,110,103)and _0xBE4C ~=string.char(45)then return _0xBE4C end
return nil
end
pcall(function()
_0xED34.TeleportTab:Section({Title=string.char(78,80,67)})
_0xED34.TeleportTab:Dropdown({
Title=string.char(83,101,108,101,99,116,32,78,80,67),
Values=safeValues(listNpcNames()),
Flag=string.char(84,101,108,101,112,111,114,116,78,112,99),
Callback=function(_0xBE4C)SelectedNpc=singleValue(_0xBE4C)end,
})
_0xED34.TeleportTab:Toggle({
Title=string.char(71,111,32,84,111,32,78,80,67),
Default=false,
Flag=string.char(71,111,84,111,78,112,99),
Callback=function(_0xBE4C)_0xED34.Logic.TeleportGo(string.char(110,112,99),_0xBE4C)end,
})
end)
pcall(function()
_0xED34.TeleportTab:Section({Title=string.char(73,115,108,97,110,100)})
_0xED34.TeleportTab:Dropdown({
Title=string.char(83,101,108,101,99,116,32,73,115,108,97,110,100),
Values=safeValues(listIslandNames()),
Flag=string.char(84,101,108,101,112,111,114,116,73,115,108,97,110,100),
Callback=function(_0xBE4C)SelectedIsland=singleValue(_0xBE4C)end,
})
_0xED34.TeleportTab:Toggle({
Title=string.char(71,111,32,84,111,32,73,115,108,97,110,100),
Default=false,
Flag=string.char(71,111,84,111,73,115,108,97,110,100),
Callback=function(_0xBE4C)_0xED34.Logic.TeleportGo(string.char(105,115,108,97,110,100),_0xBE4C)end,
})
end)
_0xED34.okServerUi,_0xED34.errServerUi=pcall(function()
_0xED34.TeleportTab:Section({Title=string.char(83,101,97)})
_0xED34.TeleportTab:Button({Title=string.char(83,101,97,32,49),Callback=function()task.spawn(invoke,5,string.char(84,114,97,118,101,108,77,97,105,110))end})
_0xED34.TeleportTab:Button({Title=string.char(83,101,97,32,50),Callback=function()task.spawn(invoke,5,string.char(84,114,97,118,101,108,68,114,101,115,115,114,111,115,97))end})
_0xED34.TeleportTab:Button({Title=string.char(83,101,97,32,51),Callback=function()task.spawn(invoke,5,string.char(84,114,97,118,101,108,90,111,117))end})
_0xED34.TeleportTab:Section({Title=string.char(83,101,114,118,101,114)})
_0xED34.TeleportTab:Button({Title=string.char(82,101,106,111,105,110),Callback=function()task.spawn(rejoinServer)end})
_0xED34.TeleportTab:Button({Title=string.char(72,111,112,32,83,101,114,118,101,114),Callback=function()task.spawn(hopServer)end})
end)
if not _0xED34.okServerUi then end
AutoThirdSeaRun=AutoThirdSeaRun or 0
thirdNotify=logOnly
function findThirdMob(_0x880E)
for _0x9A4D,_0x0C73 in ipairs({workspace:FindFirstChild(string.char(69,110,101,109,105,101,115)),_0x880E~=string.char(114,105,112,95,105,110,100,114,97)and _0xED34.ReplicatedStorage or nil})do
for _0x9A4D,_0x4312 in ipairs(_0x0C73 and _0x0C73:GetChildren() or {})do
if _0x4312:IsA(string.char(77,111,100,101,108))and string.find(_0x4312.Name,_0x880E,1,true)and isAlive(_0x4312)and getHitPart(_0x4312)then return _0x4312 end
end
end
return nil
end
function thirdFight(_0x438B,_0x880E)
local _0x0352=findThirdMob(_0x880E)
if not _0x0352 then return false end
thirdNotify(string.char(224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,184,149,224,184,181,32)..name)
while AutoThirdSeaEnabled and _0x438B==AutoThirdSeaRun and isAlive(_0x0352)do
local _0x397C,_0x441D=getCharacterRoot(),getHitPart(_0x0352)
if not _0x397C or not _0x441D then break end
_0xED34.AttackTarget=_0x0352
local _0xC8BB=_0x441D.Position+farmOffset()
Combat.approach(CFrame.new(_0xC8BB),6,function()return not AutoThirdSeaEnabled or not isAlive(_0x0352)end)
task.wait(0.1)
end
_0xED34.AttackTarget=nil
return true
end
function visitBartilo(_0x438B)
local _0xC8BB=(findNpcPos({Npc=string.char(66,97,114,116,105,108,111)})or Vector3.new(-456.29,73.02,299.9))+Vector3.new(0,4,0)
Move.to(CFrame.new(_0xC8BB),function()return not AutoThirdSeaEnabled end)
local _0x397C=getCharacterRoot()
if not _0x397C or(_0x397C.Position-_0xC8BB).Magnitude>15 or not AutoThirdSeaEnabled then return false end
ensureHoverVelocity(_0x397C)
task.wait(1)
invoke(3,string.char(66,97,114,116,105,108,111,81,117,101,115,116,80,114,111,103,114,101,115,115),string.char(66,97,114,116,105,108,111))
return true
end
function touchPlates(_0x438B)
local _0x084E=workspace:FindFirstChild(string.char(77,97,112))
local _0x75C0=_0x084E and _0x084E:FindFirstChild(string.char(68,114,101,115,115,114,111,115,97))
local _0x0C73=_0x75C0 and _0x75C0:FindFirstChild(string.char(66,97,114,116,105,108,111,80,108,97,116,101,115))
if not _0x0C73 then return thirdNotify(string.char(224,185,132,224,184,161,224,185,136,224,184,158,224,184,154,32,66,97,114,116,105,108,111,80,108,97,116,101,115))end
for _0xD33D=1,8 do
local _0x9508=_0x0C73:FindFirstChild(string.char(80,108,97,116,101)..i)
if not _0x9508 then return thirdNotify(string.char(224,185,132,224,184,161,224,185,136,224,184,158,224,184,154,32,80,108,97,116,101)..i)end
local _0xF7C3=_0x9508:GetPivot().Position+Vector3.new(0,6,0)
thirdNotify(string.char(224,184,154,224,184,180,224,184,153,224,185,132,224,184,155,32,80,108,97,116,101)..i)
Move.to(CFrame.new(_0xF7C3),function()return not AutoThirdSeaEnabled end)
local _0x397C=getCharacterRoot()
if not AutoThirdSeaEnabled or _0x438B~=AutoThirdSeaRun or not _0x397C or(_0x397C.Position-_0xF7C3).Magnitude>10 then return end
local _0xBD1D=_0x9508:FindFirstChild(string.char(84,111,117,99,104,73,110,116,101,114,101,115,116),true)
local _0x441D=_0xBD1D and _0xBD1D.Parent or _0x9508
if not _0x441D:IsA(string.char(66,97,115,101,80,97,114,116))then return thirdNotify(string.char(80,108,97,116,101)..i..string.char(32,224,185,132,224,184,161,224,185,136,224,184,161,224,184,181,224,184,138,224,184,180,224,185,137,224,184,153,224,185,131,224,184,171,224,185,137,224,185,129,224,184,149,224,184,176))end
ensureHoverVelocity(_0x397C)
task.wait(0.5)if not firetouchinterest then return thirdNotify(string.char(224,184,149,224,184,177,224,184,167,224,184,163,224,184,177,224,184,153,224,185,132,224,184,161,224,185,136,224,184,161,224,184,181,32,102,105,114,101,116,111,117,99,104,105,110,116,101,114,101,115,116))end
for _0x9A4D=1,3 do
if not AutoThirdSeaEnabled or _0x438B~=AutoThirdSeaRun then return end
for _0x9A4D,limb in ipairs(_0xED34.LocalPlayer.Character:GetChildren())do
if limb:IsA(string.char(66,97,115,101,80,97,114,116))then
firetouchinterest(limb,_0x441D,0)
task.wait()
firetouchinterest(limb,_0x441D,1)
end
end
task.wait(0.3)
end
end
end
_0xED34.MythicFruits={string.char(84,45,82,101,120),string.char(77,97,109,109,111,116,104),string.char(68,111,117,103,104),string.char(83,104,97,100,111,119),string.char(86,101,110,111,109),string.char(71,97,115),string.char(67,111,110,116,114,111,108),string.char(83,112,105,114,105,116),string.char(84,105,103,101,114),string.char(76,101,111,112,97,114,100),string.char(89,101,116,105),string.char(75,105,116,115,117,110,101),string.char(68,114,97,103,111,110),string.char(71,114,97,118,105,116,121)}
function isMythicFruit(_0x880E,_0xDDAD)
if isLockedFruit(_0x880E)then return true end
if (tonumber(_0xDDAD)or 0)>=4 then return true end
for _0x9A4D,_0x4312 in ipairs(_0xED34.MythicFruits)do
if string.find(_0x880E,_0x4312,1,true)then return true end
end
return false
end
function backpackFruits()
local _0x9FF5={}
for _0x9A4D,_0xF116 in ipairs({_0xED34.LocalPlayer.Character,_0xED34.LocalPlayer:FindFirstChild(string.char(66,97,99,107,112,97,99,107))})do
for _0x9A4D,_0x5F2B in ipairs(_0xF116 and _0xF116:GetChildren() or {})do
if _0x5F2B:IsA(string.char(84,111,111,108))and string.sub(_0x5F2B.Name,-6)==string.char(32,70,114,117,105,116)then _0x9FF5[#_0x9FF5+1]=_0x5F2B end
end
end
return _0x9FF5
end
FruitFallback={
{string.char(82,111,99,107,101,116),5000},
{string.char(83,112,105,110),7500},
{string.char(66,108,97,100,101),30000},
{string.char(83,112,114,105,110,103),60000},
{string.char(66,111,109,98),80000},
{string.char(83,109,111,107,101),100000},
{string.char(83,112,105,107,101),180000},
{string.char(70,108,97,109,101),250000},
{string.char(73,99,101),350000},
{string.char(83,97,110,100),420000},
{string.char(68,97,114,107),500000},
{string.char(69,97,103,108,101),550000},
{string.char(68,105,97,109,111,110,100),600000},
{string.char(76,105,103,104,116),650000},
{string.char(82,117,98,98,101,114),750000},
{string.char(71,104,111,115,116),940000},
{string.char(77,97,103,109,97),960000},
{string.char(81,117,97,107,101),1000000},
{string.char(66,117,100,100,104,97),1200000},
{string.char(76,111,118,101),1300000},
{string.char(67,114,101,97,116,105,111,110),1400000},
{string.char(83,112,105,100,101,114),1500000},
{string.char(83,111,117,110,100),1700000},
{string.char(80,104,111,101,110,105,120),1800000},
{string.char(80,111,114,116,97,108),1900000},
{string.char(76,105,103,104,116,110,105,110,103),2100000},
{string.char(80,97,105,110),2300000},
{string.char(66,108,105,122,122,97,114,100),2400000},
{string.char(71,114,97,118,105,116,121),2500000},
{string.char(77,97,109,109,111,116,104),2700000},
{string.char(84,45,82,101,120),2700000},
{string.char(68,111,117,103,104),2800000},
{string.char(83,104,97,100,111,119),2900000},
{string.char(86,101,110,111,109),3000000},
{string.char(71,97,115),3200000},
{string.char(67,111,110,116,114,111,108),3200000},
{string.char(83,112,105,114,105,116),3400000},
{string.char(84,105,103,101,114),5000000},
{string.char(89,101,116,105),5000000},
{string.char(75,105,116,115,117,110,101),8000000},
{string.char(68,114,97,103,111,110),15000000},
}
FruitAlias={Blade={string.char(67,104,111,112)},Eagle={string.char(70,97,108,99,111,110)},Creation={string.char(66,97,114,114,105,101,114)},Spider={string.char(83,116,114,105,110,103)},Portal={string.char(68,111,111,114)},Lightning={string.char(82,117,109,98,108,101)},Pain={string.char(80,97,119)},Tiger={string.char(76,101,111,112,97,114,100)}}
function getFruitList()
local _0x2B8C,_0xB59A=invoke(5,string.char(71,101,116,70,114,117,105,116,115),false)
if _0x2B8C and type(_0xB59A)==string.char(116,97,98,108,101)and next(_0xB59A)~=nil then return _0xB59A end
_0x2B8C,_0xB59A=invoke(5,string.char(71,101,116,70,114,117,105,116,115))
if _0x2B8C and type(_0xB59A)==string.char(116,97,98,108,101)and next(_0xB59A)~=nil then return _0xB59A end
if not FruitListWarned then
FruitListWarned=true
end
return nil
end
function fruitPrices()
local _0x1A61={}
for _0x9A4D,_0x7113 in ipairs(FruitFallback)do
_0x1A61[_0x7113[1]..string.char(45)..f[1]]=_0x7113[2]
for _0x9A4D,a in ipairs(FruitAlias[_0x7113[1]]or {})do _0x1A61[a..string.char(45)..a]=_0x7113[2]end
end
for _0x9A4D,_0x7113 in pairs(getFruitList()or {})do
if type(_0x7113)==string.char(116,97,98,108,101)and _0x7113.Name and tonumber(_0x7113.Price)then _0x1A61[_0x7113.Name]=tonumber(_0x7113.Price)end
end
return _0x1A61
end
function findTrevorTool(_0x1A61)
for _0x9A4D,_0x5F2B in ipairs(backpackFruits())do
local _0x0147=string.match(_0x5F2B.Name,string.char(94,40,46,45,41,32,70,114,117,105,116,36))
local _0x880E=_0x5F2B:GetAttribute(string.char(79,114,105,103,105,110,97,108,78,97,109,101))or(_0x0147 and(_0x0147..string.char(45)..base))
local _0xE560=_0x880E and _0x1A61[_0x880E]
if _0xE560 and _0xE560>=1000000 and not isMythicFruit(_0x880E)then return _0x5F2B,_0x880E end
end
return nil
end
function rollFruit()
if os.clock()-(GachaAt or -math.huge)<600 then return false end
GachaAt=os.clock()
local _0xBE18=_0xED34.Net:FindFirstChild(string.char(82,70,47,71,97,99,104,97,78,101,116,119,111,114,107,82,70))
if not _0xBE18 then
thirdNotify(string.char(224,185,132,224,184,161,224,185,136,224,184,158,224,184,154,32,71,97,99,104,97,78,101,116,119,111,114,107,82,70))
return false
end
thirdNotify(string.char(224,185,132,224,184,161,224,185,136,224,184,161,224,184,181,224,184,156,224,184,165,32,49,77,43,32,224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,184,170,224,184,184,224,185,136,224,184,161,224,184,156,224,184,165))
local _0x2B8C,_0xB59A=callTimeout(8,function()return _0xBE18:InvokeServer({Context=string.char(80,117,114,99,104,97,115,101),BoxName=string.char(90,105,111,108,101,115,71,97,99,104,97)})end)
task.wait(2)
return true
end
StoreTried=setmetatable({},{__mode=string.char(107)})
function storeFruits(_0x1A61,shouldStore)
for _0x9A4D,_0x5F2B in ipairs(backpackFruits())do
local _0x880E=_0x5F2B:GetAttribute(string.char(79,114,105,103,105,110,97,108,78,97,109,101))
if _0x880E and shouldStore(_0x880E,_0x1A61[_0x880E]or 0)and os.clock()-(StoreTried[_0x5F2B]or -math.huge)>30 then
StoreTried[_0x5F2B]=os.clock()
local _0x2B8C,_0xB59A=invoke(5,string.char(83,116,111,114,101,70,114,117,105,116),_0x880E,_0x5F2B)
end
end
end
function readStoredFruits()
local _0x4620=false
for _0x9A4D,cmd in ipairs({string.char(103,101,116,73,110,118,101,110,116,111,114,121),string.char(103,101,116,73,110,118,101,110,116,111,114,121,70,114,117,105,116,115)})do
local _0xFB9C,_0xB59A=invoke(8,cmd)
if type(_0xB59A)==string.char(116,97,98,108,101)then
local _0x9FF5={}
for _0x9A4D,_0x3025 in pairs(_0xB59A)do
if type(_0x3025)==string.char(116,97,98,108,101)and _0x3025.Name and(cmd==string.char(103,101,116,73,110,118,101,110,116,111,114,121,70,114,117,105,116,115)or _0x3025.Type==string.char(66,108,111,120,32,70,114,117,105,116))then
_0x9FF5[#_0x9FF5+1]=_0x3025
end
end
_0x4620=true
if #_0x9FF5>0 then return _0x9FF5 end
end
end
if _0x4620 then return {}end
return nil
end
function giveTrevor(_0x438B)
local _0x1A61=fruitPrices()
if not _0x1A61 then return thirdNotify(string.char(224,184,173,224,185,136,224,184,178,224,184,153,224,184,163,224,184,178,224,184,132,224,184,178,224,184,156,224,184,165,224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137))end
storeFruits(_0x1A61,function(_0x880E,_0xE560)return _0xE560<1000000 or isMythicFruit(_0x880E)end)
for _0x9A4D,_0x5F2B in ipairs(backpackFruits())do
if isMythicFruit(_0x5F2B:GetAttribute(string.char(79,114,105,103,105,110,97,108,78,97,109,101))or _0x5F2B.Name)then
return thirdNotify(string.char(224,184,161,224,184,181,224,184,156,224,184,165,32,77,121,116,104,105,99,97,108,32,224,185,131,224,184,153,224,184,129,224,184,163,224,184,176,224,185,128,224,184,155,224,185,139,224,184,178,32,224,185,128,224,184,129,224,185,135,224,184,154,224,185,128,224,184,130,224,185,137,224,184,178,224,184,132,224,184,165,224,184,177,224,184,135,224,184,129,224,185,136,224,184,173,224,184,153,32,224,184,129,224,184,177,224,184,153,224,185,128,224,184,170,224,184,181,224,184,162,224,184,156,224,184,180,224,184,148,224,184,165,224,184,185,224,184,129))
end
end
local _0xCA6A,_0x880E=findTrevorTool(_0x1A61)
if not _0xCA6A then
local _0xC12C=readStoredFruits()
if not _0xC12C then thirdNotify(string.char(224,184,173,224,185,136,224,184,178,224,184,153,224,184,132,224,184,165,224,184,177,224,184,135,224,184,156,224,184,165,224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137,32,224,184,130,224,185,137,224,184,178,224,184,161,224,185,132,224,184,155,224,184,170,224,184,184,224,185,136,224,184,161,47,224,184,154,224,184,180,224,184,153,224,185,128,224,184,129,224,185,135,224,184,154))end
local _0x7239,_0x5188=nil,math.huge
for _0x9A4D,_0x3025 in ipairs(_0xC12C or {})do
if _0x3025.Name then
local _0xE560=_0x1A61[_0x3025.Name]or tonumber(_0x3025.Value)
if _0xE560 and _0xE560>=1000000 and _0xE560<_0x5188 and not isMythicFruit(_0x3025.Name,_0x3025.Rarity)then
_0x7239,_0x5188=_0x3025.Name,_0xE560
end
end
end
if not _0x7239 and not _0xCA6A then
if rollFruit()then return end
thirdNotify(string.char(224,184,154,224,184,180,224,184,153,224,184,171,224,184,178,224,184,156,224,184,165,224,185,131,224,184,153,224,185,129,224,184,161,224,184,158))
collectWorldFruit(_0x1A61,_0x438B,function()return not AutoThirdSeaEnabled or _0x438B~=AutoThirdSeaRun end,1000000)
return
end
if not AutoThirdSeaEnabled or _0x438B~=AutoThirdSeaRun then return end
if _0x7239 then
thirdNotify(string.char(224,184,171,224,184,162,224,184,180,224,184,154,224,184,156,224,184,165,32)..pick..string.char(32,224,184,136,224,184,178,224,184,129,224,184,132,224,184,165,224,184,177,224,184,135))
local _0x9A4D,_0x4945=invoke(5,string.char(76,111,97,100,70,114,117,105,116),_0x7239)
local _0xACEF=os.clock()
repeat
task.wait(0.25)
_0xCA6A,_0x880E=findTrevorTool(_0x1A61)
until _0xCA6A or os.clock()-_0xACEF>5
if not _0xCA6A then return thirdNotify(string.char(224,184,171,224,184,162,224,184,180,224,184,154,224,184,156,224,184,165,224,184,173,224,184,173,224,184,129,224,184,161,224,184,178,224,185,132,224,184,161,224,185,136,224,184,170,224,184,179,224,185,128,224,184,163,224,185,135,224,184,136))end
end
end
local _0x3201=getHumanoid()
if not _0x3201 or not AutoThirdSeaEnabled or _0x438B~=AutoThirdSeaRun then return end
local _0x351D=findNpcPos({Npc=string.char(84,114,101,118,111,114)})
if _0x351D then
local _0xC8BB=_0x351D+Vector3.new(0,4,0)
thirdNotify(string.char(224,184,154,224,184,180,224,184,153,224,185,132,224,184,155,224,184,171,224,184,178,32,84,114,101,118,111,114))
Move.to(CFrame.new(_0xC8BB),function()return not AutoThirdSeaEnabled or _0x438B~=AutoThirdSeaRun end)
local _0x397C=getCharacterRoot()
if not _0x397C or(_0x397C.Position-_0xC8BB).Magnitude>15 then return thirdNotify(string.char(224,184,154,224,184,180,224,184,153,224,185,132,224,184,155,224,185,132,224,184,161,224,185,136,224,184,150,224,184,182,224,184,135,32,84,114,101,118,111,114))end
ensureHoverVelocity(_0x397C)
task.wait(0.5)
else
thirdNotify(string.char(224,185,132,224,184,161,224,185,136,224,184,158,224,184,154,224,184,149,224,184,179,224,185,129,224,184,171,224,184,153,224,185,136,224,184,135,32,84,114,101,118,111,114,32,224,184,165,224,184,173,224,184,135,224,184,170,224,185,136,224,184,135,224,184,156,224,184,165,224,184,136,224,184,178,224,184,129,224,184,149,224,184,163,224,184,135,224,184,153,224,184,181,224,185,137))
end
_0x3201=getHumanoid()
if not _0x3201 or not _0xCA6A.Parent or not AutoThirdSeaEnabled or _0x438B~=AutoThirdSeaRun then return end
Equip.tool(_0xCA6A)
task.wait(0.5)
thirdNotify(string.char(224,185,131,224,184,171,224,185,137,224,184,156,224,184,165,32)..name..string.char(32,224,185,129,224,184,129,224,185,136,32,84,114,101,118,111,114))
for _0x9A4D,_0xBC71 in ipairs({string.char(49),string.char(50),string.char(51)})do
if not AutoThirdSeaEnabled or _0x438B~=AutoThirdSeaRun then return end
local _0x9A4D,_0xB59A=invoke(5,string.char(84,97,108,107,84,114,101,118,111,114),_0xBC71)
task.wait(0.5)
end
end
function thirdStep(_0x438B)
if FactoryBusy then return end
if _0xED34.FarmEnabled or _0xED34.BossFarmEnabled or _0xED34.AutoSecondSeaEnabled then return thirdNotify(string.char(224,184,155,224,184,180,224,184,148,32,97,117,116,111,32,102,97,114,109,32,47,32,98,111,115,115,32,47,32,115,101,99,111,110,100,32,115,101,97,32,224,184,129,224,185,136,224,184,173,224,184,153))end
if _0xED34.Sea==3 then return thirdNotify(string.char(224,184,173,224,184,162,224,184,185,224,185,136,32,83,101,97,32,51,32,224,185,129,224,184,165,224,185,137,224,184,167))end
if _0xED34.Sea~=2 then
if getPlayerLevel()>=1500 then travelToSea(2)end
return
end
if getPlayerLevel()<1500 then return thirdNotify(string.char(224,184,149,224,185,137,224,184,173,224,184,135,224,185,128,224,184,165,224,185,128,224,184,167,224,184,165,32,49,53,48,48,32,224,184,130,224,184,182,224,185,137,224,184,153,224,185,132,224,184,155))end
local _0x9A4D,_0xFEFE=invoke(5,string.char(71,101,116,85,110,108,111,99,107,97,98,108,101,115))
local _0x9A4D,_0x4F41=invoke(5,string.char(66,97,114,116,105,108,111,81,117,101,115,116,80,114,111,103,114,101,115,115),string.char(66,97,114,116,105,108,111))
if os.clock()-(ThirdStateAt or 0)>10 then
ThirdStateAt=os.clock()
end
if _0x4F41==3 then
if type(_0xFEFE)~=string.char(116,97,98,108,101)then return thirdNotify(string.char(224,185,128,224,184,138,224,185,135,224,184,129,224,184,167,224,185,136,224,184,178,224,184,170,224,185,136,224,184,135,224,184,156,224,184,165,224,185,131,224,184,171,224,185,137,32,84,114,101,118,111,114,32,224,185,129,224,184,165,224,185,137,224,184,167,224,184,171,224,184,163,224,184,183,224,184,173,224,184,162,224,184,177,224,184,135,224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137))end
if not _0xFEFE.FlamingoAccess then return giveTrevor(_0x438B)end
end
if thirdFight(_0x438B,string.char(114,105,112,95,105,110,100,114,97))then return end
local _0x9A4D,_0x3791=invoke(5,string.char(90,81,117,101,115,116,80,114,111,103,114,101,115,115),string.char(67,104,101,99,107))
if _0x3791==1 then
thirdNotify(string.char(224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,185,132,224,184,155,32,83,101,97,32,51))
invoke(5,string.char(84,114,97,118,101,108,90,111,117))
return
end
if _0x3791==0 then
if not thirdFight(_0x438B,string.char(114,105,112,95,105,110,100,114,97))then
thirdNotify(string.char(224,185,128,224,184,163,224,184,180,224,185,136,224,184,161,224,184,170,224,184,185,224,185,137,32,114,105,112,95,105,110,100,114,97))
invoke(5,string.char(90,81,117,101,115,116,80,114,111,103,114,101,115,115),string.char(66,101,103,105,110))
end
return
end
local _0x9A4D,_0xFA12=invoke(5,string.char(66,97,114,116,105,108,111,81,117,101,115,116,80,114,111,103,114,101,115,115),string.char(66,97,114,116,105,108,111))
if os.clock()-(ThirdDebugAt or 0)>15 then
ThirdDebugAt=os.clock()
local _0x9A4D,_0x9A65=invoke(5,string.char(71,101,116,85,110,108,111,99,107,97,98,108,101,115))
end
if _0xFA12==0 then
local _0x46B6=hasActiveQuest(true)
local _0x42E7=readQuestWindowText()
if not(_0x46B6 and _0x42E7 and string.find(_0x42E7,string.char(115,119,97,110,32,112,105,114,97,116,101),1,true)and string.find(_0x42E7,string.char(53,48),1,true))and os.clock()-(BartiloAt or 0)>20 then
thirdNotify(string.char(224,184,154,224,184,180,224,184,153,224,185,132,224,184,155,224,184,163,224,184,177,224,184,154,224,185,128,224,184,132,224,184,167,224,184,170,224,184,151,224,184,181,224,185,136,32,66,97,114,116,105,108,111))
if not visitBartilo(_0x438B)then return end
if _0x46B6 then invoke(3,string.char(65,98,97,110,100,111,110,81,117,101,115,116))end
invoke(3,string.char(83,116,97,114,116,81,117,101,115,116),string.char(66,97,114,116,105,108,111,81,117,101,115,116),1)
invalidateQuestCache()
BartiloAt=os.clock()
return
end
if not thirdFight(_0x438B,string.char(83,119,97,110,32,80,105,114,97,116,101))then
local _0xF7C3=getPatrolPos(string.char(83,119,97,110,32,80,105,114,97,116,101))
if _0xF7C3 then Move.to(CFrame.new(_0xF7C3),function()return not AutoThirdSeaEnabled or findThirdMob(string.char(83,119,97,110,32,80,105,114,97,116,101))~=nil end)end
end
elseif _0xFA12==1 then
if BartiloSeen~=1 then
thirdNotify(string.char(224,184,129,224,184,165,224,184,177,224,184,154,224,185,132,224,184,155,224,184,170,224,185,136,224,184,135,224,185,128,224,184,132,224,184,167,224,184,170,32,224,184,163,224,184,177,224,184,154,224,185,128,224,184,132,224,184,167,224,184,170,32,74,101,114,101,109,121))
if visitBartilo(_0x438B)then BartiloSeen=1 end
return
end
if not thirdFight(_0x438B,string.char(74,101,114,101,109,121))then
thirdNotify(string.char(224,184,163,224,184,173,224,184,154,224,184,173,224,184,170,32,74,101,114,101,109,121,32,224,185,128,224,184,129,224,184,180,224,184,148))
local _0xF7C3=getPatrolPos(string.char(74,101,114,101,109,121))
if _0xF7C3 then Move.to(CFrame.new(_0xF7C3),function()return not AutoThirdSeaEnabled or findThirdMob(string.char(74,101,114,101,109,121))~=nil end)end
end
elseif _0xFA12==2 then
if BartiloSeen~=2 then
thirdNotify(string.char(224,184,129,224,184,165,224,184,177,224,184,154,224,185,132,224,184,155,224,184,170,224,185,136,224,184,135,224,185,128,224,184,132,224,184,167,224,184,170,32,74,101,114,101,109,121))
if visitBartilo(_0x438B)then BartiloSeen=2 end
return
end
local _0xC8BB=Vector3.new(-1836,11,1714)
local _0x397C=getCharacterRoot()
if _0x397C and(_0x397C.Position-_0xC8BB).Magnitude>8 then
Move.to(CFrame.new(_0xC8BB),function()return not AutoThirdSeaEnabled end)
else
touchPlates(_0x438B)
if not AutoThirdSeaEnabled or _0x438B~=AutoThirdSeaRun then return end
task.wait(2)
local _0x9A4D,_0x47C6=invoke(5,string.char(66,97,114,116,105,108,111,81,117,101,115,116,80,114,111,103,114,101,115,115),string.char(66,97,114,116,105,108,111))
if _0x47C6==2 then
thirdNotify(string.char(224,184,138,224,185,136,224,184,167,224,184,162,224,184,153,224,184,177,224,184,129,224,185,130,224,184,151,224,184,169,224,185,129,224,184,165,224,185,137,224,184,167,32,224,184,129,224,184,165,224,184,177,224,184,154,224,185,132,224,184,155,224,184,170,224,185,136,224,184,135,224,185,128,224,184,132,224,184,167,224,184,170))
visitBartilo(_0x438B)
end
end
elseif _0xFA12==3 then
local _0x9A4D,_0x9A65=invoke(5,string.char(71,101,116,85,110,108,111,99,107,97,98,108,101,115))
if type(_0x9A65)==string.char(116,97,98,108,101)and not _0x9A65.FlamingoAccess then
return giveTrevor(_0x438B)
end
if os.clock()-(IndraAt or 0)>20 then
IndraAt=os.clock()
local _0x9A4D,_0xB59A=invoke(5,string.char(90,81,117,101,115,116,80,114,111,103,114,101,115,115),string.char(66,101,103,105,110))
task.wait(3)
if findThirdMob(string.char(114,105,112,95,105,110,100,114,97))then return end
end
if not thirdFight(_0x438B,string.char(68,111,110,32,83,119,97,110))then
thirdNotify(string.char(224,184,163,224,184,173,224,184,154,224,184,173,224,184,170,32,68,111,110,32,83,119,97,110,32,224,185,128,224,184,129,224,184,180,224,184,148))
end
else
thirdNotify(string.char(224,185,128,224,184,138,224,185,135,224,184,129,224,184,170,224,184,150,224,184,178,224,184,153,224,184,176,32,66,97,114,116,105,108,111,32,224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137))
end
end
_0xED34.Logic.AutoThirdSea=function(_0xBE4C)
AutoThirdSeaEnabled=_0xBE4C
AutoThirdSeaRun+=1
BartiloSeen,BartiloAt,IndraAt=nil,nil,nil
local _0x438B=AutoThirdSeaRun
if not _0xBE4C then
_0xED34.AttackTarget=nil
if not isAnyAutomationActive()then Move.stop()end
return
end
task.spawn(function()
while AutoThirdSeaEnabled and _0x438B==AutoThirdSeaRun do
local _0x2B8C,_0x818C=pcall(thirdStep,_0x438B)
if not _0x2B8C then end
task.wait(1)
end
end)
end
AutoFruitEnabled=false
AutoChestEnabled=false
_0xED34.AutoFruitRun=0
_0xED34.FruitSkip=setmetatable({},{__mode=string.char(107)})
function _0xED34.fruitPriceByName(_0x1A61,_0x880E)
local _0x0147=string.match(_0x880E,string.char(94,40,46,45,41,32,70,114,117,105,116,36))
if not _0x0147 or _0x0147==""then return nil end
for _0x09D5,_0xE560 in pairs(_0x1A61)do
if string.sub(_0x09D5,1,#_0x0147+1)==_0x0147..string.char(45)then return _0xE560 end
end
return nil
end
function _0xED34.findWorldFruit(_0x1A61,minPrice)
local _0x397C=getCharacterRoot()
if not _0x397C then return nil end
local _0x5188,_0xB9B4=nil,math.huge
for _0x9A4D,_0x2F4C in ipairs(workspace:GetChildren())do
if (_0x2F4C:IsA(string.char(84,111,111,108))or _0x2F4C:IsA(string.char(77,111,100,101,108)))and string.find(_0x2F4C.Name,string.char(70,114,117,105,116),1,true)
and not(_0xED34.FruitSkip[_0x2F4C]and _0xED34.FruitSkip[_0x2F4C]>os.clock())then
local _0x0BE3=_0x2F4C:FindFirstChild(string.char(72,97,110,100,108,101))
if _0x0BE3 and _0x0BE3:IsA(string.char(66,97,115,101,80,97,114,116))then
local _0xE560=_0xED34.fruitPriceByName(_0x1A61,_0x2F4C.Name)
if not _0xE560 or _0xE560>=minPrice then
local _0xA7B7=(_0x0BE3.Position-_0x397C.Position).Magnitude
if _0xA7B7<_0xB9B4 then _0x5188,_0xB9B4=_0x2F4C,_0xA7B7 end
end
end
end
end
return _0x5188
end
_0xED34.findChest=nil
function _0xED34.stopFruitFly()
if _0xED34.FarmEnabled or _0xED34.AutoSecondSeaEnabled or AutoThirdSeaEnabled or _0xED34.BossFarmEnabled
or HopFruitEnabled or RaidEnabled or TeleportActive then return end
if AutoChestEnabled and _0xED34.findChest and _0xED34.findChest()then return end
if _0xED34.HoverBV or _0xED34.NoclipOn or _0xED34.IsFlying then
Move.stop()
end
end
_0xED34.collectWorldFruitInner=nil
function collectWorldFruit(_0x1A61,runId,stopFn,minPrice)
local _0x7B7B=_0xED34.collectWorldFruitInner(_0x1A61,runId,stopFn,minPrice)
if not stopFn()then _0xED34.stopFruitFly()end
return _0x7B7B
end
function _0xED34.collectWorldFruitInner(_0x1A61,runId,stopFn,minPrice)
local _0x11A0=_0xED34.findWorldFruit(_0x1A61,minPrice)
local _0x0BE3=_0x11A0 and _0x11A0:FindFirstChild(string.char(72,97,110,100,108,101))
if not _0x0BE3 then return false end
local function _0x7B36()
return stopFn()or _0x11A0.Parent~=workspace
end
Move.to(CFrame.new(_0x0BE3.Position),_0x7B36)
if zoneContinue(_0x0BE3.Position)and not _0x7B36()then Move.to(CFrame.new(_0x0BE3.Position),_0x7B36)end
local _0x397C=getCharacterRoot()
if _0x7B36()or not _0x397C or(_0x397C.Position-_0x0BE3.Position).Magnitude>10 then return false end
Move.snap(_0x0BE3.CFrame)
if firetouchinterest then
firetouchinterest(_0x397C,_0x0BE3,0)
task.wait()
firetouchinterest(_0x397C,_0x0BE3,1)
end
task.wait(1)
if _0x11A0.Parent==workspace then _0xED34.FruitSkip[_0x11A0]=os.clock()+30 end
return true
end
_0xED34.Logic.AutoFruit=function(_0xBE4C)
AutoFruitEnabled=_0xBE4C
_0xED34.AutoFruitRun+=1
local _0x438B=_0xED34.AutoFruitRun
if not _0xBE4C then
if not isAnyAutomationActive()then Move.stop()end
return
end
task.spawn(function()
local _0x1A61
local function _0xE254()return not AutoFruitEnabled or _0x438B~=_0xED34.AutoFruitRun end
while not _0xE254()do
local _0x2B8C,_0x818C=pcall(function()
if FactoryBusy or HopFruitEnabled or RaidEnabled or TeleportActive or _0xED34.FarmEnabled or _0xED34.BossFarmEnabled or _0xED34.AutoSecondSeaEnabled or AutoThirdSeaEnabled then return end
_0x1A61=_0x1A61 or fruitPrices()
if not _0x1A61 then return end
collectWorldFruit(_0x1A61,_0x438B,_0xE254,0)
end)
if not _0x2B8C then end
task.wait(1)
end
end)
end
_0xED34.FruitTab=_0xED34.Window:Tab({Title=string.char(70,114,117,105,116),Icon=string.char(115,104,111,112,112,105,110,103,45,99,97,114,116)})
function openGameWindow(_0xE08B,exactNames,keywords)
local _0x8892=_0xED34.LocalPlayer:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
if not _0x8892 then return false end
local function _0xA7FC(_0x2F4C)
if _0x2F4C:IsA(string.char(83,99,114,101,101,110,71,117,105))then
_0x2F4C.Enabled=true
elseif _0x2F4C:IsA(string.char(71,117,105,79,98,106,101,99,116))then
_0x2F4C.Visible=true
local _0x8C3F=_0x2F4C.Parent
while _0x8C3F and _0x8C3F~=_0x8892 do
if _0x8C3F:IsA(string.char(83,99,114,101,101,110,71,117,105))then _0x8C3F.Enabled=true
elseif _0x8C3F:IsA(string.char(71,117,105,79,98,106,101,99,116))then _0x8C3F.Visible=true end
_0x8C3F=_0x8C3F.Parent
end
end
end
for _0x9A4D,_0x880E in ipairs(exactNames)do
local _0x2F4C=_0x8892:FindFirstChild(_0x880E,true)
if _0x2F4C and(_0x2F4C:IsA(string.char(71,117,105,79,98,106,101,99,116))or _0x2F4C:IsA(string.char(83,99,114,101,101,110,71,117,105)))then
_0xA7FC(_0x2F4C)
return true
end
end
local _0xF15B={}
for _0x9A4D,_0x2F4C in ipairs(_0x8892:GetDescendants())do
if _0x2F4C:IsA(string.char(71,117,105,79,98,106,101,99,116))or _0x2F4C:IsA(string.char(83,99,114,101,101,110,71,117,105))then
local _0xCEB4=string.lower(_0x2F4C.Name)
for _0x9A4D,kw in ipairs(keywords)do
if string.find(_0xCEB4,kw,1,true)then _0xF15B[#_0xF15B+1]=_0x2F4C:GetFullName()break end
end
end
end
return false
end
FruitShopRun=0
function findFruitShopGui()
local _0x8892=_0xED34.LocalPlayer:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
local _0x35FB=_0x8892 and _0x8892:FindFirstChild(string.char(70,114,117,105,116,83,104,111,112,65,110,100,68,101,97,108,101,114))
local _0x6EB2=_0x35FB and _0x35FB:FindFirstChild(string.char(83,104,111,112))
return _0x35FB,_0x6EB2
end
function showFruitShop()
local _0x35FB,_0x6EB2=findFruitShopGui()
if not _0x6EB2 then return false end
if _0x35FB:IsA(string.char(83,99,114,101,101,110,71,117,105))then _0x35FB.Enabled=true end
if _0x6EB2:IsA(string.char(71,117,105,79,98,106,101,99,116))then _0x6EB2.Visible=true end
return true
end
function findFruitDealerNpc()
for _0x9A4D,_0x880E in ipairs({string.char(66,108,111,120,32,70,114,117,105,116,32,68,101,97,108,101,114),string.char(66,108,111,120,32,70,114,117,105,116,115,32,68,101,97,108,101,114),string.char(70,114,117,105,116,32,68,101,97,108,101,114),string.char(66,108,111,120,32,70,114,117,105,116,32,83,101,108,108,101,114)})do
for _0x9A4D,_0x397C in ipairs({workspace,_0xED34.ReplicatedStorage})do
local _0x0C73=_0x397C:FindFirstChild(string.char(78,80,67,115))
local _0xB319=_0x0C73 and _0x0C73:FindFirstChild(_0x880E)
if _0xB319 then return _0xB319,_0x880E end
end
end
for _0x9A4D,_0x397C in ipairs({workspace,_0xED34.ReplicatedStorage})do
local _0x0C73=_0x397C:FindFirstChild(string.char(78,80,67,115))
for _0x9A4D,_0xB319 in ipairs(_0x0C73 and _0x0C73:GetChildren()or{})do
if string.find(string.lower(_0xB319.Name),string.char(102,114,117,105,116),1,true)then return _0xB319,_0xB319.Name end
end
end
return nil
end
function openFruitShop()
if showFruitShop()then return true end
FruitShopRun+=1
local _0x438B=FruitShopRun
task.spawn(function()
local function _0x0A7F()end
local _0x2B8C,_0x818C=pcall(function()
local _0xB319,_0x880E=findFruitDealerNpc()
if not _0xB319 then
notifyTele(string.char(224,185,132,224,184,161,224,185,136,224,184,158,224,184,154,32,78,80,67,32,224,184,130,224,184,178,224,184,162,224,184,156,224,184,165,224,185,131,224,184,153,224,185,129,224,184,161,224,184,158,224,184,153,224,184,181,224,185,137),string.char(101,114,114,111,114))
return
end
local _0xF7C3=getNpcPosByName(_0x880E)
if not _0xF7C3 then notifyTele(string.char(224,184,171,224,184,178,224,184,149,224,184,179,224,185,129,224,184,171,224,184,153,224,185,136,224,184,135,32,78,80,67,32,224,185,132,224,184,161,224,185,136,224,185,128,224,184,136,224,184,173),string.char(101,114,114,111,114))return end
local function _0x5B74()return _0x438B~=FruitShopRun end
pcall(requestNpcStream,_0xF7C3)
local _0x8F3E=os.clock()
while not _0x5B74()and os.clock()-_0x8F3E<5 do
local _0x6DC6=workspace:FindFirstChild(string.char(78,80,67,115))
_0x6DC6=_0x6DC6 and _0x6DC6:FindFirstChild(_0x880E)or _0xB319
for _0x9A4D,_0xA7B7 in ipairs(_0x6DC6:GetDescendants())do
if _0xA7B7:IsA(string.char(80,114,111,120,105,109,105,116,121,80,114,111,109,112,116))then
pcall(function()
_0xA7B7.MaxActivationDistance=math.huge
_0xA7B7.RequiresLineOfSight=false
_0xA7B7.HoldDuration=0
end)
if fireproximityprompt then pcall(fireproximityprompt,_0xA7B7)end
elseif _0xA7B7:IsA(string.char(67,108,105,99,107,68,101,116,101,99,116,111,114))then
pcall(function()_0xA7B7.MaxActivationDistance=math.huge end)
if fireclickdetector then pcall(fireclickdetector,_0xA7B7,0)end
end
end
if showFruitShop()then
notifyTele(string.char(224,185,128,224,184,155,224,184,180,224,184,148,224,184,171,224,184,153,224,185,137,224,184,178,224,184,149,224,185,136,224,184,178,224,184,135,224,184,139,224,184,183,224,185,137,224,184,173,224,184,156,224,184,165,224,185,129,224,184,165,224,185,137,224,184,167,32,40,224,184,163,224,184,176,224,184,162,224,184,176,224,185,132,224,184,129,224,184,165,41),string.char(115,117,99,99,101,115,115))
return
end
task.wait(0.4)
end
if not _0x5B74()then notifyTele(string.char(224,185,128,224,184,155,224,184,180,224,184,148,32,83,104,111,112,32,224,184,136,224,184,178,224,184,129,224,184,163,224,184,176,224,184,162,224,184,176,224,185,132,224,184,129,224,184,165,224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137,32,40,224,185,128,224,184,129,224,184,161,224,184,173,224,184,178,224,184,136,224,185,128,224,184,138,224,185,135,224,184,129,224,184,163,224,184,176,224,184,162,224,184,176,41),string.char(101,114,114,111,114))end
end)
if not _0x2B8C then warn(string.char(91,67,114,121,115,116,97,108,93,32,111,112,101,110,32,102,114,117,105,116,32,115,104,111,112,32,101,114,114,111,114,58),_0x818C)end
_0x0A7F()
end)
return false
end
_0xED34.FruitTab:Section({Title=string.char(70,114,117,105,116)})
_0xED34.FruitTab:Button({
Title=string.char(79,112,101,110,32,98,108,111,120,32,102,114,117,105,116,32,100,101,97,108,101,114),
Callback=function()openFruitShop()end,
})
_0xED34.FruitTab:Toggle({
Title=string.char(65,117,116,111,32,67,111,108,108,101,99,116,32,70,114,117,105,116),
Default=false,
Flag=string.char(65,117,116,111,67,111,108,108,101,99,116,70,114,117,105,116),
Callback=function(_0xBE4C)_0xED34.Logic.AutoFruit(_0xBE4C)end,
})
_0xED34.AutoChestRun=0
_0xED34.ChestSkip=setmetatable({},{__mode=string.char(107)})
_0xED34.ChestTry=setmetatable({},{__mode=string.char(107)})
_0xED34.lastChestWarn=0
function _0xED34.chestPart(_0x2F4C)
if _0x2F4C:IsA(string.char(66,97,115,101,80,97,114,116))then return _0x2F4C end
if _0x2F4C:IsA(string.char(77,111,100,101,108))then
return _0x2F4C.PrimaryPart or _0x2F4C:FindFirstChild(string.char(82,111,111,116,80,97,114,116))or _0x2F4C:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116),true)
end
return nil
end
_0xED34.findChest=function()
local _0x397C=getCharacterRoot()
if not _0x397C then return nil,0 end
local _0xD984,_0x9FF5={},{}
local function _0x5F68(_0x2F4C)
if not _0xD984[_0x2F4C]and(_0x2F4C:IsA(string.char(66,97,115,101,80,97,114,116))or _0x2F4C:IsA(string.char(77,111,100,101,108)))then
_0xD984[_0x2F4C]=true
_0x9FF5[#_0x9FF5+1]=_0x2F4C
end
end
pcall(function()
for _0x9A4D,_0x2F4C in ipairs(game:GetService(string.char(67,111,108,108,101,99,116,105,111,110,83,101,114,118,105,99,101)):GetTagged(string.char(95,67,104,101,115,116,84,97,103,103,101,100)))do _0x5F68(_0x2F4C)end
end)
local _0xD216=workspace:FindFirstChild(string.char(67,104,101,115,116,77,111,100,101,108,115))
for _0x9A4D,_0xEDDB in ipairs({workspace,_0xD216})do
if _0xEDDB then
for _0x9A4D,_0x2F4C in ipairs(_0xEDDB:GetChildren())do
if string.find(_0x2F4C.Name,string.char(67,104,101,115,116),1,true)then _0x5F68(_0x2F4C)end
end
end
end
local _0x5188,_0xB9B4=nil,math.huge
for _0x9A4D,_0x2F4C in ipairs(_0x9FF5)do
local _0x8794=_0x2F4C.Parent~=nil and not _0x2F4C:GetAttribute(string.char(73,115,68,105,115,97,98,108,101,100))
and not(_0xED34.ChestSkip[_0x2F4C]and _0xED34.ChestSkip[_0x2F4C]>os.clock())
local _0x441D=_0x8794 and _0xED34.chestPart(_0x2F4C)
if _0x441D then
local _0xA7B7=(_0x441D.Position-_0x397C.Position).Magnitude
if _0xA7B7<_0xB9B4 then _0x5188,_0xB9B4=_0x2F4C,_0xA7B7 end
end
end
return _0x5188,#_0x9FF5
end
function _0xED34.collectChest(runId,stopFn)
local _0xBFF7,_0x2089=_0xED34.findChest()
local _0x441D=_0xBFF7 and _0xED34.chestPart(_0xBFF7)
if not _0x441D then return false,_0x2089 end
local function _0x7B36()
return stopFn()or not _0xBFF7.Parent
end
Move.to(CFrame.new(_0x441D.Position+Vector3.new(0,3,0)),_0x7B36)
if zoneContinue(_0x441D.Position)and not _0x7B36()then Move.to(CFrame.new(_0x441D.Position+Vector3.new(0,3,0)),_0x7B36)end
local _0x397C=getCharacterRoot()
if _0x7B36()or not _0x397C then return false,_0x2089 end
if(_0x397C.Position-_0x441D.Position).Magnitude>12 then
_0xED34.ChestTry[_0xBFF7]=(_0xED34.ChestTry[_0xBFF7]or 0)+1
if _0xED34.ChestTry[_0xBFF7]>=3 then _0xED34.ChestSkip[_0xBFF7]=os.clock()+30 _0xED34.ChestTry[_0xBFF7]=nil end
return false,_0x2089
end
Move.snap(_0x441D.CFrame)
if firetouchinterest then
firetouchinterest(_0x397C,_0x441D,0)
task.wait()
firetouchinterest(_0x397C,_0x441D,1)
end
task.wait()
_0xED34.ChestTry[_0xBFF7]=nil
_0xED34.ChestSkip[_0xBFF7]=os.clock()+20
return true,_0x2089
end
_0xED34.Logic.AutoChest=function(_0xBE4C)
AutoChestEnabled=_0xBE4C
_0xED34.AutoChestRun+=1
local _0x438B=_0xED34.AutoChestRun
if not _0xBE4C then
if not isAnyAutomationActive()then Move.stop()end
return
end
task.spawn(function()
local function _0xE254()return not AutoChestEnabled or _0x438B~=_0xED34.AutoChestRun end
local _0x7320=false
while not _0xE254()do
_0x7320=false
local _0x2B8C,_0x818C=pcall(function()
if FactoryBusy or HopFruitEnabled or RaidEnabled or TeleportActive or _0xED34.FarmEnabled or _0xED34.BossFarmEnabled or _0xED34.AutoSecondSeaEnabled or AutoThirdSeaEnabled then return end
if AutoFruitEnabled and _0xED34.findWorldFruit({},0)then return end
local _0xC04B,_0x2089=_0xED34.collectChest(_0x438B,_0xE254)
_0x7320=_0xC04B
if not _0xC04B and not _0xE254()then
if _0x2089==0 and os.clock()-_0xED34.lastChestWarn>15 then
_0xED34.lastChestWarn=os.clock()
end
if not _0xED34.findChest()then _0xED34.stopFruitFly()end
end
end)
if not _0x2B8C then end
if _0x7320 then task.wait()else task.wait(0.3)end
end
end)
end
ItemsTab:Section({Title=string.char(65,117,116,111,32,66,117,121)})
do
local function _0x5092(_0x6742,flag,_0x50ED,action)
local _0x438B=0
ItemsTab:Toggle({Title=_0x6742,Default=false,Flag=flag,Callback=function(_0xBE4C)
_0x438B+=1
local _0xDCF1=_0x438B
if not _0xBE4C then return end
task.spawn(function()
while _0xDCF1==_0x438B do
local _0x2B8C,_0x818C=pcall(action)
if not _0x2B8C then end
task.wait(_0x50ED)
end
end)
end})
end
_0x5092(string.char(65,117,116,111,32,66,117,121,32,72,97,107,105,32,67,111,108,111,114),string.char(65,117,116,111,72,97,107,105,67,111,108,111,114),10,function()
local _0xC4FB,_0x31D2=invoke(5,string.char(67,111,108,111,114,115,68,101,97,108,101,114),string.char(49))
if not _0xC4FB or not _0x31D2 then return end
local _0x2B8C,_0xB59A=invoke(5,string.char(67,111,108,111,114,115,68,101,97,108,101,114),string.char(50))
end)
_0x5092(string.char(65,117,116,111,32,82,97,110,100,111,109,32,66,111,110,101),string.char(65,117,116,111,82,97,110,100,111,109,66,111,110,101),1,function()
local _0x2B8C,_0x2DBB=invoke(5,string.char(66,111,110,101,115),string.char(67,104,101,99,107))
if _0x2B8C and tonumber(_0x2DBB)and tonumber(_0x2DBB)<50 then return end
local _0xA0AC,_0xB59A=invoke(5,string.char(66,111,110,101,115),string.char(66,117,121),1,1)
end)
end
ItemsTab:Section({Title=string.char(67,104,101,115,116)})
ItemsTab:Toggle({
Title=string.char(65,117,116,111,32,67,111,108,108,101,99,116,32,67,104,101,115,116),
Default=false,
Flag=string.char(65,117,116,111,67,111,108,108,101,99,116,67,104,101,115,116),
Callback=function(_0xBE4C)_0xED34.Logic.AutoChest(_0xBE4C)end,
})
HopFruitEnabled=false
HopFruitRun=0
_0xED34.Logic.HopFruit=function(_0xBE4C)
HopFruitEnabled=_0xBE4C
HopFruitRun+=1
local _0x438B=HopFruitRun
if not _0xBE4C then
if not isAnyAutomationActive()then Move.stop()end
return
end
task.spawn(function()
local function _0xE254()return not HopFruitEnabled or _0x438B~=HopFruitRun end
local _0x1A61
task.wait(8)while not _0xE254()do
local _0x2B8C,_0x818C=pcall(function()
if FactoryBusy or RaidEnabled or TeleportActive or _0xED34.FarmEnabled or _0xED34.BossFarmEnabled or _0xED34.AutoSecondSeaEnabled or AutoThirdSeaEnabled then return end
_0x1A61=_0x1A61 or fruitPrices()
if _0xED34.findWorldFruit(_0x1A61 or {},0)then
collectWorldFruit(_0x1A61 or {},_0x438B,_0xE254,0)
return
end
for _0x9A4D,_0x5F2B in ipairs(backpackFruits())do StoreTried[_0x5F2B]=nil end
storeFruits({},function()return true end)
task.wait(2)
if #backpackFruits()>0 then
logOnly({Title=string.char(72,111,112,32,70,114,117,105,116),Content=string.char(224,184,162,224,184,177,224,184,135,224,184,161,224,184,181,224,184,156,224,184,165,224,185,131,224,184,153,224,184,129,224,184,163,224,184,176,224,185,128,224,184,155,224,185,139,224,184,178,224,184,151,224,184,181,224,185,136,224,185,128,224,184,129,224,185,135,224,184,154,224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137,32,224,184,136,224,184,182,224,184,135,224,185,132,224,184,161,224,185,136,224,184,162,224,185,137,224,184,178,224,184,162,224,185,128,224,184,139,224,184,180,224,184,163,224,185,140,224,184,159)})
task.wait(10)
return
end
if not _0xE254()and not _0xED34.findWorldFruit(_0x1A61 or {},0)then
hopServer()
task.wait(10)
end
end)
if not _0x2B8C then end
task.wait(1)
end
end)
end
_0xED34.FruitTab:Toggle({
Title=string.char(72,111,112,32,67,111,108,108,101,99,116,32,70,114,117,105,116),
Default=false,
Flag=string.char(72,111,112,67,111,108,108,101,99,116,70,114,117,105,116),
Callback=function(_0xBE4C)_0xED34.Logic.HopFruit(_0xBE4C)end,
})
do
local _0xDEB9,_0x6F8F=false,false
local _0xDE0A={}
local _0xD984=setmetatable({},{__mode=string.char(107)})
local _0x5BB0={}
getgenv().FruitEspToken=_0x5BB0
local function _0xF685(_0x2F4C)
if _0xDE0A[_0x2F4C]then _0xDE0A[_0x2F4C]:Destroy()_0xDE0A[_0x2F4C]=nil end
end
local function _0x19D7(_0x0BE3)
local _0x489B=Instance.new(string.char(66,105,108,108,98,111,97,114,100,71,117,105))
_0x489B.Name=string.char(70,114,117,105,116,69,115,112)_0x489B.AlwaysOnTop=true
_0x489B.Size=UDim2.fromOffset(200,36)
_0x489B.StudsOffset=Vector3.new(0,3,0)
local _0xE08B=Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xE08B.BackgroundTransparency=1
_0xE08B.Size=UDim2.fromScale(1,1)
_0xE08B.Font=Enum.Font.GothamBold
_0xE08B.TextSize=14
_0xE08B.TextColor3=Color3.fromRGB(255,220,80)
_0xE08B.TextStrokeTransparency=0
_0xE08B.Parent=_0x489B
_0x489B.Parent=_0x0BE3
return _0x489B
end
local function _0xCF1C()
local _0x397C=getCharacterRoot()
local _0xC4FB={}
for _0x9A4D,_0x2F4C in ipairs(workspace:GetChildren())do
if (_0x2F4C:IsA(string.char(84,111,111,108))or _0x2F4C:IsA(string.char(77,111,100,101,108)))and string.find(_0x2F4C.Name,string.char(70,114,117,105,116),1,true)then
local _0x0BE3=_0x2F4C:FindFirstChild(string.char(72,97,110,100,108,101))
if _0x0BE3 and _0x0BE3:IsA(string.char(66,97,115,101,80,97,114,116))then
_0xC4FB[_0x2F4C]=true
local _0x174F=_0x397C and math.floor((_0x0BE3.Position-_0x397C.Position).Magnitude)
local _0x42E7=_0x2F4C.Name..(_0x174F and (string.char(10)..dist..string.char(32,115,116,117,100,115))or"")
if _0xDEB9 then
if not _0xDE0A[_0x2F4C]or _0xDE0A[_0x2F4C].Parent~=_0x0BE3 then
_0xF685(_0x2F4C)
_0xDE0A[_0x2F4C]=_0x19D7(_0x0BE3)
end
_0xDE0A[_0x2F4C].TextLabel.Text=_0x42E7
end
if _0x6F8F and not _0xD984[_0x2F4C]then
local _0x2B8C=Notify(string.char(224,184,158,224,184,154,224,184,156,224,184,165,224,185,132,224,184,161,224,185,137),_0x2F4C.Name..(_0x174F and (string.char(32,40)..dist..string.char(32,115,116,117,100,115,41))or""),8)
if _0x2B8C then _0xD984[_0x2F4C]=true end
end
end
end
end
for _0x2F4C in pairs(_0xDE0A)do
if not _0xDEB9 or not _0xC4FB[_0x2F4C]then _0xF685(_0x2F4C)end
end
end
task.spawn(function()
while getgenv().FruitEspToken==_0x5BB0 do
if _0xDEB9 or _0x6F8F or next(_0xDE0A)then pcall(_0xCF1C)end
task.wait(0.5)
end
for _0x2F4C in pairs(_0xDE0A)do _0xF685(_0x2F4C)end
end)
_0xED34.FruitTab:Toggle({
Title=string.char(69,83,80,32,70,114,117,105,116),
Default=false,
Flag=string.char(70,114,117,105,116,69,115,112),
Callback=function(_0xBE4C)_0xDEB9=_0xBE4C end,
})
_0xED34.FruitTab:Toggle({
Title=string.char(70,114,117,105,116,32,83,112,97,119,110,32,78,111,116,105,102,121),
Default=false,
Flag=string.char(70,114,117,105,116,78,111,116,105,102,121),
Callback=function(_0xBE4C)
_0x6F8F=_0xBE4C
if not _0xBE4C then table.clear(_0xD984)end
end,
})
end
AutoStoreEnabled=false
AutoStoreRun=0
_0xED34.Logic.AutoStore=function(_0xBE4C)
AutoStoreEnabled=_0xBE4C
AutoStoreRun+=1
local _0x438B=AutoStoreRun
if not _0xBE4C then return end
task.spawn(function()
while AutoStoreEnabled and _0x438B==AutoStoreRun do
local _0x2B8C,_0x818C=pcall(function()
if not AutoThirdSeaEnabled then storeFruits({},function()return true end)end
end)
if not _0x2B8C then end
task.wait(1)
end
end)
end
AutoRandomEnabled,AutoRandomRun=false,0
_0xED34.Logic.AutoRandomFruit=function(_0xBE4C)
AutoRandomEnabled=_0xBE4C
AutoRandomRun+=1
local _0x438B=AutoRandomRun
if not _0xBE4C then return end
task.spawn(function()
while AutoRandomEnabled and _0x438B==AutoRandomRun do
local _0x2B8C,_0x818C=pcall(function()
local _0xBE18=_0xED34.Net:FindFirstChild(string.char(82,70,47,71,97,99,104,97,78,101,116,119,111,114,107,82,70))
if not _0xBE18 then
task.wait(15)
return
end
local _0xA0AC,_0xB59A=callTimeout(8,function()
return _0xBE18:InvokeServer({Context=string.char(80,117,114,99,104,97,115,101),BoxName=string.char(90,105,111,108,101,115,71,97,99,104,97)})
end)
end)
if not _0x2B8C then end
for _0x9A4D=1,30 do
if not(AutoRandomEnabled and _0x438B==AutoRandomRun)then break end
task.wait(1)
end
end
end)
end
_0xED34.FruitTab:Toggle({
Title=string.char(65,117,116,111,32,114,97,110,100,111,109,32,102,114,117,105,116),
Default=false,
Flag=string.char(65,117,116,111,82,97,110,100,111,109,70,114,117,105,116),
Callback=function(_0xBE4C)fire(string.char(65,117,116,111,82,97,110,100,111,109,70,114,117,105,116),_0xBE4C)end,
})
_0xED34.FruitTab:Toggle({
Title=string.char(65,117,116,111,32,83,116,111,114,101),
Default=false,
Flag=string.char(65,117,116,111,83,116,111,114,101,70,114,117,105,116),
Callback=function(_0xBE4C)_0xED34.Logic.AutoStore(_0xBE4C)end,
})
SnipeSelected={}
AutoSnipeEnabled=false
AutoSnipeRun=0
function snipeFruitNames()
local _0x9FF5={}
for _0x9A4D,_0x7113 in ipairs(FruitFallback)do _0x9FF5[#_0x9FF5+1]=_0x7113[1] end
return _0x9FF5
end
function isSnipeTarget(_0x880E)
for display in pairs(SnipeSelected)do
local _0x8BB9={display}
for _0x9A4D,a in ipairs(FruitAlias[display]or {})do _0x8BB9[#_0x8BB9+1]=a end
for _0x9A4D,k in ipairs(_0x8BB9)do
if string.sub(_0x880E,1,#k+1)==k..string.char(45)or string.find(_0x880E,string.char(58,32)..k,1,true)then return true end
end
end
return false
end
_0xED34.Logic.AutoSnipe=function(_0xBE4C)
AutoSnipeEnabled=_0xBE4C
AutoSnipeRun+=1
local _0x438B=AutoSnipeRun
if not _0xBE4C then return end
task.spawn(function()
local function _0x46B6()return AutoSnipeEnabled and _0x438B==AutoSnipeRun end
while _0x46B6()do
local _0xFDEC=false
local _0x2B8C,_0x818C=pcall(function()
local _0x7220=getFruitList()
if not _0x7220 or not _0x46B6()then return end
for _0x9A4D,_0x7113 in pairs(_0x7220)do
if type(_0x7113)==string.char(116,97,98,108,101)and _0x7113.OnSale and _0x7113.Name and isSnipeTarget(_0x7113.Name)then
local _0x64FF,_0xB59A=invoke(5,string.char(80,117,114,99,104,97,115,101,82,97,119,70,114,117,105,116),_0x7113.Name)
if _0x64FF and _0xB59A~=false and _0xB59A~=nil then
_0xFDEC=true
logOnly({Title=string.char(65,117,116,111,32,83,110,105,112,101),Content=string.char(224,184,170,224,185,136,224,184,135,224,184,132,224,184,179,224,184,170,224,184,177,224,185,136,224,184,135,224,184,139,224,184,183,224,185,137,224,184,173,32)..f.Name..string.char(32,224,185,129,224,184,165,224,185,137,224,184,167,32,224,184,171,224,184,162,224,184,184,224,184,148,32,115,110,105,112,101,32,40,224,184,155,224,184,180,224,184,148,224,185,129,224,184,165,224,185,137,224,184,167,224,185,128,224,184,155,224,184,180,224,184,148,224,185,131,224,184,171,224,184,161,224,185,136,224,184,150,224,185,137,224,184,178,224,184,136,224,184,176,224,184,139,224,184,183,224,185,137,224,184,173,224,184,173,224,184,181,224,184,129,41),Duration=8})
return
end
end
end
end)
if not _0x2B8C then end
if _0xFDEC then
AutoSnipeEnabled=false
break
end
local _0xACEF=os.clock()
while _0x46B6()and os.clock()-_0xACEF<30 do task.wait(0.5)end
end
end)
end
_0xED34.FruitTab:Section({Title=string.char(83,110,105,112,101)})
_0xED34.FruitTab:Dropdown({
Title=string.char(83,101,108,101,99,116,32,83,110,105,112,101),
Values=snipeFruitNames(),
Value={},
Multi=true,
Flag=string.char(83,110,105,112,101,70,114,117,105,116),
Callback=function(_0xBE4C)
SnipeSelected={}
for _0x9A4D,_0x880E in ipairs(normalizeMultiSelection(_0xBE4C))do SnipeSelected[_0x880E]=true end
end,
})
_0xED34.FruitTab:Toggle({
Title=string.char(65,117,116,111,32,83,110,105,112,101),
Default=false,
Flag=string.char(65,117,116,111,83,110,105,112,101,70,114,117,105,116),
Callback=function(_0xBE4C)_0xED34.Logic.AutoSnipe(_0xBE4C)end,
})
for _0x880E,a in pairs(_0xED34.Pending)do
local _0x3148=_0xED34.Logic[_0x880E]
if _0x3148 then pcall(_0x3148,table.unpack(a,1,a.n))end
end
table.clear(_0xED34.Pending)
_0xED34.Stopped=false
function StopAll()
if _0xED34.Stopped then return end
_0xED34.Stopped=true
AutoFruitEnabled=false
HopFruitEnabled=false
AutoFactoryEnabled,FactoryBusy,FactoryActive=false,false,false
table.clear(StyleWant)
table.clear(SwordWant)
BoltPending=false
_0xED34.env.CrystalStyleLoop=(_0xED34.env.CrystalStyleLoop or 0)+1
AutoFactoryRun+=1
MasteryEnabled=false
RaidBuyEnabled,KillAuraEnabled,RaidEnabled=false,false,false
AutoStoreEnabled=false
AutoSnipeEnabled=false
_0xED34.FarmEnabled=false
_0xED34.FarmRun+=1
_0xED34.BossFarmEnabled=false
_0xED34.BossRun+=1
TeleportActive=false
TeleportRun=(TeleportRun or 0)+1
_0xED34.AutoSecondSeaEnabled=false
_0xED34.AutoSecondSeaRun+=1
AutoThirdSeaEnabled=false
AutoThirdSeaRun+=1
_0xED34.AutoStatsEnabled=false
_0xED34.AutoStatsRun+=1
_0xED34.AutoHakiEnabled=false
_0xED34.AutoHakiRun+=1
_0xED34.BringMobEnabled=false
_0xED34.SecondSeaBusyKey=false
_0xED34.AttackTarget=nil
_0xED34.NameM=nil
_0xED34.PosMon=nil
clearPullState()
_0xED34.env.CrystalAttackLoop=(_0xED34.env.CrystalAttackLoop or 0)+1
_0xED34.env.CrystalBringLoop=(_0xED34.env.CrystalBringLoop or 0)+1
_0xED34.env.CrystalStatusLoop=(_0xED34.env.CrystalStatusLoop or 0)+1
_0xED34.env.CrystalSimLoop=(_0xED34.env.CrystalSimLoop or 0)+1
for _0x9A4D,_0x09D5 in ipairs({string.char(67,114,121,115,116,97,108,77,111,98,72,111,108,100),string.char(67,114,121,115,116,97,108,77,111,98,78,111,99,108,105,112),string.char(67,114,121,115,116,97,108,79,119,110,67,111,110,110),string.char(67,114,121,115,116,97,108,83,105,116,67,111,110,110),string.char(67,114,121,115,116,97,108,70,111,108,108,111,119,67,111,110,110),string.char(67,114,121,115,116,97,108,90,111,110,101,67,111,110,110)})do
if _0xED34.env[_0x09D5]then _0xED34.env[_0x09D5]:Disconnect()_0xED34.env[_0x09D5]=nil end
end
for _0x9A4D,_0xF116 in ipairs(_0xED34.env.CrystalSpawnConns or{})do pcall(function()_0xF116:Disconnect()end)end
if _0xED34.env.CrystalSimConn then _0xED34.env.CrystalSimConn:Disconnect()end
if _0xED34.AntiAfkConn then _0xED34.AntiAfkConn:Disconnect()_0xED34.AntiAfkConn=nil end
if _0xED34.env.CrystalFlyUiConn then _0xED34.env.CrystalFlyUiConn:Disconnect()_0xED34.env.CrystalFlyUiConn=nil end
pcall(setFlyHighlight,false)
pcall(Move.stop)
pcall(setNoclip,false)
pcall(setDisableFx,false)
pcall(function()
local _0xE9F8=guiParents()[1]:FindFirstChild(string.char(67,114,121,115,116,97,108,75,97,105,116,117,110,83,112,108,97,115,104))
if _0xE9F8 then _0xE9F8:Destroy()end
end)
if _0xED34.CharAddedConn then _0xED34.CharAddedConn:Disconnect()end
if _0xED34.PartAddedConn then
_0xED34.PartAddedConn:Disconnect()
_0xED34.PartAddedConn=nil
end
end
pcall(function()
local _0x0A1C=_0xED34.Window.Destroy
if type(_0x0A1C)==string.char(102,117,110,99,116,105,111,110)then
_0xED34.Window.Destroy=function(self,...)
StopAll()
return _0x0A1C(self,...)
end
end
end)
_0xED34.env.CrystalHubCleanup=function()
StopAll()
pcall(function()_0xED34.Window:Destroy()end)
end
function watchGui(_0xE9F8)
_0xE9F8.Destroying:Connect(StopAll)
_0xE9F8.AncestryChanged:Connect(function(_0x9A4D,newParent)
if newParent==nil then StopAll()end
end)
end
task.spawn(function()
local _0x5188,_0xB016,_0x2551=nil,0,nil
for _0x9A4D=1,24 do
task.wait(0.5)
if _0xED34.Stopped then return end
for _0x9A4D,_0xECBC in ipairs(guiParents())do
local _0x2B8C,_0xC6F7=pcall(function()return _0xECBC:GetChildren()end)
if _0x2B8C then
for _0x9A4D,_0xE9F8 in ipairs(_0xC6F7)do
if _0xE9F8:IsA(string.char(83,99,114,101,101,110,71,117,105))and not _0xED34.GuiBefore[_0xE9F8] then
pcall(function()
local _0x1474=_0xE9F8:GetDescendants()
local _0x1830=false
for _0x9A4D,_0xA7B7 in ipairs(_0x1474)do
if _0xA7B7:IsA(string.char(84,101,120,116,76,97,98,101,108))and string.find(_0xA7B7.Text,string.char(67,114,121,115,116,97,108,32,72,117,98),1,true)then
_0x1830=true
break
end
end
if _0x1830 and #_0x1474>_0xB016 then
_0x5188,_0xB016=_0xE9F8,#_0x1474
_0x2551=_0x2551 or os.clock()
end
end)
end
end
end
end
if _0x2551 and os.clock()- _0x2551>=2 then break end
end
if _0x5188 then
watchGui(_0x5188)
else
end
end)
_0xED34.Window:SelectTab(3)
task.delay(3,function()
if not HakiTouched then fire(string.char(65,117,116,111,72,97,107,105),true)end
end)
do
local _0x438B=(_0xED34.env.CrystalSwordLoop or 0)+1
_0xED34.env.CrystalSwordLoop=_0x438B
local _0xD3FD,_0x8F4A={},-math.huge
local function _0xD97D(_0x880E)
for _0x9A4D,box in ipairs({_0xED34.LocalPlayer.Character,_0xED34.LocalPlayer:FindFirstChild(string.char(66,97,99,107,112,97,99,107))})do
if box and box:FindFirstChild(_0x880E)then return true end
end
if os.clock()-_0x8F4A>=15 then
_0x8F4A=os.clock()
local _0x2B8C,_0xC12C=invoke(5,string.char(103,101,116,73,110,118,101,110,116,111,114,121))
if _0x2B8C and type(_0xC12C)==string.char(116,97,98,108,101)then
table.clear(_0xD3FD)
for _0x9A4D,_0x3025 in pairs(_0xC12C)do
if type(_0x3025)==string.char(116,97,98,108,101)and _0x3025.Name then _0xD3FD[_0x3025.Name]=_0x3025 end
end
end
end
return _0xD3FD[_0x880E]~=nil
end
local function _0xCAEB(_0x4B78)
for _0x9A4D,_0x0C73 in ipairs({workspace:FindFirstChild(string.char(69,110,101,109,105,101,115)),_0xED34.ReplicatedStorage})do
for _0x9A4D,_0x4312 in ipairs(_0x0C73 and _0x0C73:GetChildren()or{})do
for _0x9A4D,_0xD106 in ipairs(_0x4B78)do
if _0x4312:IsA(string.char(77,111,100,101,108))and sameMobName(_0x4312.Name,_0xD106)and isAlive(_0x4312)and getHitPart(_0x4312)then return _0x4312 end
end
end
end
return nil
end
local _0xC1A1
local function _0xC07B(on)
if on then
if not _0xC1A1 then _0xC1A1=_0xED34.SelectedToolTip end
_0xED34.SelectedToolTip=string.char(83,119,111,114,100)elseif _0xC1A1 then
_0xED34.SelectedToolTip,_0xC1A1=_0xC1A1,nil
end
end
local function _0x7A08()
_0xC07B(false)
if not SwordActive then return end
SwordActive=false
_0xED34.AttackTarget=nil
if not isAnyAutomationActive()then Move.stop()end
end
local _0x6E2B,_0xA35B,_0x9A4D,_0xDA13,_0xA419=-math.huge,-math.huge,-math.huge,-math.huge,-math.huge
local _0x858E=0
local _0xD747={string.char(68,105,97,98,108,111),string.char(68,101,97,110,100,114,101),string.char(85,114,98,97,110)}
local function _0xAA7D(...)
local _0xD58C=workspace:FindFirstChild(string.char(77,97,112))
for _0x9A4D,_0xD106 in ipairs({...})do
_0xD58C=_0xD58C and _0xD58C:FindFirstChild(_0xD106)
end
return _0xD58C
end
local _0x9048,_0x971B=os.clock(),-math.huge
local _0x77E8={}
local function _0x579E(_0x880E,_0x42E7)
local _0x8E35=_0x77E8[_0x880E]
if _0x8E35 and _0x8E35.text==_0x42E7 and os.clock()-_0x8E35.at<120 then return end
_0x77E8[_0x880E]={_0x42E7=_0x42E7,at=os.clock()}
Notify(_0x880E,_0x42E7,5)
end
local _0x7128={[string.char(67,111,111,107,105,101,32,67,114,97,102,116,101,114)]=true,[string.char(67,97,107,101,32,71,117,97,114,100)]=true,[string.char(66,97,107,105,110,103,32,83,116,97,102,102)]=true,[string.char(72,101,97,100,32,66,97,107,101,114)]=true}
local _0x20D5=-math.huge
local function _0xB8AD(_0x5FA3,_0xE08B)
local _0x397C=getCharacterRoot()
if not _0x397C then return end
local function _0xE254()
return _0xED34.env.CrystalSwordLoop~=_0x438B or not SwordWant[_0x5FA3]
end
local _0x0352,_0x5188=nil,math.huge
local _0x0C73=workspace:FindFirstChild(string.char(69,110,101,109,105,101,115))
for _0x9A4D,_0x4312 in ipairs(_0x0C73 and _0x0C73:GetChildren()or{})do
local _0x441D=_0x7128[cleanMobName(_0x4312.Name)]and isAlive(_0x4312)and getHitPart(_0x4312)
if _0x441D then
local _0xA7B7=(_0x441D.Position-_0x397C.Position).Magnitude
if _0xA7B7<_0x5188 then _0x0352,_0x5188=_0x4312,_0xA7B7 end
end
end
SwordActive=true
_0x579E(_0x5FA3,_0xE08B)
if not _0x0352 then
_0xED34.AttackTarget=nil
local _0x1AD3=getPatrolPos(string.char(67,111,111,107,105,101,32,67,114,97,102,116,101,114))
Move.to(CFrame.new(_0x1AD3 or Vector3.new(-2021.32,57.8,-12028.73)),_0xE254)
return
end
local _0xC8BB=getHitPart(_0x0352).Position+farmOffset()
_0xED34.AttackTarget=_0x0352
Combat.approach(CFrame.new(_0xC8BB),6,function()return _0xE254()or not isAlive(_0x0352)end)
if _0xE254()or not isAlive(_0x0352)then return end
equipWeapon(_0x0352)
local _0xF7DA={}
for _0x9A4D,_0x5F2B in ipairs(collectTargets(nil,true)or{})do
if _0x7128[cleanMobName(_0x5F2B.mob.Name)]then _0xF7DA[#_0xF7DA+1]=_0x5F2B end
end
if #_0xF7DA>0 then swing(_0xF7DA)end
end
local _0xF860,_0x852D,_0x926D=1,nil,-math.huge
local function _0xBD1D(_0x441D)
local _0x397C=getCharacterRoot()
if not _0x397C then return end
Move.snap(_0x441D.CFrame)
if firetouchinterest then
firetouchinterest(_0x397C,_0x441D,0)
task.wait()
firetouchinterest(_0x397C,_0x441D,1)
end
end
local function _0x4DDA(_0xF7C3,_0xE254)
SwordActive=true
_0xED34.AttackTarget=nil
Move.to(CFrame.new(_0xF7C3),_0xE254)
local _0x397C=getCharacterRoot()
return not _0xE254()and _0x397C and(_0x397C.Position-_0xF7C3).Magnitude<=10
end
local function _0xB5E3(_0x880E)
local _0x1FCC,_0x2DAF=_0xED34.LocalPlayer.Character,_0xED34.LocalPlayer:FindFirstChild(string.char(66,97,99,107,112,97,99,107))
return _0x1FCC and _0x1FCC:FindFirstChild(_0x880E)or _0x2DAF and _0x2DAF:FindFirstChild(_0x880E)
end
local _0x8BA5={[string.char(79,121,115,116,101,114)]=string.char(83,110,111,119,32,87,104,105,116,101),[string.char(72,111,116,32,112,105,110,107)]=string.char(87,105,110,116,101,114,32,83,107,121),[string.char(82,101,97,108,108,121,32,114,101,100)]=string.char(80,117,114,101,32,82,101,100)}
local _0xF2AE={}
local function _0x7CD8(_0x245F,_0xE254)
local _0x2206=_0xAA7D(string.char(66,111,97,116,32,67,97,115,116,108,101),string.char(83,117,109,109,111,110,101,114),string.char(67,105,114,99,108,101))
local _0xE98A=_0xAA7D(string.char(66,111,97,116,32,67,97,115,116,108,101),string.char(83,117,109,109,111,110,101,114),string.char(68,101,116,101,99,116,105,111,110))
if not _0x2206 or not _0xE98A then
_0x579E(string.char(84,117,115,104,105,116,97),string.char(224,184,171,224,184,178,224,185,129,224,184,151,224,185,136,224,184,153,224,185,128,224,184,163,224,184,181,224,184,162,224,184,129,32,114,105,112,95,105,110,100,114,97,32,224,185,132,224,184,161,224,185,136,224,185,128,224,184,136,224,184,173))
local _0xD8E0=_0xAA7D(string.char(66,111,97,116,32,67,97,115,116,108,101))
if _0xD8E0 then _0x4DDA(_0xD8E0:GetPivot().Position,_0xE254)end
return
end
for _0x9A4D,button in ipairs(_0x2206:GetChildren())do
local _0x425F=button:IsA(string.char(66,97,115,101,80,97,114,116))and _0x8BA5[button.BrickColor.Name]
local _0x02BD=_0x425F and button:FindFirstChild(string.char(80,97,114,116))
if _0x02BD and _0x02BD.BrickColor.Name~=string.char(76,105,109,101,32,103,114,101,101,110)then
if (_0xF2AE[_0x425F]or 0)>=3 then
_0x579E(string.char(84,117,115,104,105,116,97),string.char(224,184,129,224,184,148,224,184,155,224,184,184,224,185,136,224,184,161,224,184,170,224,184,181,32)..color..string.char(32,224,185,132,224,184,161,224,185,136,224,184,149,224,184,180,224,184,148,32,40,224,184,173,224,184,178,224,184,136,224,184,162,224,184,177,224,184,135,224,185,132,224,184,161,224,185,136,224,184,161,224,184,181,224,184,170,224,184,181,224,184,153,224,184,181,224,185,137,41))
if os.clock()-(_0xF2AE.at or 0)>=60 then table.clear(_0xF2AE)end
return
end
_0x579E(string.char(84,117,115,104,105,116,97),string.char(224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,184,129,224,184,148,224,184,155,224,184,184,224,185,136,224,184,161,224,184,170,224,184,181,32)..color)
invoke(5,string.char(97,99,116,105,118,97,116,101,67,111,108,111,114),_0x425F)
if _0x4DDA(button.Position,_0xE254)then
_0xBD1D(button)
task.wait(1)
_0xF2AE[_0x425F]=(_0xF2AE[_0x425F]or 0)+1
_0xF2AE.at=os.clock()
end
return
end
end
_0x579E(string.char(84,117,115,104,105,116,97),string.char(224,184,167,224,184,178,224,184,135,32,71,111,100,39,115,32,67,104,97,108,105,99,101,32,224,185,128,224,184,163,224,184,181,224,184,162,224,184,129,32,114,105,112,95,105,110,100,114,97))
local _0x3201=getHumanoid()
if _0x3201 then Equip.tool(_0x245F)end
if _0x4DDA(_0xE98A.Position,_0xE254)then _0xBD1D(_0xE98A)task.wait(2)end
end
local _0x3C02=0
local function _0xF4D2(_0x9B26,_0xE254)
local _0x397C=getCharacterRoot()
if not _0x397C then return end
local _0x0C73=workspace:FindFirstChild(string.char(69,110,101,109,105,101,115))
for _0x9A4D,_0x4312 in ipairs(_0x0C73 and _0x0C73:GetChildren()or{})do
local _0x441D=string.find(_0x4312.Name,string.char(71,104,111,115,116),1,true)and isAlive(_0x4312)and getHitPart(_0x4312)
if _0x441D and(_0x441D.Position-_0x9B26.Position).Magnitude<=300 then
_0x579E(string.char(84,117,115,104,105,116,97),string.char(224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,185,128,224,184,132,224,184,165,224,184,181,224,184,162,224,184,163,224,185,140,224,184,156,224,184,181))
SwordActive=true
_0xED34.AttackTarget=_0x4312
local _0xC8BB=_0x441D.Position+farmOffset()
Combat.approach(CFrame.new(_0xC8BB),6,function()return _0xE254()or not isAlive(_0x4312)end)
if _0xE254()or not isAlive(_0x4312)then return end
equipWeapon(_0x4312)
Combat.strike(_0x4312)
return
end
end
if not _0x4DDA(_0x9B26.Position,_0xE254)then return end
_0xBD1D(_0x9B26)
task.wait(2)
if _0xB5E3(string.char(72,111,108,121,32,84,111,114,99,104))then _0x3C02=0 return end
_0x3C02+=1
if _0x3C02<2 then return end
_0x579E(string.char(84,117,115,104,105,116,97),string.char(224,184,155,224,184,163,224,184,176,224,184,149,224,184,185,224,184,162,224,184,177,224,184,135,224,184,155,224,184,180,224,184,148,32,224,184,129,224,184,148,224,184,170,224,184,129,224,184,180,224,184,165,224,184,158,224,184,177,224,184,135,224,184,129,224,184,179,224,185,129,224,184,158,224,184,135,224,185,128,224,184,173,224,184,135))
_0x397C=getCharacterRoot()
if not _0x397C then return end
Equip.byTooltip(_0xED34.SelectedToolTip)
Move.snap(CFrame.lookAt(_0x9B26.Position+_0x9B26.CFrame.LookVector*15,_0x9B26.Position))
task.wait(5)
endlocal function _0x3D2B(_0xE254)
if os.clock()-_0x926D>=5 then
_0x926D=os.clock()
local _0x2B8C,_0xB59A=invoke(5,string.char(84,117,115,104,105,116,97,80,114,111,103,114,101,115,115))
_0x852D=_0x2B8C and type(_0xB59A)==string.char(116,97,98,108,101)and _0xB59A or nil
end
if _0x852D and _0x852D.OpenedDoor then returnstring.char(102,105,103,104,116)end
local _0x1FCC,_0x2DAF,_0x3201=_0xED34.LocalPlayer.Character,_0xED34.LocalPlayer:FindFirstChild(string.char(66,97,99,107,112,97,99,107)),getHumanoid()
local _0xD4CC=_0x1FCC and _0x1FCC:FindFirstChild(string.char(72,111,108,121,32,84,111,114,99,104))or _0x2DAF and _0x2DAF:FindFirstChild(string.char(72,111,108,121,32,84,111,114,99,104))
if _0xD4CC and _0x3201 then
local _0x0C73=_0xAA7D(string.char(84,117,114,116,108,101),string.char(81,117,101,115,116,84,111,114,99,104,101,115))
local _0x7318=_0x0C73 and _0x0C73:FindFirstChild(string.char(84,111,114,99,104)..torchNext)
if not _0x7318 then
_0x579E(string.char(84,117,115,104,105,116,97),string.char(224,184,171,224,184,178,224,184,132,224,184,154,224,185,128,224,184,158,224,184,165,224,184,180,224,184,135,224,184,136,224,184,184,224,184,148,224,184,151,224,184,181,224,185,136,32)..torchNext..string.char(32,224,185,132,224,184,161,224,185,136,224,185,128,224,184,136,224,184,173))
returnstring.char(98,117,115,121)end
_0x579E(string.char(84,117,115,104,105,116,97),string.char(224,184,136,224,184,184,224,184,148,224,184,132,224,184,154,224,185,128,224,184,158,224,184,165,224,184,180,224,184,135,32)..torchNext..string.char(47,53))
Equip.tool(_0xD4CC)
local _0x441D=_0x7318:IsA(string.char(66,97,115,101,80,97,114,116))and _0x7318 or _0x7318:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116),true)
if _0x441D and _0x4DDA(_0x441D.Position,_0xE254)then
_0xBD1D(_0x441D)
task.wait(1)
_0xF860=_0xF860%5+1
_0x926D=-math.huge
end
returnstring.char(98,117,115,121)end
_0xF860=1
local _0x268C=workspace:FindFirstChild(string.char(69,110,101,109,105,101,115))
local _0x83A8=false
for _0x9A4D,_0x0C73 in ipairs({_0x268C,_0xED34.ReplicatedStorage})do
for _0x9A4D,_0x4312 in ipairs(_0x0C73 and _0x0C73:GetChildren()or{})do
if _0x4312:IsA(string.char(77,111,100,101,108))and string.find(_0x4312.Name,string.char(114,105,112,95,105,110,100,114,97),1,true)and isAlive(_0x4312)then _0x83A8=true end
end
end
if _0x83A8 then
local _0x9B26=_0xAA7D(string.char(87,97,116,101,114,102,97,108,108),string.char(83,101,99,114,101,116,82,111,111,109),string.char(82,111,111,109),string.char(68,111,111,114),string.char(68,111,111,114),string.char(72,105,116,98,111,120))
if not _0x9B26 then
_0x579E(string.char(84,117,115,104,105,116,97),string.char(224,184,171,224,184,178,224,184,155,224,184,163,224,184,176,224,184,149,224,184,185,224,184,165,224,184,177,224,184,154,224,185,132,224,184,161,224,185,136,224,185,128,224,184,136,224,184,173,32,224,185,128,224,184,130,224,185,137,224,184,178,224,184,155,224,184,163,224,184,176,224,184,149,224,184,185,224,185,128,224,184,173,224,184,135,224,185,129,224,184,165,224,185,137,224,184,167,224,184,163,224,184,176,224,184,154,224,184,154,224,184,136,224,184,176,224,184,136,224,184,184,224,184,148,224,184,132,224,184,154,224,185,128,224,184,158,224,184,165,224,184,180,224,184,135,224,184,149,224,185,136,224,184,173))
returnstring.char(98,117,115,121)end
_0xF4D2(_0x9B26,_0xE254)
returnstring.char(98,117,115,121)end
local _0x245F=_0xB5E3(string.char(71,111,100,39,115,32,67,104,97,108,105,99,101))
if _0x245F then
_0x7CD8(_0x245F,_0xE254)
returnstring.char(98,117,115,121)end
if _0x852D then
_0x579E(string.char(84,117,115,104,105,116,97),string.char(224,184,163,224,184,173,32,114,105,112,95,105,110,100,114,97,32,224,185,128,224,184,129,224,184,180,224,184,148,32,40,224,184,150,224,185,137,224,184,178,224,184,136,224,184,176,224,185,128,224,184,163,224,184,181,224,184,162,224,184,129,224,185,128,224,184,173,224,184,135,224,184,149,224,185,137,224,184,173,224,184,135,224,184,161,224,184,181,32,71,111,100,39,115,32,67,104,97,108,105,99,101,41))
returnstring.char(119,97,105,116)end
returnstring.char(102,105,103,104,116)end
local function _0xBC71()
if FactoryBusy or _0xED34.FarmEnabled or _0xED34.BossFarmEnabled or RaidEnabled or AutoRengokuEnabled then return _0x7A08()end
local _0x0480,_0xC52F,_0x2432=false,false,nil
for _0x9A4D,sw in ipairs(SwordList)do
local _0x880E,_0x6DAB,_0x4230=sw[1],sw[2],sw[3]
if not SwordWant[_0x880E] then
_0x77E8[_0x880E]=nil
elseif _0xD97D(_0x880E)then
_0x579E(_0x880E,string.char(224,184,161,224,184,181,224,184,148,224,184,178,224,184,154,224,184,153,224,184,181,224,185,137,224,185,129,224,184,165,224,185,137,224,184,167))
elseif _0xED34.Sea~=_0x6DAB then
_0x579E(_0x880E,string.char(224,184,149,224,185,137,224,184,173,224,184,135,224,184,173,224,184,162,224,184,185,224,185,136,224,185,130,224,184,165,224,184,129,32)..sea)
else
local function _0xE254()return _0xED34.env.CrystalSwordLoop~=_0x438B or not SwordWant[_0x880E] end
if _0x880E==string.char(89,97,109,97)then
if os.clock()-_0xA35B>=15 then
_0xA35B=os.clock()
local _0x2B8C,_0x0FAE=invoke(5,string.char(69,108,105,116,101,72,117,110,116,101,114),string.char(80,114,111,103,114,101,115,115))
if _0x2B8C then _0x858E=tonumber(_0x0FAE)or _0x858E end
end
if _0x858E<30 then
_0x4230=_0xD747
if _0xCAEB(_0xD747)and os.clock()-_0xDA13>=15 then
_0xDA13=os.clock()
invoke(5,string.char(69,108,105,116,101,72,117,110,116,101,114))
end
else
local _0x0BE3=_0xAA7D(string.char(87,97,116,101,114,102,97,108,108),string.char(83,101,97,108,101,100,75,97,116,97,110,97),string.char(72,97,110,100,108,101))
local _0xB628=_0x0BE3 and _0x0BE3:FindFirstChild(string.char(67,108,105,99,107,68,101,116,101,99,116,111,114))
local _0xFB46=_0xAA7D(string.char(87,97,116,101,114,102,97,108,108))
local _0x1AD3=_0x0BE3 and _0x0BE3.Position or _0xFB46 and _0xFB46:GetPivot().Position
local _0x397C=getCharacterRoot()
if _0x1AD3 and _0x397C then
if(_0x397C.Position-_0x1AD3).Magnitude>10 then
SwordActive=true
Move.to(CFrame.new(_0x1AD3),_0xE254)
elseif _0xB628 and fireclickdetector then
fireclickdetector(_0xB628)
end
return
end
end
end
if _0x880E==string.char(84,114,117,101,32,84,114,105,112,108,101,32,75,97,116,97,110,97)then
if os.clock()-_0x6E2B>=30 then
_0x6E2B=os.clock()
for _0x9A4D,_0xD33D in ipairs({string.char(49),string.char(50),string.char(51)})do invoke(5,string.char(76,101,103,101,110,100,97,114,121,83,119,111,114,100,68,101,97,108,101,114),_0xD33D)end
invoke(5,string.char(77,121,115,116,101,114,105,111,117,115,77,97,110),string.char(49))
invoke(5,string.char(77,121,115,116,101,114,105,111,117,115,77,97,110),string.char(50))
end
elseif _0x4230 then
if _0x880E==string.char(67,117,114,115,101,100,32,68,117,97,108,32,75,97,116,97,110,97)then
local _0x5738=true
for _0x9A4D,_0x8852 in ipairs({string.char(89,97,109,97),string.char(84,117,115,104,105,116,97)})do
if not _0xD97D(_0x8852)then
_0x579E(_0x880E,string.char(224,184,149,224,185,137,224,184,173,224,184,135,224,184,161,224,184,181,32)..sword..string.char(32,224,184,129,224,185,136,224,184,173,224,184,153))
_0x5738=false
break
end
local _0x3025=_0xD3FD[_0x8852]
local _0xA53A=_0x3025 and tonumber(_0x3025.Mastery)
if _0xA53A and _0xA53A<350 then
_0x2432=_0x2432 or _0x8852
_0x5738=false
break
end
end
if not _0x5738 then
_0x4230={}
elseif not _0xCAEB(_0x4230)then
_0x579E(_0x880E,string.char(77,97,115,116,101,114,121,32,224,184,132,224,184,163,224,184,154,224,185,129,224,184,165,224,185,137,224,184,167,32,224,184,151,224,184,179,32,54,32,224,185,128,224,184,132,224,184,167,224,184,170,224,184,151,224,184,181,224,185,136,32,67,114,121,112,116,32,77,97,115,116,101,114,32,224,185,128,224,184,173,224,184,135))
_0x4230={}
end
end
if _0x880E==string.char(84,117,115,104,105,116,97)then
local _0xB8B3=_0x3D2B(_0xE254)
if _0xB8B3==string.char(98,117,115,121)then return end
if _0xB8B3==string.char(119,97,105,116)then _0x4230,_0x0480={},true end
end
if _0x880E==string.char(72,97,108,108,111,119,32,83,99,121,116,104,101)and not _0xCAEB(_0x4230)then
local _0x2DAF=_0xED34.LocalPlayer:FindFirstChild(string.char(66,97,99,107,112,97,99,107))
local _0x1FCC=_0xED34.LocalPlayer.Character
local _0xFF55=_0x1FCC and _0x1FCC:FindFirstChild(string.char(72,97,108,108,111,119,32,69,115,115,101,110,99,101))or _0x2DAF and _0x2DAF:FindFirstChild(string.char(72,97,108,108,111,119,32,69,115,115,101,110,99,101))
if not _0xFF55 then
if os.clock()-_0xA419>=10 then
_0xA419=os.clock()
invoke(5,string.char(66,111,110,101,115),string.char(66,117,121),1,1)
end
else
local _0xE98A=_0xAA7D(string.char(72,97,117,110,116,101,100,32,67,97,115,116,108,101),string.char(83,117,109,109,111,110,101,114),string.char(68,101,116,101,99,116,105,111,110))
local _0xD8E0=_0xAA7D(string.char(72,97,117,110,116,101,100,32,67,97,115,116,108,101))
local _0x1AD3=_0xE98A and _0xE98A.Position or _0xD8E0 and _0xD8E0:GetPivot().Position
local _0x3201=getHumanoid()
if _0x1AD3 and _0x3201 then
SwordActive=true
Equip.tool(_0xFF55)
Move.to(CFrame.new(_0x1AD3),_0xE254)
return
end
end
end
local _0xED32=_0xCAEB(_0x4230)
local _0x397C=getCharacterRoot()
if _0xED32 and _0x397C then
SwordActive=true
_0xC07B(_0x880E==string.char(67,117,114,115,101,100,32,68,117,97,108,32,75,97,116,97,110,97))
local _0x441D=getHitPart(_0xED32)
local _0xC8BB=_0x441D.Position+farmOffset()
_0xED34.AttackTarget=_0xED32
Combat.approach(CFrame.new(_0xC8BB),6,function()return _0xE254()or not isAlive(_0xED32)end)
if not _0xE254()and isAlive(_0xED32)then
equipWeapon(_0xED32)
Combat.strike(_0xED32)
end
return
end
if _0x880E==string.char(83,112,105,107,101,121,32,84,114,105,100,101,110,116)then
_0xC52F=true
elseif #_0x4230>0 then
if _0x880E~=string.char(83,104,97,114,107,32,65,110,99,104,111,114)and _0x880E~=string.char(67,117,114,115,101,100,32,68,117,97,108,32,75,97,116,97,110,97)then _0x0480=true end
_0x579E(_0x880E,string.char(224,184,154,224,184,173,224,184,170,224,184,162,224,184,177,224,184,135,224,185,132,224,184,161,224,185,136,224,185,128,224,184,129,224,184,180,224,184,148))
end
end
end
end
if _0x2432 then
_0xC07B(true)
local _0x1FCC,_0x2DAF=_0xED34.LocalPlayer.Character,_0xED34.LocalPlayer:FindFirstChild(string.char(66,97,99,107,112,97,99,107))
if not(_0x1FCC and _0x1FCC:FindFirstChild(_0x2432)or _0x2DAF and _0x2DAF:FindFirstChild(_0x2432))then
if os.clock()-_0x20D5>=5 then
_0x20D5=os.clock()
invoke(5,string.char(76,111,97,100,73,116,101,109),_0x2432)
end
return
end
return _0xB8AD(string.char(67,117,114,115,101,100,32,68,117,97,108,32,75,97,116,97,110,97),string.char(224,184,159,224,184,178,224,184,163,224,185,140,224,184,161,32,77,97,115,116,101,114,121,32)..train..string.char(32,224,185,131,224,184,171,224,185,137,224,184,150,224,184,182,224,184,135,32,51,53,48))
end
if _0xC52F then
_0xC07B(false)
return _0xB8AD(string.char(83,112,105,107,101,121,32,84,114,105,100,101,110,116),string.char(224,184,159,224,184,178,224,184,163,224,185,140,224,184,161,224,184,161,224,185,135,224,184,173,224,184,154,224,185,128,224,184,132,224,185,137,224,184,129,224,185,128,224,184,163,224,184,181,224,184,162,224,184,129,224,184,154,224,184,173,224,184,170))
end
_0x7A08()
local _0x1FCC,_0x2DAF=_0xED34.LocalPlayer.Character,_0xED34.LocalPlayer:FindFirstChild(string.char(66,97,99,107,112,97,99,107))
local _0x9484=_0x1FCC and _0x1FCC:FindFirstChild(string.char(71,111,100,39,115,32,67,104,97,108,105,99,101))or _0x2DAF and _0x2DAF:FindFirstChild(string.char(71,111,100,39,115,32,67,104,97,108,105,99,101))
if _0x0480 and not _0x9484 and SwordHop and not next(EventWant)and not TeleportActive
and os.clock()-_0x9048>=15 and os.clock()-_0x971B>=20 then
_0x971B=os.clock()
hopServer()
end
end
task.spawn(function()
while _0xED34.env.CrystalSwordLoop==_0x438B do
local _0x2B8C=true
if next(SwordWant)then _0x2B8C=pcall(_0xBC71)else _0x7A08()end
task.wait(not _0x2B8C and 2 or SwordActive and 0.12 or 1)
end
end)
end
;(function()
EventActive=false
local _0xBD08=(_0xED34.env.CrystalEventLoop or 0)+1
_0xED34.env.CrystalEventLoop=_0xBD08
local _0x9048=os.clock()
local _0xDA13,_0xA419,_0x971B=-math.huge,-math.huge,-math.huge
local _0xB938=false
local _0xD747={string.char(68,105,97,98,108,111),string.char(68,101,97,110,100,114,101),string.char(85,114,98,97,110)}
local function _0xBFF7(_0xBE4C)
if _0xB938==_0xBE4C then return end
if _0xBE4C and AutoChestEnabled then return end
_0xB938=_0xBE4C
_0xED34.Logic.AutoChest(_0xBE4C)
end
local function _0x7A08()
if not EventActive then return end
EventActive=false
_0xED34.AttackTarget=nil
if not isAnyAutomationActive()then Move.stop()end
end
local function _0xCAEB(_0x4B78)
for _0x9A4D,_0x0C73 in ipairs({workspace:FindFirstChild(string.char(69,110,101,109,105,101,115)),_0xED34.ReplicatedStorage})do
for _0x9A4D,_0x4312 in ipairs(_0x0C73 and _0x0C73:GetChildren()or{})do
for _0x9A4D,_0xD106 in ipairs(_0x4B78)do
if _0x4312:IsA(string.char(77,111,100,101,108))and sameMobName(_0x4312.Name,_0xD106)and isAlive(_0x4312)and getHitPart(_0x4312)then return _0x4312 end
end
end
end
end
local function _0x3025(_0x880E)
local _0x1FCC,_0x2DAF=_0xED34.LocalPlayer.Character,_0xED34.LocalPlayer:FindFirstChild(string.char(66,97,99,107,112,97,99,107))
return _0x1FCC and _0x1FCC:FindFirstChild(_0x880E)or _0x2DAF and _0x2DAF:FindFirstChild(_0x880E)
end
local function _0xA869(...)
local _0xD58C=workspace:FindFirstChild(string.char(77,97,112))
for _0x9A4D,_0xD106 in ipairs({...})do _0xD58C=_0xD58C and _0xD58C:FindFirstChild(_0xD106)end
return _0xD58C
end
local function _0xC7B4(_0xED32,_0x07E8)
local _0x397C=getCharacterRoot()
if not _0x397C then return end
EventActive=true
local _0xC8BB=getHitPart(_0xED32).Position+farmOffset()
_0xED34.AttackTarget=_0xED32
Combat.approach(CFrame.new(_0xC8BB),6,function()return _0x07E8()or not isAlive(_0xED32)end)
if _0x07E8()or not isAlive(_0xED32)then return end
equipWeapon(_0xED32)
Combat.strike(_0xED32)
end
local function _0x6BD7(_0xCA6A,_0x1AD3,_0x07E8)
local _0x397C,_0x3201=getCharacterRoot(),getHumanoid()
if not _0x397C or not _0x3201 or not _0x1AD3 then return end
EventActive=true
Equip.tool(_0xCA6A)
if(_0x397C.Position-_0x1AD3.Position).Magnitude>5 then
Move.to(CFrame.new(_0x1AD3.Position),_0x07E8)
end
end
local function _0x0EF2()
if os.clock()-_0x9048<15 or os.clock()-_0x971B<20 then return end
_0x971B=os.clock()
_0x7A08()
hopServer()
end
local function _0xBC71()
if not(EventWant.DarkChest and _0xED34.Sea==2)then _0xBFF7(false)end
if FactoryBusy or _0xED34.FarmEnabled or _0xED34.BossFarmEnabled or RaidEnabled or AutoRengokuEnabled or TeleportActive or SwordActive then
_0xBFF7(false)
return _0x7A08()
end
local function _0x07E8(...)
local _0x8BB9={...}
return function()
if _0xED34.env.CrystalEventLoop~=_0xBD08 then return true end
for _0x9A4D,k in ipairs(_0x8BB9)do if EventWant[k]then return false end end
return true
end
end
if _0xED34.Sea==2 then
if not(EventWant.DarkFarm or EventWant.DarkChest or EventWant.DarkHop)then return _0x7A08()end
local _0xED32=_0xCAEB({string.char(68,97,114,107,98,101,97,114,100)})
local _0xA7AC=_0x3025(string.char(70,105,115,116,32,111,102,32,68,97,114,107,110,101,115,115))
if _0xED32 then
_0xBFF7(false)
return _0xC7B4(_0xED32,_0x07E8(string.char(68,97,114,107,70,97,114,109),string.char(68,97,114,107,67,104,101,115,116),string.char(68,97,114,107,72,111,112)))
end
if EventWant.DarkChest then
if _0xA7AC then
_0xBFF7(false)
return _0x6BD7(_0xA7AC,_0xA869(string.char(68,97,114,107,98,101,97,114,100,65,114,101,110,97),string.char(83,117,109,109,111,110,101,114),string.char(68,101,116,101,99,116,105,111,110)),_0x07E8(string.char(68,97,114,107,67,104,101,115,116)))
end
_0x7A08()
_0xBFF7(true)
if EventWant.DarkHop and os.clock()-_0x9048>180 then _0xBFF7(false)_0x0EF2()end
return
end
_0x7A08()
if EventWant.DarkHop and not _0xA7AC then _0x0EF2()end
return
end
if _0xED34.Sea~=3 then return _0x7A08()end
if EventWant.EliteFarm or EventWant.EliteHop then
local _0xED6B=_0xCAEB(_0xD747)
if _0xED6B then
if os.clock()-_0xDA13>=15 then
_0xDA13=os.clock()
invoke(5,string.char(69,108,105,116,101,72,117,110,116,101,114))
end
return _0xC7B4(_0xED6B,_0x07E8(string.char(69,108,105,116,101,70,97,114,109),string.char(69,108,105,116,101,72,111,112)))
end
end
if EventWant.ReaperFarm or EventWant.ReaperSpawn or EventWant.ReaperHop then
local _0x61E8=_0xCAEB({string.char(83,111,117,108,32,82,101,97,112,101,114)})
if _0x61E8 and(EventWant.ReaperFarm or EventWant.ReaperHop)then
return _0xC7B4(_0x61E8,_0x07E8(string.char(82,101,97,112,101,114,70,97,114,109),string.char(82,101,97,112,101,114,72,111,112)))
end
if not _0x61E8 and EventWant.ReaperSpawn then
local _0xFF55=_0x3025(string.char(72,97,108,108,111,119,32,69,115,115,101,110,99,101))
if _0xFF55 then
return _0x6BD7(_0xFF55,_0xA869(string.char(72,97,117,110,116,101,100,32,67,97,115,116,108,101),string.char(83,117,109,109,111,110,101,114),string.char(68,101,116,101,99,116,105,111,110)),_0x07E8(string.char(82,101,97,112,101,114,83,112,97,119,110)))
end
if os.clock()-_0xA419>=10 then
_0xA419=os.clock()
invoke(5,string.char(66,111,110,101,115),string.char(66,117,121),1,1)
end
end
end
if EventWant.CastleRaid then
local _0xD8E0,_0x397C=_0xA869(string.char(66,111,97,116,32,67,97,115,116,108,101)),getCharacterRoot()
if _0xD8E0 and _0x397C then
local _0xBEB6=_0xD8E0:GetPivot().Position
local _0x268C=workspace:FindFirstChild(string.char(69,110,101,109,105,101,115))
local _0x0352,_0x5188=nil,math.huge
for _0x9A4D,_0x4312 in ipairs(_0x268C and _0x268C:GetChildren()or{})do
local _0x441D=isAlive(_0x4312)and getHitPart(_0x4312)
if _0x441D and(_0x441D.Position-_0xBEB6).Magnitude<1000 then
local _0xA7B7=(_0x441D.Position-_0x397C.Position).Magnitude
if _0xA7B7<_0x5188 then _0x0352,_0x5188=_0x4312,_0xA7B7 end
end
end
if _0x0352 then return _0xC7B4(_0x0352,_0x07E8(string.char(67,97,115,116,108,101,82,97,105,100)))end
if(_0x397C.Position-_0xBEB6).Magnitude>300 then
EventActive=true
Move.to(CFrame.new(_0xBEB6+Vector3.new(0,60,0)),_0x07E8(string.char(67,97,115,116,108,101,82,97,105,100)))
return
end
end
end
_0x7A08()
local _0x9484=EventWant.StopChalice and _0x3025(string.char(71,111,100,39,115,32,67,104,97,108,105,99,101))
if not _0x9484 and(EventWant.EliteHop or EventWant.ReaperHop)then _0x0EF2()end
end
task.spawn(function()
while _0xED34.env.CrystalEventLoop==_0xBD08 do
local _0x2B8C=true
if next(EventWant)then
_0x2B8C=pcall(_0xBC71)
else
_0xBFF7(false)
_0x7A08()
end
task.wait(not _0x2B8C and 2 or EventActive and 0.12 or 1)
end
end)
end)()
if _0xED34.Kaitun thenpcall(function()
local _0xECBC=guiParents()[1]
local _0x1FCA=_0xECBC:FindFirstChild(string.char(67,114,121,115,116,97,108,75,97,105,116,117,110,83,112,108,97,115,104))
if _0x1FCA then _0x1FCA:Destroy()end
local _0x489B=Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0x489B.Name=string.char(67,114,121,115,116,97,108,75,97,105,116,117,110,83,112,108,97,115,104)_0x489B.ResetOnSpawn=false
_0x489B.IgnoreGuiInset=true
_0x489B.DisplayOrder=999
_0xED34.GuiBefore[_0x489B]=true
local _0x7118=Instance.new(string.char(73,109,97,103,101,76,97,98,101,108))
_0x7118.AnchorPoint=Vector2.new(0.5,0.5)
_0x7118.Position=UDim2.new(0.5,0,0.5,-30)
_0x7118.Size=UDim2.fromOffset(120,120)
_0x7118.BackgroundTransparency=1
_0x7118.Image=string.char(114,98,120,116,104,117,109,98,58,47,47,116,121,112,101,61,65,115,115,101,116,38,105,100,61,49,48,51,54,53,51,53,50,48,54,56,50,54,55,48,38,119,61,52,50,48,38,104,61,52,50,48)_0x7118.Parent=_0x489B
local _0x6742=Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x6742.AnchorPoint=Vector2.new(0.5,0.5)
_0x6742.Position=UDim2.new(0.5,0,0.5,55)
_0x6742.Size=UDim2.fromOffset(300,40)
_0x6742.BackgroundTransparency=1
_0x6742.Font=Enum.Font.FredokaOne
_0x6742.Text=string.char(67,114,121,115,116,97,108,32,72,117,98)_0x6742.TextSize=32
_0x6742.TextColor3=Color3.new(1,1,1)
_0x6742.TextStrokeTransparency=0.3
_0x6742.Parent=_0x489B
_0x489B.Parent=_0xECBC
end)
task.spawn(function()
local _0xBD08=(_0xED34.env.CrystalKaitunLoop or 0)+1
_0xED34.env.CrystalKaitunLoop=_0xBD08
local _0x9B6F=_G.OneClickSettings or{}
local _0xA53A=_0x9B6F[string.char(70,97,114,109,32,83,119,111,114,100,32,77,97,115,116,101,114,121)]or{}
local _0xA1B1,_0x030A=nil,0
local _0x924F,_0x4E12,_0x43B8,_0xA0D8,_0xA59F,_0xDEE0=0,0,0,-math.huge,0,0
local _0xD3FD={}
local _0x282E,_0x7B2C=0,0
local function _0x5CE6(_0x880E)
if _0xA1B1==_0x880E then return end
if _0xA1B1==string.char(65,117,116,111,82,97,105,100)then fire(string.char(65,117,116,111,66,117,121,67,104,105,112),false)end
if _0xA1B1 then fire(_0xA1B1,false)end
_0xA1B1,_0x030A=_0x880E,os.clock()
if _0x880E then fire(_0x880E,true)end
end
local function _0x7A73(_0x09D5)
local _0xA7B7=_0xED34.LocalPlayer:FindFirstChild(string.char(68,97,116,97))
local _0xBE4C=_0xA7B7 and _0xA7B7:FindFirstChild(_0x09D5)
return _0xBE4C and _0xBE4C.Value
end
local function _0x1EFB()
if os.clock()-_0xA0D8<30 then return end
local _0x2B8C,_0xC12C=invoke(5,string.char(103,101,116,73,110,118,101,110,116,111,114,121))
if _0x2B8C and type(_0xC12C)==string.char(116,97,98,108,101)then _0xD3FD,_0xA0D8=_0xC12C,os.clock()end
end
local function _0xD97D(_0x880E)
for _0x9A4D,_0x3025 in pairs(_0xD3FD)do
if type(_0x3025)==string.char(116,97,98,108,101)and _0x3025.Name==_0x880E then return true end
end
return false
endlocal function _0x7F83()
if os.clock()-_0x43B8<60 then return end
_0x43B8=os.clock()
local _0x2DBB=_0x7A73(string.char(68,101,118,105,108,70,114,117,105,116))or""local _0xCD5A=_0x9B6F.MainFruits or{}
if table.find(_0xCD5A,_0x2DBB)or isLockedFruit(_0x2DBB)then return end
local function _0x6048(_0x9FF5)
for _0x9A4D,_0x880E in ipairs(_0x9FF5 or{})do
local _0x2B8C,_0xB59A=invoke(5,string.char(80,117,114,99,104,97,115,101,82,97,119,70,114,117,105,116),_0x880E)
if _0x2B8C and _0xB59A and _0x7A73(string.char(68,101,118,105,108,70,114,117,105,116))==_0x880E then return true end
end
end
if not _0x6048(_0xCD5A)and _0x2DBB==""then _0x6048(_0x9B6F.RegularFruits)end
endlocal function _0x28A0()
if not _0xA53A.Enabled then return nil end
for _0x9A4D,_0x3025 in pairs(_0xD3FD)do
if type(_0x3025)==string.char(116,97,98,108,101)and _0x3025.Type==string.char(83,119,111,114,100)and(tonumber(_0x3025.Mastery)or 0)<600 then
local _0x5FA3
if _0xA53A.Mode==string.char(83,101,108,101,99,116,101,100)then
_0x5FA3=table.find(_0xA53A.Swords or{},_0x3025.Name)
else
_0x5FA3=(tonumber(_0x3025.Rarity)or 0)>=(_0xA53A.MinRarity or 3)
end
if _0x5FA3 then return _0x3025.Name end
end
end
endlocal _0x579E=string.char(224,184,129,224,184,179,224,184,165,224,184,177,224,184,135,224,185,128,224,184,149,224,184,163,224,184,181,224,184,162,224,184,161,224,184,163,224,184,176,224,184,154,224,184,154)local _0x703A={}
function _0x703A.Saber(_0x48A6,_0xAFFA)
if not(_0x9B6F.Saber and _0x48A6>=200 and not _0xD97D(string.char(83,97,98,101,114))and _0xAFFA>=_0x924F)then return false end
_0x579E=string.char(224,184,151,224,184,179,224,185,128,224,184,132,224,184,167,224,184,170,32,83,97,98,101,114)if _0xED34.Sea~=1 then travelToSea(1)return true end
if _0xA1B1~=string.char(65,117,116,111,83,97,98,101,114)then _0x5CE6(string.char(65,117,116,111,83,97,98,101,114))return true end
if _0xAFFA-_0x030A<600 then return true end
_0x924F=_0xAFFA+1200
return false
end
function _0x703A.BossSword()
for _0x9A4D,sw in ipairs({{string.char(67,117,114,115,101,100,32,68,117,97,108,32,75,97,116,97,110,97),string.char(67,117,114,115,101,100,32,68,117,97,108,32,75,97,116,97,110,97)},{string.char(70,97,114,109,32,83,104,97,114,107,32,65,110,99,104,111,114),string.char(83,104,97,114,107,32,65,110,99,104,111,114)}})do
local _0x880E=sw[2]
if _0x9B6F[sw[1]]and _0xED34.Sea==3 and not _0xD97D(_0x880E)and os.clock()>=_0xA59F then
_0x579E=string.char(224,184,171,224,184,178,224,184,148,224,184,178,224,184,154,32)..name
_0x5CE6(nil)
SwordWant[_0x880E]=true
task.wait(10)
if SwordActive then return true end
SwordWant[_0x880E]=nil
_0xA59F=os.clock()+300end
end
return false
end
function _0x703A.Guitar(_0x48A6,_0xAFFA)
if _0x9B6F[string.char(83,107,117,108,108,32,71,117,105,116,97,114)]and _0xED34.Sea==3 and not _0xD97D(string.char(83,107,117,108,108,32,71,117,105,116,97,114))and _0xAFFA>=_0xDEE0 then
_0xDEE0=_0xAFFA+300
fire(string.char(66,117,121,71,117,110),string.char(83,107,117,108,108,32,71,117,105,116,97,114))end
return false
end
function _0x703A.Raid(_0x48A6,_0xAFFA)
local _0x558E=tonumber(_0x7A73(string.char(70,114,97,103,109,101,110,116,115)))or 0
if not(_0xED34.Sea~=1 and _0x48A6>=1100 and _0x558E<(_0x9B6F.FragmentsCap or 0))then return false end
_0x579E=(string.char(224,184,165,224,184,135,224,185,128,224,184,163,224,184,148,32,224,184,171,224,184,178,32,70,114,97,103,109,101,110,116,115,32,37,100,47,37,100)):format(_0x558E,_0x9B6F.FragmentsCap or 0)
if _0xA1B1~=string.char(65,117,116,111,82,97,105,100)then
RaidChip,ChipRarity=string.char(70,108,97,109,101),{}_0x5CE6(nil)
fire(string.char(65,117,116,111,66,117,121,67,104,105,112),true)
_0xA1B1,_0x030A=string.char(65,117,116,111,82,97,105,100),_0xAFFA
fire(string.char(65,117,116,111,82,97,105,100),true)
end
return true
end
function _0x703A.Mastery()
local _0x8852=_0x28A0()
if not _0x8852 then return false end
_0x579E=string.char(224,184,159,224,184,178,224,184,163,224,185,140,224,184,161,224,184,161,224,184,178,224,184,170,224,184,148,224,184,178,224,184,154,32)..sword
if not(_0xED34.LocalPlayer.Backpack:FindFirstChild(_0x8852)or _0xED34.LocalPlayer.Character and _0xED34.LocalPlayer.Character:FindFirstChild(_0x8852))then
invoke(5,string.char(76,111,97,100,73,116,101,109),_0x8852)
end
MasteryType=string.char(83,119,111,114,100)_0x5CE6(string.char(65,117,116,111,77,97,115,116,101,114,121))
return true
end
local function _0x9658(_0x48A6,_0xAFFA)for _0x9A4D,_0x09D5 in ipairs(_0x9B6F.TaskOrder or{string.char(83,97,98,101,114),string.char(66,111,115,115,83,119,111,114,100),string.char(71,117,105,116,97,114),string.char(82,97,105,100),string.char(77,97,115,116,101,114,121)})do
if _0x703A[_0x09D5]and _0x703A[_0x09D5](_0x48A6,_0xAFFA)then return true end
end
if _0xA1B1==string.char(65,117,116,111,82,97,105,100)then _0x5CE6(nil)end
return false
endlocal _0x489B=Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0x489B.Name=string.char(67,114,121,115,116,97,108,75,97,105,116,117,110,83,116,97,116,117,115)_0x489B.ResetOnSpawn=false
_0x489B.DisplayOrder=999
local _0xE08B=Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xE08B.AnchorPoint=Vector2.new(0.5,0)
_0xE08B.Position=UDim2.new(0.5,0,0.16,0)
_0xE08B.Size=UDim2.fromOffset(300,48)
_0xE08B.BackgroundColor3=Color3.fromRGB(20,15,35)
_0xE08B.BackgroundTransparency=0.25
_0xE08B.TextColor3=Color3.new(1,1,1)
_0xE08B.Font=Enum.Font.GothamBold
_0xE08B.TextSize=14
_0xE08B.TextWrapped=true
_0xE08B.Parent=_0x489B
Instance.new(string.char(85,73,67,111,114,110,101,114),_0xE08B).CornerRadius=UDim.new(0,8)
local _0xECBC=(gethui and gethui())or _0xED34.LocalPlayer:WaitForChild(string.char(80,108,97,121,101,114,71,117,105))
local _0x1FCA=_0xECBC:FindFirstChild(_0x489B.Name)
if _0x1FCA then _0x1FCA:Destroy()end
_0x489B.Parent=_0xECBC
task.spawn(function()
local _0x8AB1=os.clock()
while _0xED34.env.CrystalKaitunLoop==_0xBD08 and not _0xED34.Stopped and _0x489B.Parent do
local _0x5F2B=math.floor(os.clock()-_0x8AB1)
_0xE08B.Text=(string.char(224,185,132,224,184,129,224,185,136,224,184,149,224,184,177,224,184,153,58,32,37,115,10,76,118,46,37,115,32,124,32,224,185,130,224,184,165,224,184,129,32,37,115,32,124,32,37,48,50,100,58,37,48,50,100,58,37,48,50,100)):format(
_0x579E,tostring(getPlayerLevel()),tostring(_0xED34.Sea),_0x5F2B//3600,_0x5F2B//60%60,_0x5F2B%60)
task.wait(1)
end
_0x489B:Destroy()
end)local function _0x88EA(_0x585C)
pcall(function()
if _0x585C:IsA(string.char(66,97,115,101,80,97,114,116))then
_0x585C.Material=Enum.Material.SmoothPlastic
_0x585C.Reflectance=0
_0x585C.CastShadow=false
elseif _0x585C:IsA(string.char(68,101,99,97,108))then
_0x585C.Transparency=1
elseif _0x585C:IsA(string.char(80,111,115,116,69,102,102,101,99,116))then
_0x585C.Enabled=false
end
end)
end
_0xED34.AttackCfg.Fast=true
setDisableFx(true)
pcall(function()settings().Rendering.QualityLevel=Enum.QualityLevel.Level01 end)
local _0x31AF=game:GetService(string.char(76,105,103,104,116,105,110,103))
pcall(function()_0x31AF.GlobalShadows=false _0x31AF.FogEnd=9e9 end)
pcall(function()
local _0x5F2B=workspace.Terrain
_0x5F2B.WaterWaveSize,_0x5F2B.WaterWaveSpeed,_0x5F2B.WaterReflectance=0,0,0
end)
local _0xB3EC=workspace.DescendantAdded:Connect(_0x88EA)
for _0x9A4D,_0x397C in ipairs({workspace,_0x31AF})do
for _0xD33D,_0x585C in ipairs(_0x397C:GetDescendants())do
_0x88EA(_0x585C)
if _0xD33D%500==0 then task.wait()end
end
end
task.wait(3)
if _0x9B6F.blackscreen then game:GetService(string.char(82,117,110,83,101,114,118,105,99,101)):Set3dRenderingEnabled(false)end
_0xED34.SelectedStats={string.char(77,101,108,101,101)}
fire(string.char(65,117,116,111,83,116,97,116,115),true)
while _0xED34.env.CrystalKaitunLoop==_0xBD08 and not _0xED34.Stopped do
pcall(function()
local _0x48A6,_0xAFFA=getPlayerLevel(),os.clock()local _0x08E7=getStatLevel(string.char(77,101,108,101,101))
local _0xC1B4=(_0x08E7 and _0x08E7>=_0xED34.MaxStat)or os.clock()<(_0xED34.StatBlock.Melee or 0)
_0xED34.SelectedStats={_0xC1B4 andstring.char(68,101,102,101,110,115,101)orstring.char(77,101,108,101,101)}
_0x1EFB()
_0x7F83()
if _0x9B6F.Godhuman and _0x48A6>=1500 and not StyleWant[string.char(71,111,100,104,117,109,97,110)]then
StyleWant[string.char(71,111,100,104,117,109,97,110)]=true
StyleKick=(StyleKick or 0)+1
endlocal _0x5FA3=getExpectedSeaForLevel(_0x48A6)
local _0xB318=(not _0x9B6F.MainIsFarmLevel or _0x48A6>=(_0x9B6F.MaxLevel or 2800))and _0x9B6F.Saber and not _0xD97D(string.char(83,97,98,101,114))and _0xAFFA>=_0x924F
if _0xED34.Sea<_0x5FA3 and _0x7B2C<3 and not _0xB318 then
_0x5CE6(nil)
_0x579E=string.char(224,184,167,224,184,178,224,184,155,224,185,132,224,184,155,224,185,130,224,184,165,224,184,129,32)..want
if _0xAFFA>=_0x282E then
_0x282E=_0xAFFA+20
_0x7B2C+=1
travelToSea(_0x5FA3)
end
return
end
if _0xED34.Sea==1 and _0x48A6>=200 and _0x48A6<700 and not _0xD97D(string.char(83,97,98,101,114))and _0xAFFA>=_0x924F then
_0x579E=string.char(224,184,151,224,184,179,224,185,128,224,184,132,224,184,167,224,184,170,32,83,97,98,101,114)if _0xA1B1~=string.char(65,117,116,111,83,97,98,101,114)then _0x5CE6(string.char(65,117,116,111,83,97,98,101,114))return end
if _0xAFFA-_0x030A<600 then return end
_0x924F=_0xAFFA+1200
end
if _0xED34.Sea==1 and _0x48A6>=700 then
_0x579E=string.char(224,184,155,224,184,165,224,184,148,224,185,130,224,184,165,224,184,129,32,50)_0x5CE6(string.char(65,117,116,111,83,101,99,111,110,100,83,101,97))
if not _0xED34.AutoSecondSeaEnabled then travelToSea(2)end
return
end
if _0xED34.Sea==2 and _0x48A6>=1500 and _0xAFFA>=_0x4E12 then
_0x579E=string.char(224,184,155,224,184,165,224,184,148,224,185,130,224,184,165,224,184,129,32,51)if _0xA1B1~=string.char(65,117,116,111,84,104,105,114,100,83,101,97)then _0x5CE6(string.char(65,117,116,111,84,104,105,114,100,83,101,97))return end
if _0xAFFA-_0x030A<600 then return end
_0x4E12=_0xAFFA+1200
endlocal _0x5738=not _0x9B6F.MainIsFarmLevel or _0x48A6>=(_0x9B6F.MaxLevel or 2800)
if _0x5738 and _0x9658(_0x48A6,_0xAFFA)then return end
_0x579E=string.char(224,184,159,224,184,178,224,184,163,224,185,140,224,184,161,224,185,128,224,184,167,224,184,165)_0x5CE6(string.char(70,97,114,109,84,111,103,103,108,101))
end)
task.wait(5)
end
_0xB3EC:Disconnect()
end)
endif not _0xED34.Kaitun then
local _0x9EA4 = _0xED34.Window:Tab({ Title =string.char(83,101,116,116,105,110,103,115), Icon =string.char(115,108,105,100,101,114,115,45,104,111,114,105,122,111,110,116,97,108)})
_0x9EA4:Section({ Title =string.char(84,104,101,109,101)})
local _0xA346 = _0x9EA4:Dropdown({
Title =string.char(83,101,108,101,99,116,32,84,104,101,109,101),
Values = _0xED34.CrystalUI.ThemeNames,
Value = _0xED34.CrystalUI.CurrentTheme,
Callback = function(_0x880E) _0xED34.Window:SetTheme(_0x880E) end,
})
local _0xD134 = _0x9EA4:Dropdown({
Title =string.char(70,111,110,116),
Values = _0xED34.CrystalUI.FontNames,
Value = _0xED34.CrystalUI.CurrentFont,
Callback = function(_0x880E) _0xED34.CrystalUI:SetFont(_0x880E) end,
})
_0x9EA4:Colorpicker({
Title =string.char(67,117,115,116,111,109,32,65,99,99,101,110,116),
Default = Color3.fromRGB(152, 108, 226),
Callback = function(_0xF116) _0xED34.Window:SetTheme({ Purple = _0xF116, Pink = _0xF116 }) end,
})
_0x9EA4:Section({ Title =string.char(67,111,110,102,105,103)})
local _0xD11F = game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101))
local _0x3640 =string.char(67,114,121,115,116,97,108,72,117,98)local _0x1305 = writefile and readfile and isfile and isfolder and makefolder and listfileslocal _0x0019 = { UITheme = _0xA346, UIFont = _0xD134 }
for _0x09D5, _0x2F4C in pairs(CfgSaved) do _0x0019[_0x09D5] = _0x2F4C end
local function _0x6E29(_0x42E7, kind)
_0xED34.Window:Notify({ Title =string.char(67,111,110,102,105,103), Content = _0x42E7, Duration = 3, Type = kind orstring.char(115,117,99,99,101,115,115)})
end
local function _0x7A48()
local _0x4B78 = {}
if _0x1305 and isfolder(_0x3640) then
for _0x9A4D, path in ipairs(listfiles(_0x3640)) do
local _0x880E = path:match(string.char(40,91,94,47,92,93,43,41,37,46,106,115,111,110,36))
if _0x880E then table.insert(_0x4B78, _0x880E) end
end
end
table.sort(_0x4B78)
return _0x4B78
end
local _0xA299 = _0x9EA4:Input({ Title =string.char(67,111,110,102,105,103,32,78,97,109,101), Placeholder =string.char(100,101,102,97,117,108,116)})
local _0xAFEB = _0x9EA4:Dropdown({ Title =string.char(83,101,108,101,99,116,32,67,111,110,102,105,103), Values = _0x7A48() })
local function _0x84AE(_0x880E)
return _0x3640 ..string.char(47).. _0x880E ..string.char(46,106,115,111,110)end
local function _0x4D4E()
local _0x7A73 = {}
for _0x09D5, _0x2F4C in pairs(_0x0019) do
pcall(function()
local _0xBE4C = _0x2F4C:Get()
if typeof(_0xBE4C) ==string.char(67,111,108,111,114,51)then
_0xBE4C = { _0x425F = { _0xBE4C.R, _0xBE4C.G, _0xBE4C.B } }
elseif typeof(_0xBE4C) ==string.char(69,110,117,109,73,116,101,109)then
_0xBE4C = _0xBE4C.Name
end
_0x7A73[_0x09D5] = _0xBE4C
end)
end
return _0xD11F:JSONEncode(_0x7A73)
end
local function _0xA178(_0x880E, _0x5082)
return (pcall(function()
if not isfolder(_0x3640) then makefolder(_0x3640) end
writefile(_0x84AE(_0x880E), _0x5082 or _0x4D4E())
end))
end
local function _0xC58C(_0x880E)
return (pcall(function()
local _0x7A73 = _0xD11F:JSONDecode(readfile(_0x84AE(_0x880E)))for _0x9A4D, toggles in ipairs({ false, true }) do
for _0x09D5, _0x2F4C in pairs(_0x0019) do
local _0xBE4C = _0x7A73[_0x09D5]
if _0xBE4C ~= nil and (type(_0xBE4C) ==string.char(98,111,111,108,101,97,110)) == toggles then
if type(_0xBE4C) ==string.char(116,97,98,108,101)and _0xBE4C.color then _0xBE4C = Color3.new(table.unpack(_0xBE4C.color)) end
pcall(function() _0x2F4C:Set(_0xBE4C, true) end)
end
end
end
end))
end
local function _0xC00F()
if not _0x1305 then return _0x6E29(string.char(224,184,149,224,184,177,224,184,167,224,184,163,224,184,177,224,184,153,224,184,153,224,184,181,224,185,137,224,185,132,224,184,161,224,185,136,224,184,163,224,184,173,224,184,135,224,184,163,224,184,177,224,184,154,224,184,129,224,184,178,224,184,163,224,184,154,224,184,177,224,184,153,224,184,151,224,184,182,224,184,129,224,185,132,224,184,159,224,184,165,224,185,140),string.char(101,114,114,111,114)) end
local _0x880E = _0xA299:Get():gsub(string.char(91,94,37,119,95,37,45,32,93),"")
if _0x880E ==""then _0x880E = _0xAFEB:Get() orstring.char(100,101,102,97,117,108,116)end
if not _0xA178(_0x880E) then return _0x6E29(string.char(224,184,154,224,184,177,224,184,153,224,184,151,224,184,182,224,184,129,224,185,132,224,184,161,224,185,136,224,184,170,224,184,179,224,185,128,224,184,163,224,185,135,224,184,136),string.char(101,114,114,111,114)) end
_0xAFEB:Refresh(_0x7A48())
_0xAFEB:Set(_0x880E, false)
_0x6E29(string.char(224,184,154,224,184,177,224,184,153,224,184,151,224,184,182,224,184,129,32).. _0x880E ..string.char(32,224,185,129,224,184,165,224,185,137,224,184,167))
end
local function _0xEA7E()
local _0x880E = _0xAFEB:Get()
if not _0x1305 or not _0x880E or not isfile(_0x84AE(_0x880E)) then return _0x6E29(string.char(224,185,128,224,184,165,224,184,183,224,184,173,224,184,129,32,99,111,110,102,105,103,32,224,184,129,224,185,136,224,184,173,224,184,153),string.char(119,97,114,110,105,110,103)) end
if not _0xC58C(_0x880E) then return _0x6E29(string.char(224,185,132,224,184,159,224,184,165,224,185,140,32,99,111,110,102,105,103,32,224,185,128,224,184,170,224,184,181,224,184,162),string.char(101,114,114,111,114)) end
_0x6E29(string.char(224,185,130,224,184,171,224,184,165,224,184,148,32).. _0x880E ..string.char(32,224,185,129,224,184,165,224,185,137,224,184,167))
end
_0x9EA4:Button({ Title =string.char(83,97,118,101,32,67,111,110,102,105,103), Callback = _0xC00F })
_0x9EA4:Button({ Title =string.char(76,111,97,100,32,67,111,110,102,105,103), Callback = _0xEA7E })
_0x9EA4:Button({ Title =string.char(82,101,102,114,101,115,104,32,76,105,115,116), Callback = function() _0xAFEB:Refresh(_0x7A48()) end })local _0xD5C9 = tostring(_0xED34.Options.autoconfig or""):gsub(string.char(91,94,37,119,95,37,45,32,93),"")
if _0xD5C9 ~=""and _0x1305 then
local _0xCAB2 = isfile(_0x84AE(_0xD5C9))
if _0xCAB2 and not _0xC58C(_0xD5C9) then
_0x6E29(string.char(224,185,130,224,184,171,224,184,165,224,184,148,32).. _0xD5C9 ..string.char(32,224,185,132,224,184,161,224,185,136,224,185,132,224,184,148,224,185,137,32,224,184,136,224,184,182,224,184,135,224,184,155,224,184,180,224,184,148,224,184,173,224,184,173,224,185,130,224,184,149,224,185,137,224,185,128,224,184,139,224,184,159,224,185,128,224,184,158,224,184,183,224,185,136,224,184,173,224,185,132,224,184,161,224,185,136,224,185,131,224,184,171,224,185,137,224,184,151,224,184,177,224,184,154,224,185,132,224,184,159,224,184,165,224,185,140),string.char(101,114,114,111,114))
else
local _0xBA38 = true
local _0xFB94 = _0xED34.Window.Destroy
function _0xED34.Window:Destroy(...)
if _0xBA38 then
_0xBA38 = false
_0xA178(_0xD5C9)
end
return _0xFB94(self, ...)
end
task.spawn(function()
local _0x8E35 = _0xCAB2 and _0x4D4E() or nil
while _0xBA38 do
local _0x5082 = _0x4D4E()
if _0x5082 ~= _0x8E35 and _0xA178(_0xD5C9, _0x5082) then
_0x8E35 = _0x5082
_0xAFEB:Refresh(_0x7A48())
end
task.wait(1)
end
end)
end
elseif _0xD5C9 ~=""then
_0x6E29(string.char(224,184,149,224,184,177,224,184,167,224,184,163,224,184,177,224,184,153,224,184,153,224,184,181,224,185,137,224,185,132,224,184,161,224,185,136,224,184,163,224,184,173,224,184,135,224,184,163,224,184,177,224,184,154,224,184,173,224,184,173,224,185,130,224,184,149,224,185,137,224,185,128,224,184,139,224,184,159),string.char(101,114,114,111,114))
end
end