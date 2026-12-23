if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local HttpService = game:GetService("HttpService")

local WORKER_URL = "https://broad-tooth-4b95.crystalhub-carzy.workers.dev/"
local BASE_RAW = "https://raw.githubusercontent.com/CrystalHub001/scripts/main"

local function notify(title, text)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title,
            Text = text,
            Duration = 5,
        })
    end)
end

local function getDeviceHwid()
    local candidates = {
        function() return gethwid and gethwid() end,
        function() return identifyexecutor and tostring(identifyexecutor()) .. ":" .. tostring(Players.LocalPlayer.UserId) end,
        function() return tostring(Players.LocalPlayer.UserId) end,
    }
    for _, fn in ipairs(candidates) do
        local ok, val = pcall(fn)
        if ok and val and tostring(val) ~= "" then
            return tostring(val)
        end
    end
    return "unknown"
end

local function verifyKey(key, hwid)
    local req = (syn and syn.request) or (http and http.request) or request or http_request
    if not req or not key or key == "" then
        return false, "missing_key_or_request"
    end

    local ok, res = pcall(function()
        return req({
            Url = WORKER_URL .. "/api/verify",
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = HttpService:JSONEncode({ key = key, hwid = hwid }),
        })
    end)

    if not ok or not res or not res.Body then
        return false, "network_error"
    end

    local decodedOk, data = pcall(function()
        return HttpService:JSONDecode(res.Body)
    end)

    if not decodedOk or type(data) ~= "table" then
        return false, "invalid_response"
    end

    return data.ok == true, data.reason or data.status
end

local key = getgenv().Key
local hwid = getDeviceHwid()
local valid, status = verifyKey(key, hwid)

if not valid then
    notify("Crystal Hub", "Key ไม่ผ่าน: " .. tostring(status))
    return
end

local placeScripts = {
    [286090429] = "/arsenal.luau",
    [13621938427] = "/untitledboxing.luau",
    [106931373443671] = "/ragdollfootball.luau",
    [4503309821] = "/ctl2.luau",
    [107430170196919] = "/CRAZY8Ball.luau",
    [75616037906915] = "/pjrm.luau",
}

local gameScripts = {
    [994732206] = "/bloxfruit.luau",
}

local scriptPath = placeScripts[game.PlaceId] or gameScripts[game.GameId]
if not scriptPath then
    notify("Crystal Hub", "❌ Not Supported ❌")
    return
end

local srcOk, src = pcall(function()
    return game:HttpGet(BASE_RAW .. scriptPath)
end)

if not srcOk or not src then
    notify("Crystal Hub", "โหลดสคริปต์ไม่สำเร็จ")
    return
end

local fn, loadErr = loadstring(src)
if not fn then
    notify("Crystal Hub", "Compile error: " .. tostring(loadErr))
    return
end

fn()
