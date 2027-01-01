AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Armsel Protecta"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: CoD: MW Remastered, reloads, misfire, shoots anims: VOIN, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Shotguns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_protecta.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_protecta.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "shotgun"
SWEP.Slot           = 3
SWEP.SlotPos        = 294

SWEP.Primary.ClipSize       = 12
SWEP.Primary.DefaultClip    = 12
SWEP.Primary.Ammo           = "Buckshot"
SWEP.Primary.Damage         = 24
SWEP.Primary.NumShots       = 8
SWEP.Primary.Spread         = 0.044
SWEP.Primary.RPM            = 220
SWEP.Primary.Recoil         = 3.2
SWEP.Primary.DryFireSound   = "IWP.protecta.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = false
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.protecta.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.InsertReload           = true
SWEP.TubeFed                = true

SWEP.Ejects = {}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.045, -2.960, 0.413), Ang = Angle(0.004, -0.064, -0.000), Zoom = 1.15 },
}
SWEP.AimTime                = 0.32
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.2, PosScale = 1.4, AimPosScale = 0.21, AimRotScale = 1.2, Bounce = 0.75, Speed = 0.95, Shake = { Pitch = 0.5, Yaw = 0.6, Roll = 1.5, Freq = 18, Decay = 13 }, Pivot = Vector(3.04, 9.18, -1.91),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }

SWEP.Bodygroups = { mount = 0 }

SWEP.AttachmentSlots = {
    ammo = { Name = "Ammo", NoneName = "Buckshot", Attachments = { "iwp_ammo_slug" }, MenuAnchor = "b_wpn" },
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_ac10632", "iwp_eot", "iwp_microt1" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(-0.002, 1.258, 3.858), Ang = Angle(0.006, 0.000, 0.002) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.011, 2.921, 3.919), Ang = Angle(-0.000, 0.001, 0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.015, 1.483, 4.070), Ang = Angle(-0.001, 0.000, -0.000) },
        },
    },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a111.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-3.044, -3.376, 0.062), Ang = Angle(0.004, -0.064, -0.000), Lens = { Attachment = "lens", Radius = 0.852 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 8.893 } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a111.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-3.029, -3.217, 0.001), Ang = Angle(0.004, -0.064, -0.000), Lens = { Attachment = "lens", W = 1.503, H = 1.118 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 9.088 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a114.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-3.057, -2.960, -0.150), Ang = Angle(0.004, -0.064, -0.000), Lens = { Attachment = "lens", Radius = 0.348 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.571 } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet1", "b_wpn_bullet2", "b_wpn_bullet3", "b_wpn_bullet4", "b_wpn_bullet5", "b_wpn_bullet6", "b_wpn_bullet7", "b_wpn_bullet8", "b_wpn_bullet9", "b_wpn_bullet10", "b_wpn_bullet11", "b_wpn_bullet12" }
SWEP.PreviewHideBones       = { "^b_wpn_patron", "^b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_shotgun" }, supp = "iwp_fas_suppressed" }

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/protecta/protecta_shoot_muzzle_stereo.ogg", "iwp/shots/protecta/protecta_shoot_muzzle_stereo1.ogg", "iwp/shots/protecta/protecta_shoot_muzzle_stereo2.ogg", "iwp/shots/protecta/protecta_shoot_muzzle_stereo3.ogg", "iwp/shots/protecta/protecta_shoot_muzzle_stereo4.ogg" },
    ShotTail              = { "iwp/tails/protecta/protecta_shoot_muzzle_stereo.ogg", "iwp/tails/protecta/protecta_shoot_muzzle_stereo1.ogg", "iwp/tails/protecta/protecta_shoot_muzzle_stereo2.ogg", "iwp/tails/protecta/protecta_shoot_muzzle_stereo3.ogg", "iwp/tails/protecta/protecta_shoot_muzzle_stereo4.ogg" },
    CloseIndoor           = { "iwp/shots/protecta/indoor/stereo/protecta_shoot_muzzle_indoor_stereo.ogg", "iwp/shots/protecta/indoor/stereo/protecta_shoot_muzzle_indoor_stereo1.ogg", "iwp/shots/protecta/indoor/stereo/protecta_shoot_muzzle_indoor_stereo2.ogg", "iwp/shots/protecta/indoor/stereo/protecta_shoot_muzzle_indoor_stereo3.ogg", "iwp/shots/protecta/indoor/stereo/protecta_shoot_muzzle_indoor_stereo4.ogg" },
    ShotTailIndoor        = { "iwp/tails/protecta/indoor/stereo/protecta_shoot_muzzle_indoor_stereo.ogg", "iwp/tails/protecta/indoor/stereo/protecta_shoot_muzzle_indoor_stereo1.ogg", "iwp/tails/protecta/indoor/stereo/protecta_shoot_muzzle_indoor_stereo2.ogg", "iwp/tails/protecta/indoor/stereo/protecta_shoot_muzzle_indoor_stereo3.ogg", "iwp/tails/protecta/indoor/stereo/protecta_shoot_muzzle_indoor_stereo4.ogg" },
    Distant               = { "iwp/protecta/muzzle_protecta_mono_distant.ogg", "iwp/protecta/muzzle_protecta_mono_distant1.ogg", "iwp/protecta/muzzle_protecta_mono_distant2.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.protecta.close", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/protecta/protecta_close.ogg" })
sound.Add({ name = "IWP.protecta.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_slmp.ogg" })
sound.Add({ name = "IWP.protecta.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/protecta/protecta_empty.ogg" })
sound.Add({ name = "IWP.protecta.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_slmp.ogg" })
sound.Add({ name = "IWP.protecta.insert", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = { "iwp/protecta/protecta_load.ogg", "iwp/protecta/protecta_load1.ogg", "iwp/protecta/protecta_load2.ogg", "iwp/protecta/protecta_load3.ogg", "iwp/protecta/protecta_load4.ogg" } })
sound.Add({ name = "IWP.protecta.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/protecta/protecta_misfire.ogg" })
sound.Add({ name = "IWP.protecta.open", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/protecta/protecta_open.ogg" })
sound.Add({ name = "IWP.protecta.open_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/protecta/protecta_open_empty.ogg" })
sound.Add({ name = "IWP.protecta.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
