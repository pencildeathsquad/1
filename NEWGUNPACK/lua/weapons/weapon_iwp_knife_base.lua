AddCSLuaFile()
DEFINE_BASECLASS("weapon_sand_base")

SWEP.Base           = "weapon_sand_base"
SWEP.PrintName      = "I.W.P. Knife Base"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Melee"
SWEP.Spawnable      = false
SWEP.NoMagCheck     = true

SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "knife"
SWEP.Slot           = 0
SWEP.DrawCrosshair  = false

SWEP.Primary.ClipSize      = -1
SWEP.Primary.DefaultClip   = -1
SWEP.Primary.Automatic     = true
SWEP.Primary.Ammo          = "none"
SWEP.Secondary.ClipSize    = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic   = true
SWEP.Secondary.Ammo        = "none"

SWEP.FireModes       = { "semi" }
SWEP.DefaultFireMode = "semi"
SWEP.ChamberRound    = false
SWEP.ShellModel      = ""
SWEP.StartingMags    = 0
SWEP.IdleFidgetTime  = 0
SWEP.CameraAnimScale = 0.5

SWEP.LightDamage     = 50
SWEP.HeavyDamage     = 75
SWEP.LightHitTime    = 0.24
SWEP.HeavyHitTime    = 0.44
SWEP.Reach           = 67

local CLIPS = {}
for _, name in ipairs({ "draw", "holster", "idle", "sprint_in", "sprint", "sprint_out", "light", "heavy" }) do
    CLIPS[name] = { Seq = name }
end

function SWEP:SetupDataTables()
    BaseClass.SetupDataTables(self)
    self:NetworkVar("Float", 0, "SwingEnd")
    self:NetworkVar("Float", 1, "StrikeAt")
    self:NetworkVar("Bool", 9, "HeavySwing")
end

function SWEP:GetAnimEntry(name)
    return CLIPS[name]
end

function SWEP:CountCharges() return "" end
function SWEP:GetMagSize() return 1 end
function SWEP:GetRoundsInMag() return 1 end
function SWEP:GetMags() return {} end
function SWEP:IsChambered() return true end
function SWEP:IsBoltLocked() return false end
function SWEP:AbsorbReserveAmmo() end
function SWEP:EquipAmmo() end
function SWEP:Resupply() end
function SWEP:CanAim() return false end
function SWEP:CanStartReload() return false end

function SWEP:IsSwinging()
    return self:GetSwingEnd() > CurTime()
end

function SWEP:IsActionBusy()
    return self:IsSwinging() or BaseClass.IsActionBusy(self)
end

function SWEP:WantsSprint(owner)
    return not self:IsSwinging() and BaseClass.WantsSprint(self, owner)
end

function SWEP:StartAction(name, ...)
    if self:IsSwinging() then return false end

    return BaseClass.StartAction(self, name, ...)
end

function SWEP:StopSwing()
    self:SetSwingEnd(0)
    self:SetStrikeAt(0)
end

function SWEP:Deploy()
    self:StopSwing()

    return BaseClass.Deploy(self)
end

function SWEP:Holster(wep)
    self:StopSwing()

    return BaseClass.Holster(self, wep)
end

function SWEP:Swing(heavy)
    if self:IsSwinging() or self:IsHolstering() or self:GetSprintProgress() > 0 then return end

    local now, name = CurTime(), heavy and "heavy" or "light"
    if now < self:GetNextPrimaryFire() or not self:PlayAnim(name) then return end

    local done = now + self:GetAnimLength(name)
    self:SetHeavySwing(heavy)
    self:SetStrikeAt(now + (heavy and self.HeavyHitTime or self.LightHitTime))
    self:SetSwingEnd(done)
    self:SetNextPrimaryFire(done)
    self:SetNextSecondaryFire(done)
    self:EmitSound("IWP.knife." .. name)
    self:GetOwner():SetAnimation(PLAYER_ATTACK1)
end

function SWEP:PrimaryAttack()
    self:Swing(false)
end

function SWEP:SecondaryAttack()
    self:Swing(true)
end

function SWEP:Think()
    BaseClass.Think(self)

    local strike = self:GetStrikeAt()
    if strike <= 0 or CurTime() < strike then return end

    self:SetStrikeAt(0)
    IWPKnives.Strike(self, self:GetHeavySwing() and self.HeavyDamage or self.LightDamage, self.Reach)
end
