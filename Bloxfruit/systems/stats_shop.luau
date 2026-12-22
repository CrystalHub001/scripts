return function(ctx)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local State = ctx.State
local Remote = ctx.Remote
local QuestsCfg = ctx.Config.Quests

local ShopSys = {
    StatBlock = {},
    BuyingStyle = false,
}

function ShopSys.setAutoStats(v)
    State.Flags.Stats = v
    State.Runs.Stats += 1
    local myRun = State.Runs.Stats
    if not v then return end
    task.spawn(function()
        while State.Flags.Stats and myRun == State.Runs.Stats do
            local points = State.getStatPoints()
            if points > 0 then
                local list = {}
                for _, name in ipairs(State.Cfg.SelectedStats) do
                    local arg = QuestsCfg.StatMap[name] or name
                    local blockedUntil = ShopSys.StatBlock[arg]
                    if not blockedUntil or os.clock() >= blockedUntil then
                        local lv = State.getStatLevel(arg)
                        if not lv or lv < State.Cfg.MaxStat then
                            list[#list + 1] = { arg = arg, level = lv, room = lv and (State.Cfg.MaxStat - lv) or math.huge }
                        end
                    end
                end
                if #list > 0 then
                    local per = math.floor(points / #list)
                    local rem = points % #list
                    for i, s in ipairs(list) do
                        if not State.Flags.Stats or myRun ~= State.Runs.Stats then break end
                        local amount = math.min(per + (i <= rem and 1 or 0), s.room)
                        if amount > 0 then
                            Remote.invoke(3, "AddPoint", s.arg, amount)
                            task.wait(0.15)
                        end
                    end
                end
            end
            task.wait(0.5)
        end
    end)
end

function ShopSys.buyHaki(title, arg)
    task.spawn(function()
        local replied = Remote.invoke(5, "BuyHaki", arg)
        if ctx.Window and ctx.CrystalUI then
            pcall(function()
                ctx.CrystalUI:Notify({
                    Title = "Shop",
                    Content = replied and ("ส่งคำสั่งซื้อ " .. title .. " แล้ว") or "เซิร์ฟเวอร์ไม่ตอบกลับ",
                    Duration = 3,
                    Type = replied and "success" or "error",
                })
            end)
        end
    end)
end

function ShopSys.buyStyle(title, buy, check)
    if ShopSys.BuyingStyle then return end
    ShopSys.BuyingStyle = true
    local ok, err = pcall(function()
        local info = QuestsCfg.StyleInfo[title]
        if not info then return end
        local tool = info[1]
        local bag = LocalPlayer:FindFirstChildOfClass("Backpack")
        local char = LocalPlayer.Character
        if (bag and bag:FindFirstChild(tool)) or (char and char:FindFirstChild(tool)) then return end
        if check then Remote.invoke(5, table.unpack(check)) end
        Remote.invoke(5, table.unpack(buy))
    end)
    ShopSys.BuyingStyle = false
    if not ok then warn("[Crystal] BuyStyle:", err) end
end

ctx.Shop = ShopSys
return ShopSys
end
