AddCSLuaFile()

ENT.Type 			=	"anim"
ENT.Base 			=	"base_gmodentity"
function ENT:OnRemove() end
function ENT:PhysicsUpdate() end
function ENT:PhysicsCollide(data,phys) end

if CLIENT then
	function ENT:Initialize() end
	function ENT:Think() end
	function ENT:Draw() self:DrawModel() end
	function ENT:IsTranslucent() return false end
end

if SERVER then

	function ENT:Touch( ent )
		if ( ent:IsValid() and ( ent:GetClass() == "trigger_hurt" or ent:GetClass() == "point_hurt" or ent:GetClass() == "*anomaly*" ) ) then
			self:EmitSound("ambient/fire/mtov_flame2.wav",100,90)

			local effectdata = EffectData()
			effectdata:SetOrigin(self.Entity:GetPos())
			effectdata:SetScale( 0.1 )
			util.Effect("HelicopterMegaBomb", effectdata)
				
			self:Remove()
		end
	end

	function ENT:Initialize()

		self:SetModel(Model("models/flaymi/anomaly/weapons/w_models/dev_bolt_bullet_w.mdl"))
		self:PhysicsInit( SOLID_VPHYSICS )
		self:SetMoveType( MOVETYPE_VPHYSICS )
		self:SetSolid( SOLID_VPHYSICS )
		self:DrawShadow( true )
		
		self:SetCollisionGroup( COLLISION_GROUP_WEAPON )
		self:SetNetworkedString("Owner", "World")
		
		local phys = self:GetPhysicsObject()
		
		if (phys:IsValid()) then
			phys:Wake()
		end
		
	end

	local exp
	function ENT:Think() self:Fire("kill", "", 10) end

end

function ENT:PhysicsCollide( data )
	if SERVER and data.Speed > 220 then
	self:EmitSound( "TFA_ANOMALY.GRENADE.PHYS" )
	end
end