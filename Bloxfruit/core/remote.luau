return function(ctx)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local State = ctx.State

local Remote = {
    HitToken = "21193a3f",
    HitTokenLearned = false,
}

local function waitFor(parent, name)
    local obj = parent:WaitForChild(name, 20)
    if not obj then
        warn("[Crystal] หา " .. name .. " ไม่เจอ (เกมอาจอัปเดต)")
        if ctx.Window then pcall(function() ctx.Window:Destroy() end) end
        error("Crystal: missing " .. name, 0)
    end
    return obj
end

local function needModule(inst)
    local ok, res = pcall(require, inst)
    if ok then return res end
    if setthreadidentity and getthreadidentity then
        local old = getthreadidentity()
        setthreadidentity(2)
        local ok2, res2 = pcall(require, inst)
        setthreadidentity(old)
        if ok2 then return res2 end
    end
    return nil
end

Remote.Net = waitFor(waitFor(ReplicatedStorage, "Modules"), "Net")
Remote.RegisterAttack = waitFor(Remote.Net, "RE/RegisterAttack")
Remote.RegisterHit = waitFor(Remote.Net, "RE/RegisterHit")
Remote.CommF = waitFor(waitFor(ReplicatedStorage, "Remotes"), "CommF_")

local HitSender, HitSenderName, HitSenderTriedAt = nil, nil, -math.huge
function Remote.resolveHitSender()
    if HitSender then return HitSender end
    if os.clock() - HitSenderTriedAt < 5 then return nil end
    HitSenderTriedAt = os.clock()
    local globalInst = ReplicatedStorage:FindFirstChild("Global")
    local globalModule = globalInst and needModule(globalInst)
    if type(globalModule) == "table" and type(globalModule.SendHitsToServer) == "function" then
        HitSender, HitSenderName = globalModule.SendHitsToServer, "Global.SendHitsToServer"
    else
        local ok, fn = pcall(function()
            return (getsenv or getmenv)(Remote.Net)._G.SendHitsToServer
        end)
        if ok and type(fn) == "function" then
            HitSender, HitSenderName = fn, "Net._G.SendHitsToServer"
        end
    end
    if HitSender then
        task.spawn(warn, "[Crystal] hit sender: " .. HitSenderName)
    else
        task.spawn(warn, "[Crystal] SendHitsToServer not found, using raw RegisterHit (needs HitToken: hit a mob by hand once)")
    end
    return HitSender
end

function Remote.callTimeout(timeout, fn, ...)
    local args = table.pack(...)
    local done, ok, res = false, false, nil
    task.spawn(function()
        ok, res = pcall(fn, table.unpack(args, 1, args.n))
        done = true
    end)
    local t0 = os.clock()
    while not done and os.clock() - t0 < timeout do task.wait(0.05) end
    if not done then return false, "timeout" end
    return ok, res
end

function Remote.invoke(timeout, ...)
    local args = table.pack(...)
    local finished, result = false, nil
    task.spawn(function()
        local ok, res = pcall(function()
            return Remote.CommF:InvokeServer(table.unpack(args, 1, args.n))
        end)
        result = ok and res or nil
        finished = true
    end)
    local started = os.clock()
    while not finished and os.clock() - started < timeout do
        task.wait()
    end
    return finished, result
end

Remote.AntiAfkConn = LocalPlayer.Idled:Connect(function()
    pcall(function()
        local vu = game:GetService("VirtualUser")
        vu:CaptureController()
        vu:ClickButton2(Vector2.new(0, 0))
    end)
end)

pcall(function()
    local oldNC
    oldNC = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
        if getnamecallmethod() == "FireServer" and not checkcaller()
            and typeof(self) == "Instance" and self.Name == "RE/RegisterHit" then
            local tk = select(4, ...)
            if tk ~= nil and (tk ~= Remote.HitToken or not Remote.HitTokenLearned) then
                Remote.HitToken = tk
                Remote.HitTokenLearned = true
                task.spawn(warn, "[Crystal] เรียนรู้ HitToken แล้ว: " .. tostring(tk))
            end
        end
        return oldNC(self, ...)
    end))
end)

task.delay(15, function()
    if not Remote.HitTokenLearned then
        warn("[Crystal] ยังไม่ได้ HitToken จากเกม: ตีมอนมือเอง 1 ครั้ง (ตอนนี้ใช้ค่าสำรอง อาจตีไม่เข้า)")
    end
end)

function Remote.cleanup()
    if Remote.AntiAfkConn then
        Remote.AntiAfkConn:Disconnect()
        Remote.AntiAfkConn = nil
    end
end

ctx.Remote = Remote
return Remote
end
