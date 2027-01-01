local HIT = "sandswep_iwp_gauss_hit"
local FOLDER = "models/weapons/iwp/fx/"
local MAX_TRAILS = 8
local RANGE = 32768
local CORE_TIME, BOLT_TIME, GLOW_TIME = 0.14, 0.45, 0.8
local FLICKER = 0.045
local BOLT_LENGTH = 220
local LIGHT_KEY = 0x5E00

local beamMat = Material(FOLDER .. "gauss_beam")
local boltMats = {}
for i = 1, 4 do boltMats[i] = Material(FOLDER .. "gauss_bolt" .. i) end

local CORE, BOLT, GLOW = Color(235, 244, 255), Color(170, 205, 255), Color(70, 125, 255)
local trails = {}
local trace = { mask = MASK_SHOT }
local barrels = setmetatable({}, { __mode = "k" })

local function TrackBarrel(vm, ply, wep)
    if not IsValid(wep) or not wep.GaussTrail then return end
    if ply ~= LocalPlayer() or vm ~= ply:GetViewModel(0) then return end

    local id = vm:LookupAttachment("muzzle")
    local att = id and id > 0 and vm:GetAttachment(id)
    if not att then return end

    local view = SandSwep.VMView.ViewInfo(wep, true)
    local pos = SandSwep.VMView.ToWorld(att.Pos, view)
    barrels[wep] = WorldToLocal(pos, angle_zero, view.origin, view.ang)
end

hook.Add("PostDrawViewModel", "IWP_GaussBarrel", TrackBarrel)
hook.Add("PostDrawPlayerHands", "IWP_GaussBarrel", function(_, vm, ply, wep) TrackBarrel(vm, ply, wep) end)

local function StartAtBarrel(trail)
    if trail.placed then return end
    trail.placed = true

    local wep = trail.wep
    if not IsValid(wep) or not barrels[wep] then return end

    local ply = LocalPlayer()
    if ply:GetActiveWeapon() ~= wep or ply:ShouldDrawLocalPlayer() then return end

    trail.from = LocalToWorld(barrels[wep], angle_zero, MainEyePos(), MainEyeAngles())
end

local function HitLight(pos)
    local light = DynamicLight(LIGHT_KEY + math.random(0, 15))
    if not light then return end

    light.pos = pos
    light.r, light.g, light.b = GLOW.r, GLOW.g, GLOW.b
    light.brightness = 4
    light.size = 320
    light.decay = 640
    light.dietime = CurTime() + 0.5
end

hook.Add("SandSwep_MuzzleFlash", "IWP_GaussTrail", function(wep, pos, fp)
    if not wep.GaussTrail then return end

    local owner = wep:GetOwner()
    if not IsValid(owner) then return end

    local source, dir = wep:GetBarrelShot()
    trace.start = source
    trace.endpos = source + dir * RANGE
    trace.filter = owner
    local tr = util.TraceLine(trace)

    if #trails >= MAX_TRAILS then table.remove(trails, 1) end
    trails[#trails + 1] = { wep = fp and wep or nil, from = Vector(pos), to = tr.HitPos, born = CurTime(), seed = math.random(0, 3), shift = math.Rand(0, 1) }

    if not tr.Hit or tr.HitSky then return end

    PrecacheParticleSystem(HIT)
    ParticleEffect(HIT, tr.HitPos + tr.HitNormal, tr.HitNormal:Angle())
    HitLight(tr.HitPos + tr.HitNormal * 8)
end)

local STOPS = { { 0, 0.12 }, { 40, 0.35 }, { 160, 1 } }

local function DrawTrail(trail, material, width, color, alpha, shift)
    local way = trail.to - trail.from
    local length = way:Length()
    if length < 1 then return end
    way:Div(length)

    color.a = math.Clamp(alpha, 0, 1) * 255
    render.SetMaterial(material)
    render.StartBeam(#STOPS + 1)
    for _, stop in ipairs(STOPS) do
        local at = math.min(stop[1], length)
        render.AddBeam(trail.from + way * at, width * stop[2], shift + at / BOLT_LENGTH, color)
    end
    render.AddBeam(trail.to, width, shift + length / BOLT_LENGTH, color)
    render.EndBeam()
end

hook.Add("PostDrawTranslucentRenderables", "IWP_GaussTrail", function(depth, sky)
    if depth or sky or #trails == 0 then return end

    local now = CurTime()
    for i = #trails, 1, -1 do
        local trail = trails[i]
        local age = now - trail.born
        if age >= GLOW_TIME or age < 0 then
            table.remove(trails, i)
            continue
        end

        StartAtBarrel(trail)

        local glow = 1 - age / GLOW_TIME
        DrawTrail(trail, beamMat, 9 + 9 * (1 - glow), GLOW, glow * glow, 0)

        if age < BOLT_TIME then
            local step = math.floor(age / FLICKER)
            DrawTrail(trail, boltMats[(step + trail.seed) % 4 + 1], 14, BOLT, 1 - age / BOLT_TIME, trail.shift + step * 0.37)
        end

        if age < CORE_TIME then
            local core = 1 - age / CORE_TIME
            DrawTrail(trail, beamMat, 1.5 + 4 * core, CORE, core, 0)
        end
    end
end)
