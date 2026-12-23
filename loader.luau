const AUTH_VERIFY_URL = "https://crystalkey.crystalhub-carzy.workers.dev/api/verify";
const BASE_RAW = "https://raw.githubusercontent.com/CrystalHub001/scripts/main";

export default {
  async fetch(request) {
    if (request.method === "OPTIONS") {
      return new Response(null, {
        headers: {
          "access-control-allow-origin": "*",
          "access-control-allow-methods": "GET, OPTIONS",
        },
      });
    }

    const loader = `
if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local HttpService = game:GetService("HttpService")

local AUTH_URL = "${AUTH_VERIFY_URL}"
local BASE_RAW = "${BASE_RAW}"
local KICK_NO_KEY = "ไปซื้อคีย์มาก่อนนะจ๊ะะ"

local function kickPlayer(msg)
    local lp = Players.LocalPlayer
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "Crystal Hub",
            Text = msg,
            Duration = 4,
        })
    end)
    task.wait(0.2)
    if lp then
        pcall(function()
            lp:Kick(msg)
        end)
    end
end

local function getDeviceHwid()
    local candidates = {
        function() return gethwid and gethwid() end,
        function() return get_hwid and get_hwid() end,
        function()
            local exec = identifyexecutor and tostring(identifyexecutor()) or "exec"
            local uid = Players.LocalPlayer and tostring(Players.LocalPlayer.UserId) or "0"
            return exec .. ":" .. uid
        end,
    }
    for _, fn in ipairs(candidates) do
        local ok, val = pcall(fn)
        if ok and val and tostring(val) ~= "" and tostring(val) ~= "unknown" then
            return tostring(val)
        end
    end
    return tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or "unknown")
end

local function verifyKey(key, hwid)
    if type(key) ~= "string" or key:gsub("%s+", "") == "" then
        return false, "missing_key"
    end

    local req = (syn and syn.request)
        or (http and http.request)
        or (fluxus and fluxus.request)
        or request
        or http_request

    if not req then
        return false, "no_http_request"
    end

    local ok, res = pcall(function()
        return req({
            Url = AUTH_URL,
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = HttpService:JSONEncode({ key = key, hwid = hwid }),
        })
    end)

    if not ok or not res then
        return false, "network_error"
    end

    local body = res.Body or res.body
    if not body then
        return false, "empty_response"
    end

    local decodedOk, data = pcall(function()
        return HttpService:JSONDecode(body)
    end)

    if not decodedOk or type(data) ~= "table" then
        return false, "invalid_json"
    end

    if data.ok == true then
        return true, data.status or "verified"
    end
    return false, data.reason or data.status or "invalid_key"
end

local key = getgenv and getgenv().Key
local hwid = getDeviceHwid()
local valid, status = verifyKey(key, hwid)

if not valid then
    if status == "missing_key" then
        kickPlayer(KICK_NO_KEY)
    else
        kickPlayer("Key ไม่ผ่าน (" .. tostring(status) .. ") — " .. KICK_NO_KEY)
    end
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
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "Crystal Hub",
            Text = "❌ Not Supported ❌",
            Duration = 5,
        })
    end)
    return
end

local fetchOk, source = pcall(function()
    return game:HttpGet(BASE_RAW .. scriptPath)
end)

if not fetchOk or type(source) ~= "string" or source == "" then
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "Crystal Hub",
            Text = "❌ โหลดสคริปต์ไม่สำเร็จ",
            Duration = 5,
        })
    end)
    return
end

local fn, compileErr = loadstring(source)
if not fn then
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "Crystal Hub",
            Text = "❌ Compile Error: " .. tostring(compileErr),
            Duration = 5,
        })
    end)
    return
end

local runOk, runErr = pcall(fn)
if not runOk then
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "Crystal Hub",
            Text = "❌ Runtime Error: " .. tostring(runErr),
            Duration = 5,
        })
    end)
end
`;

    return new Response(loader.trim(), {
      headers: {
        "content-type": "text/plain; charset=utf-8",
        "cache-control": "no-store",
        "access-control-allow-origin": "*",
      },
    });
  },
};
