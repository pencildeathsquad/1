AddCSLuaFile()
DEFINE_BASECLASS("weapon_sand_base")

game.AddParticles("particles/sandswep_iwp.pcf")

SWEP.Base           = "weapon_sand_base"
SWEP.PrintName      = "I.W.P. Base"
SWEP.Category       = "Sandstorm - IWP"
SWEP.Spawnable      = false
SWEP.UIStyle        = "iwp"
SWEP.NoMagCheck     = true
SWEP.StagedReloads  = false

SWEP.OpenChambers   = false
SWEP.ReloadByRounds = false
SWEP.RotaryInsert   = false
SWEP.BeltLinkBones  = nil
SWEP.BurstRPM       = nil
SWEP.MeleeEnabled   = true
SWEP.SteadyWallReach = true
SWEP.FoldingScreen  = false

local INSERT_START = 1
local ONE_LEFT = { idle = true, draw = true, holster = true, sprint_in = true, sprint = true, sprint_out = true }
local STAB_WAIT, STAB_SWING, STAB_HIT = 0, 1, 2
local STAB_HOLSTER_SPEED = 1.7
local STAB_LENGTH, STAB_STRIKE = 0.61, 0.24
local SCREEN_FIRE_DELAY = 0.65

SWEP.Actions = {}
SWEP.Actions.melee = {
    Start = function(wep)
        local holster = wep:GetHolsterAnim()
        if not holster then return end

        wep:StowBipod(false)
        wep:ResetSprint()
        wep:SetAimState(false)
        wep:SetAimToggled(false)
        wep:SetBurstLeft(0)
        wep:SetFocusState(false)

        local away = wep:GetAnimLength(holster) / STAB_HOLSTER_SPEED
        local total = away + STAB_LENGTH
        wep:PlayAnim(holster, STAB_HOLSTER_SPEED)
        wep:SetIdleTime(0)
        wep:SetStabPhase(STAB_WAIT)
        wep:SetNextPrimaryFire(CurTime() + total)

        return total, away
    end,

    Event = function(wep)
        local knife = IWPKnives.Carried(wep:GetOwner())
        if wep:GetStabPhase() == STAB_WAIT then
            wep:SetStabPhase(STAB_SWING)
            wep:SetActionEvent(CurTime() + STAB_STRIKE)
            wep:EmitSound("IWP.knife.light")
            wep:GetOwner():DoAnimationEvent(ACT_HL2MP_GESTURE_RANGE_ATTACK_KNIFE)
            return
        end

        wep:SetStabPhase(STAB_HIT)
        IWPKnives.Strike(wep, knife.LightDamage, knife.Reach)
    end,

    Finish = function(wep) wep:DrawAfterStab() end,
    Stop = function(wep) wep:SetStabPhase(STAB_WAIT) end,
}

function SWEP:MuzzleAttachmentName()
    return self:GetGLDef() and "muzzle_long" or "muzzle"
end

function SWEP:SetupDataTables()
    BaseClass.SetupDataTables(self)
    self:NetworkVar("Int", 15, "ReloadFrom")
    self:NetworkVar("Int", 21, "PullShots")
    self:NetworkVar("Int", 13, "StabPhase")
    self:NetworkVar("Bool", 21, "ScreenFolded")
end

function SWEP:IsStabbing()
    return self:GetStabPhase() ~= STAB_WAIT and self:IsInAction("melee")
end

function SWEP:DrawAfterStab()
    self:SetStabPhase(STAB_WAIT)

    local name = self:IsBoltLocked() and self:HasAnim("draw_empty") and "draw_empty" or "draw"
    local commit, length = self:GetAnimCommit(name)
    if not self:PlayAnim(name) then return end

    self:SetNextPrimaryFire(CurTime() + commit)
    self:BeginAction("draw", commit)
    self:StartSoundSet("deploy", length)
end

function SWEP:InHyperburst()
    if not self.BurstRPM then return false end

    local mode = self:GetFireMode()
    if mode == "burst" then return true end

    return mode == "auto" and self:GetTriggerHeld() and self:GetPullShots() < self.BurstCount - 1
end

function SWEP:GetRPM()
    if self:InHyperburst() then return self.BurstRPM end

    return BaseClass.GetRPM(self)
end

function SWEP:PrimaryAttack()
    if self.BurstRPM and not self:GetTriggerHeld() then self:SetPullShots(0) end

    return BaseClass.PrimaryAttack(self)
end

function SWEP:FireShot()
    BaseClass.FireShot(self)
    if self.BurstRPM then self:SetPullShots(math.min(self:GetPullShots() + 1, self.BurstCount)) end
end

function SWEP:IsBoltLocked()
    if self.BoltAction or self.OpenChambers then return self:Clip1() <= 0 end

    return BaseClass.IsBoltLocked(self)
end

function SWEP:StartReload()
    if self.ReloadByRounds and not self:IsReloading() then self:SetReloadFrom(self:Clip1()) end

    return BaseClass.StartReload(self)
end

function SWEP:CycleFireMode()
    if not self.FoldingScreen then return BaseClass.CycleFireMode(self) end
    if not self:CanSwitchFireMode() or self:GetSprintProgress() > 0 then return end

    local ct = CurTime()
    if self:GetNextPrimaryFire() > ct then return end

    local folded = self:GetScreenFolded()
    local name = folded and "screen_out" or "screen_in"
    if not self:PlayAnim(name) then return end

    local length = self:GetAnimLength(name)
    self:SetScreenFolded(not folded)
    self:SetNextPrimaryFire(ct + SCREEN_FIRE_DELAY)
    self:SetNextSecondaryFire(ct + length)
    self:BeginAction("fireselect", length)
    self:StartSoundSet(name, length)
end

local function LastShotSounds(sounds)
    return setmetatable({}, { __index = function(_, role) return sounds["Last" .. role] or role ~= "Mech" and sounds[role] or nil end })
end

function SWEP:PlayFireSounds(clipAfter)
    if clipAfter > 0 then return BaseClass.PlayFireSounds(self, clipAfter) end

    local sounds = self.FireSounds
    self.FireSounds = LastShotSounds(sounds)
    BaseClass.PlayFireSounds(self, clipAfter)
    self.FireSounds = sounds

    if self:IsSuppressed() then return end

    local click = sounds[self:IsIndoors() and "LastClickIndoor" or "LastClick"]
    if click then self:EmitShotLayer(click, sounds.CloseLevel, 100, 1, self:NextShotChannel(), "LastClick") end
end

function SWEP:GetAnimEntry(name)
    if self.FoldingScreen and self:GetScreenFolded() then
        local entry = BaseClass.GetAnimEntry(self, name .. "_folded")
        if entry then return entry end
    end

    if self.ReloadByRounds and (name == "reload" or name == "reload_empty") then
        local left = self:IsReloading() and self:GetReloadFrom() or self:Clip1()
        name = "reload_" .. math.Clamp(left, 0, self.Primary.ClipSize - 1)
    end

    if self.OpenChambers and ONE_LEFT[name] and self:Clip1() == 1 then
        local entry = BaseClass.GetAnimEntry(self, name .. "_one")
        if entry then return entry end
    end

    return BaseClass.GetAnimEntry(self, name)
end

function SWEP:PoolsAmmo()
    if (self.Launcher or self.OpenChambers) and not self.Rocket then return true end

    return BaseClass.PoolsAmmo(self)
end

function SWEP:ChamberBonus()
    if not self.ChamberRound and not self.BoltAction then return 0 end

    return BaseClass.ChamberBonus(self)
end

function SWEP:InsertAnimVariant(name)
    if not self.RotaryInsert or name ~= "insert" then return name end

    local slot = math.Clamp(self:Clip1() + 1, 1, self.Primary.ClipSize)
    return (self:GetInsertPhase() == INSERT_START and "insert_first_cyl" or "insert_cyl") .. slot
end

function SWEP:GetLoadedMagRounds()
    if self.BeltLinkBones then return BaseClass.GetLoadedMagRounds(self) * self.BeltLinkBones end
    if self.InsertReload and not self.ChamberRound and not self.BoltAction then return self:Clip1() end
    if self.ClipRounds then return math.min(self.ClipRounds, self:Clip1() + self:GetSpareRounds()) end
    if not self.OpenChambers then return BaseClass.GetLoadedMagRounds(self) end

    local clip = self:Clip1()
    if not self:IsReloading() then return clip end

    local entry = self:GetCurrentReloadEntry()
    local swap = istable(entry) and entry.ShowMagAt
    if not swap then return self:GetMagSize() end
    if self:GetReloadAnimTime() < swap then return clip end

    return self:GetFreshMagRounds()
end

function SWEP:LaunchGrenade(owner, ...)
    BaseClass.LaunchGrenade(self, owner, ...)

    for _, nade in ipairs(ents.FindByClass("sandswep_40mm")) do
        local phys = nade:GetOwner() == owner and nade:GetPhysicsObject()
        if IsValid(phys) then phys:SetDamping(0, 0) end
    end
end

if SERVER then return end

local SHELL, SLUG = "models/weapons/iwp/casings/12ga.mdl", "models/weapons/iwp/casings/12ga_blue.mdl"

local function PickCasings(wep)
    local ammo = wep:GetAmmoDef()
    local model = ammo and ammo.ViewSkin == 1 and SLUG or SHELL

    for _, eject in ipairs(wep.Ejects or {}) do
        if eject.Model == SHELL or eject.Model == SLUG then eject.Model = model end
    end
end

function SWEP:EjectCasingClient()
    PickCasings(self)
    BaseClass.EjectCasingClient(self)
end

function SWEP:EjectLiveRoundClient(field)
    PickCasings(self)
    BaseClass.EjectLiveRoundClient(self, field)
end

hook.Add("SandSwep_MuzzleFlash", "IWP_BarrelSmoke", function(wep, _, fp)
    if wep.Base ~= "weapon_iwp_base" or wep.GaussTrail then return end

    timer.Create("IWP_BarrelSmoke" .. wep:EntIndex(), 0.6, 1, function()
        local owner = IsValid(wep) and wep:GetOwner()
        if not IsValid(owner) or owner:GetActiveWeapon() ~= wep then return end
        if CurTime() < (wep.NextBarrelSmoke or 0) then return end

        wep.NextBarrelSmoke = CurTime() + 2.5
        SandSwepFX.Play(wep, "iwp_fas_barrel_smoke", fp)
    end)
end)

local function PlaysReload(wep)
    local vm = LocalPlayer():GetViewModel()
    if wep:GetIdleTime() <= CurTime() or not IsValid(vm) then return false end

    return string.find(SandSwep.SequenceName(vm, vm:GetSequence()) or "", "reload", 1, true) ~= nil
end

hook.Add("PostRender", "IWP_SteadyWallReach", function()
    local ply = LocalPlayer()
    local wep = IsValid(ply) and ply:GetActiveWeapon()
    if not IsValid(wep) or not wep.SteadyWallReach then return end

    if wep.heldReach and PlaysReload(wep) then
        wep._wallReach = wep.heldReach
    else
        wep.heldReach = wep._wallReach
    end
end)

local stab = {}

local function RemoveStab()
    if IsValid(stab.hands) then stab.hands:Remove() end
    if IsValid(stab.knife) then stab.knife:Remove() end
    stab = {}
end

local function MakeStab(model, source)
    if IsValid(stab.knife) and IsValid(stab.hands) and stab.model == model and stab.handModel == source:GetModel() then return end

    RemoveStab()
    local knife = ClientsideModel(model, RENDERGROUP_VIEWMODEL)
    local hands = ClientsideModel(source:GetModel(), RENDERGROUP_VIEWMODEL)
    if not IsValid(knife) or not IsValid(hands) then return end

    knife:SetNoDraw(true)
    hands:SetNoDraw(true)
    hands:SetParent(knife)
    hands:AddEffects(EF_BONEMERGE)
    hands.GetPlayerColor = function() return LocalPlayer():GetPlayerColor() end
    knife:ResetSequence(knife:LookupSequence("stab"))
    stab = { knife = knife, hands = hands, model = model, handModel = source:GetModel() }
end

local function DrawStab(wep, ply)
    local source = ply:GetHands()
    if not IsValid(source) then return end

    MakeStab(IWPKnives.Carried(ply).ViewModel, source)
    local knife, hands = stab.knife, stab.hands
    if not IsValid(knife) then return end

    local pos, ang = EyePos(), EyeAngles()
    knife:SetPos(pos)
    knife:SetAngles(ang)
    knife:SetCycle(math.Clamp((CurTime() - wep.StabSeenAt) / STAB_LENGTH, 0, 0.999))
    knife:SetupBones()

    hands:SetSkin(source:GetSkin())
    for i = 0, source:GetNumBodyGroups() - 1 do hands:SetBodygroup(i, source:GetBodygroup(i)) end
    hands:SetPos(pos)
    hands:SetAngles(ang)
    hands:SetupBones()

    knife:DrawModel()
    hands:DrawModel()
end

function SWEP:PreDrawViewModel(vm, wep, ply)
    if not self:IsStabbing() then
        self.StabSeenAt = nil
        return BaseClass.PreDrawViewModel(self, vm, wep, ply)
    end

    self.StabSeenAt = self.StabSeenAt or CurTime()
    DrawStab(self, LocalPlayer())
    return true
end
