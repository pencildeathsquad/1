AddCSLuaFile()
DEFINE_BASECLASS("weapon_sand_base")

SWEP.Base           = "weapon_sand_base"
SWEP.PrintName      = "I.W.P. Medical Base"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Medical"
SWEP.Spawnable      = false
SWEP.IsIWPMedical   = true
SWEP.NoMagCheck     = true

SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "slam"
SWEP.Slot           = 5
SWEP.DrawCrosshair  = false
SWEP.AutoSwitchTo   = false
SWEP.AutoSwitchFrom = false

SWEP.Primary.ClipSize      = 1
SWEP.Primary.DefaultClip   = 1
SWEP.Primary.Automatic     = false
SWEP.Primary.Ammo          = "none"

SWEP.FireModes       = { "semi" }
SWEP.DefaultFireMode = "semi"
SWEP.ChamberRound    = false
SWEP.ShellModel      = ""
SWEP.StartingMags    = 0
SWEP.IdleFidgetTime  = 0
SWEP.HolsterSound    = "SandSwep.SS.Holster_Sidearm_1p"
SWEP.SprintPos       = Vector(1, -2, -3)
SWEP.SprintAng       = Angle(-12, 20, -8)
SWEP.CameraAnimScale = 0.5

SWEP.UseTime         = 3
SWEP.EffectTime      = 2

function SWEP:SetupDataTables()
    BaseClass.SetupDataTables(self)
    self:NetworkVar("Float", 0, "UseEnd")
    self:NetworkVar("Float", 1, "EffectAt")
    self:NetworkVar("Bool", 30, "ExoArm")
end

local CLIPS = { draw = { Seq = "draw" }, idle = { Seq = "idle" }, use = { Seq = "use" }, holster = { Seq = "holster" } }
local EXO_CLIPS = { draw = { Seq = "exo_draw" }, idle = { Seq = "exo_idle" }, use = { Seq = "exo_use" }, holster = { Seq = "exo_holster" } }

function SWEP:GetAnimEntry(name)
    return (self:GetExoArm() and EXO_CLIPS or CLIPS)[name]
end

function SWEP:WantsExoArm()
    return self.Exo ~= nil and IWPExo.HasArmComputer(self:GetOwner())
end

function SWEP:GetUseStat(name)
    return (self:GetExoArm() and self.Exo or self)[name]
end

function SWEP:CountCharges() return self:Clip1() end
function SWEP:GetMagSize() return self.Primary.ClipSize end
function SWEP:GetRoundsInMag() return self:Clip1() end
function SWEP:GetMags() return {} end
function SWEP:IsChambered() return true end
function SWEP:IsBoltLocked() return false end
function SWEP:AbsorbReserveAmmo() end
function SWEP:EquipAmmo() end
function SWEP:CanAim() return false end
function SWEP:CanStartReload() return false end
function SWEP:SecondaryAttack() end

function SWEP:Resupply()
    self:SetClip1(self.Primary.ClipSize)
end

function SWEP:IsUsing()
    return self:GetUseEnd() > 0
end

function SWEP:IsActionBusy()
    return self:IsUsing() or BaseClass.IsActionBusy(self)
end

function SWEP:WantsSprint(owner)
    return not self:IsUsing() and BaseClass.WantsSprint(self, owner)
end

function SWEP:StartAction(name, ...)
    if self:IsUsing() then return false end

    return BaseClass.StartAction(self, name, ...)
end

function SWEP:StopUseSound()
    if self.UseSound then self:StopSound(self.UseSound) end
    if self.Exo then self:StopSound(self.Exo.UseSound) end
end

function SWEP:StopUse()
    self:StopUseSound()
    self:SetUseEnd(0)
    self:SetEffectAt(0)
end

function SWEP:Deploy()
    self:StopUse()
    self:SetExoArm(self:WantsExoArm())

    return BaseClass.Deploy(self)
end

function SWEP:PrimaryAttack()
    if self:IsUsing() or self:IsHolstering() or self:Clip1() <= 0 then return end
    if not self:PlayAnim("use") then return end

    local now = CurTime()
    self:SetIdleTime(0)
    local length = self:GetUseStat("UseTime")
    self:EmitSound(self:GetUseStat("UseSound"))
    self:SetUseEnd(now + length)
    self:SetEffectAt(now + self:GetUseStat("EffectTime"))
    self:SetNextPrimaryFire(now + length)
end

function SWEP:Think()
    BaseClass.Think(self)
    if self:IsHolstering() then return end

    local now, effect = CurTime(), self:GetEffectAt()
    if not self:IsUsing() then
        if self:GetExoArm() ~= self:WantsExoArm() then
            self:SetExoArm(not self:GetExoArm())
            self:PlayAnim("draw")
            self:SetNextPrimaryFire(now + self:GetAnimLength("draw"))
        end
        return
    end

    if effect > 0 and now >= effect then
        self:SetEffectAt(0)
        self:SetClip1(math.max(self:Clip1() - 1, 0))
        if SERVER then IWPMedical.Apply(self:GetOwner(), self:GetClass(), self.Effect) end
    end

    if now < self:GetUseEnd() then return end

    self:SetUseEnd(0)
    if self:Clip1() > 0 then
        self:PlayAnim("draw")
        self:SetNextPrimaryFire(now + self:GetAnimLength("draw"))
    elseif SERVER then
        self:PutAway()
    end
end

function SWEP:PutAway()
    local owner = self:GetOwner()
    local last = owner:GetPreviousWeapon()
    if IsValid(last) and last ~= self and last:IsWeapon() and last:GetOwner() == owner then
        owner:SelectWeapon(last:GetClass())
    else
        self:Discard()
    end
end

function SWEP:Discard()
    timer.Simple(0, function()
        if not IsValid(self) then return end

        local owner = self:GetOwner()
        if IsValid(owner) and owner:IsPlayer() then
            owner:StripWeapon(self:GetClass())
        else
            self:Remove()
        end
    end)
end

function SWEP:WantsHolsterAnim(wep)
    return self:Clip1() > 0 and BaseClass.WantsHolsterAnim(self, wep)
end

function SWEP:Holster(wep)
    self:StopUse()

    local done = BaseClass.Holster(self, wep)
    if done and SERVER and self:Clip1() <= 0 then self:Discard() end
    return done
end

function SWEP:OnRemove()
    self:StopUseSound()
    BaseClass.OnRemove(self)
end
