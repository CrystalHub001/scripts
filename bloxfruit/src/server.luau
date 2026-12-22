function callTimeout(timeout, fn, ...)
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
function findServerBrowser()
local b = ReplicatedStorage:FindFirstChild("__ServerBrowser")
if not b then b = ReplicatedStorage:WaitForChild("__ServerBrowser", 3) end
if not b then b = ReplicatedStorage:FindFirstChild("__ServerBrowser", true) end
if b and b:IsA("RemoteFunction") then return b end
return nil
end
function collectHopServers(browser, strict)
local list, seen = {}, {}
local limit = strict and (HopMaxPlayers - 1) or HopMaxPlayers
local now = os.clock()
local sampled = false
HopTotal = 0
HopDiag = "ไม่ได้รับรายการเซิร์ฟ"
local pages, usedPage = {}, {}
for _ = 1, 8 do
local pg = math.random(1, 75)
if not usedPage[pg] then usedPage[pg] = true pages[#pages + 1] = pg end
end
for pg = 1, 4 do
if not usedPage[pg] then usedPage[pg] = true pages[#pages + 1] = pg end
end
local hardFails = 0
for _, page in ipairs(pages) do
local ok, servers = callTimeout(8, function() return browser:InvokeServer(page) end)
if not ok or type(servers) ~= "table" then
hardFails += 1
HopDiag = ("หน้า %d: ok=%s ได้ %s %s"):format(page, tostring(ok), type(servers), type(servers) == "string" and servers or "")
if hardFails >= 3 then break end
else
for key, info in pairs(servers) do
HopTotal += 1
if not sampled then
sampled = true
local keys = {}
if type(info) == "table" then
for k in pairs(info) do keys[#keys + 1] = tostring(k) end
end
HopDiag = ("ตัวอย่าง key=%s info=%s fields=%s"):format(tostring(key):sub(1, 8), type(info), table.concat(keys, ","))
end
local id = nil
if type(key) == "string" and #key >= 16 then
id = key
elseif type(info) == "table" then
id = info.JobId or info.Id
end
if type(id) == "string" and id ~= game.JobId and not seen[id] then
seen[id] = true
local failedAt = HopBlacklist[id]
if not (failedAt and now - failedAt < 120) then
local count = type(info) == "table" and tonumber(info.Count or info.Players or info.PlayerCount) or nil
if not count or count < limit then list[#list + 1] = id end
end
end
end
end
if #list >= 10 then break end
end
return list
end
function watchTeleport()
local TeleportService = game:GetService("TeleportService")
local w = { state = nil }
w.c1 = TeleportService.TeleportInitFailed:Connect(function(_, result, message)
w.state = "failed"
end)
w.c2 = LocalPlayer.OnTeleport:Connect(function(st)
if st == Enum.TeleportState.Failed then
w.state = "failed"
elseif w.state ~= "failed" then
w.state = "started"
end
end)
function w.stop()
if w.c1 then w.c1:Disconnect() w.c1 = nil end
if w.c2 then w.c2:Disconnect() w.c2 = nil end
end
return w
end
function waitWatch(w, timeout)
local t0 = os.clock()
while not w.state and os.clock() - t0 < timeout do task.wait(0.1) end
if w.state == "started" then
local t1 = os.clock()
while w.state == "started" and os.clock() - t1 < 3 do task.wait(0.1) end
end
return w.state
end
HopApiDiag = ""
function httpGetBody(url)
local req = (syn and syn.request) or request or http_request or (http and http.request) or (fluxus and fluxus.request)
if req then
local ok, res = pcall(req, { Url = url, Method = "GET" })
if ok and type(res) == "table" then
if res.Body and (res.StatusCode == 200 or res.Success == true) then return res.Body end
HopApiDiag = "HTTP " .. tostring(res.StatusCode or res.StatusMessage)
elseif not ok then
HopApiDiag = tostring(res)
end
end
local ok2, body = pcall(function() return game:HttpGet(url) end)
if ok2 and type(body) == "string" and #body > 2 then return body end
return nil
end
function fetchApiServers()
local HttpService = game:GetService("HttpService")
local list, cursor = {}, nil
local order = math.random(1, 2) == 1 and "Asc" or "Desc"
local now = os.clock()
HopApiDiag = "ไม่ได้ข้อมูลจาก API"
for _ = 1, 3 do
local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100"):format(game.PlaceId, order)
if cursor then url = url .. "&cursor=" .. cursor end
local body = httpGetBody(url)
if not body then break end
local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
if not ok or type(data) ~= "table" or type(data.data) ~= "table" then
HopApiDiag = "อ่าน JSON ไม่ได้"
break
end
for _, s in ipairs(data.data) do
if type(s) == "table" and type(s.id) == "string" and s.id ~= game.JobId then
local playing, maxP = tonumber(s.playing), tonumber(s.maxPlayers)
local failedAt = HopBlacklist[s.id]
if playing and maxP and playing < maxP and not (failedAt and now - failedAt < 120) then
list[#list + 1] = s.id
end
end
end
HopApiDiag = ("API ได้ %d เซิร์ฟที่ว่าง"):format(#list)
cursor = data.nextPageCursor
if type(cursor) ~= "string" or #list >= 20 then break end
end
return list
end
function tryDirectTeleport(id)
local TeleportService = game:GetService("TeleportService")
local w = watchTeleport()
local ok = pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, id, LocalPlayer) end)
local state = ok and waitWatch(w, 8) or "failed"
w.stop()
return state == "started"
end
function tryBrowserTeleport(browser, id)
local w = watchTeleport()
local ok, res = callTimeout(12, function() return browser:InvokeServer("teleport", id) end)
local state = "failed"
if ok and res ~= false then state = waitWatch(w, 10) end
w.stop()
return state ~= "failed"
end
function tryJob(browser, id)
if tryDirectTeleport(id) then return true end
if browser and tryBrowserTeleport(browser, id) then return true end
HopBlacklist[id] = os.clock()
return false
end
function browserHop()
local candidates, seen = {}, {}
local function addAll(ids)
for i = #ids, 2, -1 do
local j = math.random(1, i)
ids[i], ids[j] = ids[j], ids[i]
end
for _, id in ipairs(ids) do
if not seen[id] then
seen[id] = true
candidates[#candidates + 1] = id
end
end
end
local pa, apiList = pcall(fetchApiServers)
if pa and type(apiList) == "table" then addAll(apiList) end
local browser = findServerBrowser()
if browser then
local pb, gameList = pcall(function()
local l = collectHopServers(browser, true)
if #l == 0 then l = collectHopServers(browser, false) end
return l
end)
if pb and type(gameList) == "table" then addAll(gameList) end
end
if #candidates == 0 then return false end
for i = 1, math.min(#candidates, 6) do
if tryJob(browser, candidates[i]) then return true end
end
return false
end
function hopServer()
if HopBusy then return false end
HopBusy = true
local pok, ok = pcall(browserHop)
HopBusy = false
return pok and ok == true
end
function rejoinCurrent()
local id = game.JobId
if type(id) ~= "string" or id == "" then return false end
local browser = findServerBrowser()
if browser and tryBrowserTeleport(browser, id) then return true end
return tryDirectTeleport(id)
end
function rejoinServer()
if HopBusy then return end
HopBusy = true
local pok, ok = pcall(rejoinCurrent)
if not (pok and ok) then pcall(browserHop) end
HopBusy = false
end
