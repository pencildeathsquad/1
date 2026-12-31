DEFINE_BASECLASS("tfa_gun_base")
SWEP.Base					= "tfa_ins2_nade_base"
SWEP.Category				= "S.T.A.L.K.E.R. Anomaly" --The category.  Please, just choose something generic or something I've already done if you plan on only doing like one swep..
SWEP.Manufacturer = nil --Gun Manufactrer (e.g. Hoeckler and Koch )
SWEP.Author				= "Flaymi" --Author Tooltip
SWEP.Contact				= "" --Contact Info Tooltip
SWEP.Purpose				= "" --Purpose Tooltip
SWEP.Instructions				= "" --Instructions Tooltip
SWEP.Spawnable				= true -- INSTALL SHARED PARTS
SWEP.AdminSpawnable			= true --Can an adminstrator spawn this?  Does not tie into your admin mod necessarily, unless its coded to allow for GMod's default ranks somewhere in its code.  Evolve and ULX should work, but try to use weapon restriction rather than these.
SWEP.DrawCrosshair			= false		-- Draw the crosshair?
SWEP.DrawCrosshairIS = false --Draw the crosshair in ironsights?
SWEP.PrintName				= "Болт"
SWEP.Slot				= 4			-- Slot in the weapon selection menu.  Subtract 1, as this starts at 0.
SWEP.SlotPos				= 73			-- Position in the slot
SWEP.AutoSwitchTo			= true		-- Auto switch to if we pick it up
SWEP.AutoSwitchFrom			= true		-- Auto switch from if you pick up a better weapon
SWEP.Weight				= 30	
SWEP.SelectiveFire = false

SWEP.ViewModel			= "models/flaymi/anomaly/weapons/v_models/dev_bolt.mdl" --Viewmodel path
SWEP.ViewModelFOV			= 55		-- This controls how big the viewmodel looks.  Less is more.
SWEP.ViewModelFlip			= false		-- Set this to true for CSS models, or false for everything else (with a righthanded viewmodel.)
SWEP.UseHands = true --Use gmod c_arms system.
SWEP.VMPos = Vector(0,0,0) --The viewmodel positional offset, constantly.  Subtract this from any other modifications to viewmodel position.
SWEP.VMAng = Vector(0,0,0) --The viewmodel angular offset, constantly.   Subtract this from any other modifications to viewmodel angle.
SWEP.VMPos_Additive = true --Set to false for an easier time using VMPos. If true, VMPos will act as a constant delta ON TOP OF ironsights, run, whateverelse
SWEP.CenteredPos = nil --The viewmodel positional offset, used for centering.  Leave nil to autodetect using ironsights.
SWEP.CenteredAng = nil --The viewmodel angular offset, used for centering.  Leave nil to autodetect using ironsights.
SWEP.Bodygroups_V = nil --{
	--[0] = 1,
	--[1] = 4,
	--[2] = etc.
--}

SWEP.WorldModel			= "models/flaymi/anomaly/weapons/w_models/dev_bolt_w.mdl" -- Weapon world model path
SWEP.Bodygroups_W = nil --{
--[0] = 1,
--[1] = 4,
--[2] = etc.
--}
SWEP.HoldType = "grenade" -- This is how others view you carrying the weapon. Options include:
-- normal melee melee2 fist knife smg ar2 pistol rpg physgun grenade shotgun crossbow slam passive
-- You're mostly going to use ar2, smg, shotgun or pistol. rpg and crossbow make for good sniper rifles
SWEP.Offset = {
	Pos = {
		Up = -1,
		Right = 1.5,
		Forward = 3.5
	},
	Ang = {
		Up = 0,
		Right = -15,
		Forward = 180
	},
	Scale = 1
} --Procedural world model animation, defaulted for CS:S purposes.

SWEP.Primary.RPM				= 30
SWEP.Primary.ClipSize			= 1
SWEP.Primary.DefaultClip		= 1
SWEP.Primary.Automatic			= false
SWEP.Primary.Ammo				= "none"
SWEP.Primary.Round 			= ("anomaly_bolt")
SWEP.Velocity = 750
SWEP.Velocity_Underhand = 400
SWEP.Delay = 0.23
SWEP.DelayCooked = 0.24
SWEP.Delay_Underhand = 0.245
SWEP.CookStartDelay = 1
SWEP.UnderhandEnabled = true
SWEP.CookingEnabled = true
SWEP.CookTimer = 3.2

SWEP.Sprint_Mode 				= TFA.Enum.LOCOMOTION_ANI

SWEP.SprintAnimation = {
	["loop"] = {
		["type"] = TFA.Enum.ANIMATION_SEQ,
		["value"] = "anm_idle_sprint",
		["is_idle"] = true
	}
}

SWEP.InspectPos = Vector(10, -6, -3)
SWEP.InspectAng = Vector(20, 35, 5)
SWEP.RunSightsPos = Vector(0, -10, -10)
SWEP.RunSightsAng = Vector(0, 0, 0)

function SWEP:DoAmmoCheck()
      
      if self:Clip1() <= 0 then
		if self:Ammo1() <= 0 then
			timer.Simple(0, function()
				if IsValid(self) and self:OwnerIsValid() and SERVER then
					self:GetOwner():StripWeapon(self:GetClass())
				end
			end)
		end
	end
      
end

function SWEP:Think2()
	BaseClass.Think2(self)
      if self.DestructTime <= CurTime() and self:GetNW2Bool( "Cooking", false ) then
            self:SelfDestruct()
      end
	if self.NextThrowTime <= CurTime() and not self:GetOwner():KeyDown(IN_ATTACK) and not self:GetOwner():KeyDown(IN_ATTACK2) then
		self:Throw()
	end
      if self.ThrowTime <= CurTime() then
            self:ShootBulletInformation()
            self.ThrowTime = math.huge
      end
      if self.ThirdPersonThrowAnimTime <= CurTime() then
            self:GetOwner():SetAnimation(PLAYER_ATTACK1)
            self.ThirdPersonThrowAnimTime = math.huge
      end
        if self.ResetTime <= CurTime() then
            self:Deploy()
      end
end

function SWEP:ChooseIdleAnim( ... )
	if self:GetNW2Bool( "Pulling", false ) then return end
	BaseClass.ChooseIdleAnim( self, ... )
end

function SWEP:CanStartThrow()
	if self:GetNW2Bool( "Pulling", false ) or not self:CanPrimaryAttack() then return false end
	return true
end