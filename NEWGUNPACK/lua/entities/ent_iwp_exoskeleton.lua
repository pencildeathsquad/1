AddCSLuaFile()

ENT.Type         = "anim"
ENT.Base         = "base_anim"
ENT.PrintName    = "Exoskeleton"
ENT.Category     = "Sandstorm - IWP"
ENT.Spawnable    = true
ENT.IconOverride = "sandswep/hud/weapons/icon/weapon_iwp_exo_suit"
ENT.Model        = "models/iwp/exo_suit.mdl"

sound.Add({ name = "IWP.Exo.PutOn", channel = CHAN_AUTO, volume = 1, level = 60, sound = "iwp/exo/put_on.ogg" })

if CLIENT then return end

function ENT:Initialize()
    self:SetModel(self.Model)
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
    self:SetUseType(SIMPLE_USE)

    local phys = self:GetPhysicsObject()
    if IsValid(phys) then phys:Wake() end
end

function ENT:OnTakeDamage(dmg)
    self:TakePhysicsDamage(dmg)
end

function ENT:Use(ply)
    if self.Taken or not IsValid(ply) or not ply:IsPlayer() or ply.IWPExoWorn then return end

    self.Taken = true
    IWPExo.PutOn(ply, self.Wear)
    ply:EmitSound("IWP.Exo.PutOn")
    self:Remove()
end
