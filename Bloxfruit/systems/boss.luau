return function(ctx)
local RunService = game:GetService("RunService")
local State = ctx.State
local Movement = ctx.Movement
local SeasCfg = ctx.Config.Seas

local BossSys = {
    BossSeaId = 1,
    BossNames = {},
    SelectedBosses = {},
}

local function cleanMobName(n)
    return (tostring(n):gsub("%s*%[Lv%.?%s*%d+%]", ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function normBossName(n)
    return (cleanMobName(n):lower():gsub("^the%s+", ""):gsub("%s*%[.-%]", ""))
end

function BossSys.init(defaultSea)
    BossSys.BossSeaId = SeasCfg.BossSeaIds[game.PlaceId] or defaultSea or 1
    table.clear(BossSys.BossNames)
    for _, entry in ipairs(SeasCfg.BossSeaList[BossSys.BossSeaId] or {}) do
        BossSys.BossNames[#BossSys.BossNames + 1] = entry[1]
    end
end

function BossSys.setSelection(list)
    table.clear(BossSys.SelectedBosses)
    for _, name in ipairs(list) do
        for _, valid in ipairs(BossSys.BossNames) do
            if valid == name then BossSys.SelectedBosses[name] = true end
        end
    end
end

function BossSys.findSelectedBoss()
    local root = State.getCharacterRoot()
    local enemies = workspace:FindFirstChild("Enemies")
    if not root or not enemies then return nil end
    local best, bestDist = nil, math.huge
    for _, mob in ipairs(enemies:GetChildren()) do
        if mob:IsA("Model") and State.isAlive(mob) then
            local want = normBossName(mob.Name)
            local matched = false
            for _, entry in ipairs(SeasCfg.BossSeaList[BossSys.BossSeaId] or {}) do
                if BossSys.SelectedBosses[entry[1]] then
                    for _, alias in ipairs(entry) do
                        if normBossName(alias) == want then matched = true break end
                    end
                end
                if matched then break end
            end
            if matched then
                local part = State.getHitPart(mob)
                if part then
                    local d = (part.Position - root.Position).Magnitude
                    if d < bestDist then best, bestDist = mob, d end
                end
            end
        end
    end
    return best
end

function BossSys.loop(myRun)
    local cfg = State.Cfg
    while State.Flags.Boss and myRun == State.Runs.Boss do
        local ok, err = pcall(function()
            if State.Flags.Farm then task.wait(0.5) return end
            local boss = BossSys.findSelectedBoss()
            local root = State.getCharacterRoot()
            local part = boss and State.getHitPart(boss)
            if not (boss and part and root) then
                State.Target.Mob = nil
                if root then Movement.ensureHoverVelocity(root) end
                task.wait(0.3)
                return
            end
            State.Target.Mob = boss
            State.Target.Name, State.Target.Pos = nil, nil
            local hoverPos = part.Position + Vector3.new(cfg.FarmOffsetX, cfg.FarmHeightOffset, cfg.FarmOffsetZ)
            local _, yaw, _ = root.CFrame:ToEulerAnglesYXZ()
            local hoverCF = CFrame.new(hoverPos) * CFrame.Angles(0, yaw, 0)
            if (root.Position - hoverPos).Magnitude > 4 then
                Movement.travelTo(myRun, hoverCF, function()
                    return not State.Flags.Boss or myRun ~= State.Runs.Boss or State.Flags.Farm or not State.isAlive(boss)
                end)
            elseif not Movement.IsTweening then
                Movement.ensureHoverVelocity(root)
                root.CFrame = hoverCF
                Movement.updateHoverPosition(root)
            end
        end)
        if not ok then warn("[Crystal] boss loop error:", err) task.wait(1) end
        RunService.Heartbeat:Wait()
    end
    if myRun == State.Runs.Boss then
        if not State.Flags.Farm then State.Target.Mob = nil end
        if not State.Flags.Farm and not State.Flags.SecondSea then Movement.stopTween() end
    end
end

ctx.Boss = BossSys
return BossSys
end
