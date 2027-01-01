AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Saiga-12M"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, reloads anims: Roozban, other anims: Strifer; adapted by Roozban"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Shotguns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_saiga12m.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_saiga12m.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "shotgun"
SWEP.Slot           = 3
SWEP.SlotPos        = 297

SWEP.Primary.ClipSize       = 10
SWEP.Primary.DefaultClip    = 10
SWEP.Primary.Ammo           = "Buckshot"
SWEP.Primary.Damage         = 24
SWEP.Primary.NumShots       = 8
SWEP.Primary.Spread         = 0.044
SWEP.Primary.RPM            = 320
SWEP.Primary.Recoil         = 3.2
SWEP.Primary.DryFireSound   = "IWP.saiga12m.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.saiga12m.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/iwp/casings/12ga.mdl", Attachment = "shell", Pos = Vector(-0.72, -10.21, 2.23), Velocity = Vector(-15, 150, 60), WorldScale = 2.19, Sounds = { "player/pl_shell1.wav", "player/pl_shell2.wav", "player/pl_shell3.wav" } },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.758, -2.959, 1.258), Ang = Angle(0.000, -0.000, 0.001), Zoom = 1.15 },
}
SWEP.AimTime                = 0.32
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.2, PosScale = 1.4, AimPosScale = 0.21, AimRotScale = 1.2, Bounce = 0.75, Speed = 0.95, Shake = { Pitch = 0.5, Yaw = 0.6, Roll = 1.5, Freq = 18, Decay = 13 }, Pivot = Vector(2.76, 9.11, -2.76),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }

SWEP.Bodygroups = { supp = 0 }

SWEP.AttachmentSlots = {
    ammo = { Name = "Ammo", NoneName = "Buckshot", Attachments = { "iwp_ammo_slug" }, MenuAnchor = "b_wpn" },
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_ac10632", "iwp_eot", "iwp_microt1" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(0.013, -2.049, 3.141), Ang = Angle(-0.002, 0.000, -0.001) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.013, -1.009, 3.274), Ang = Angle(0.000, -0.000, 0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(0.000, -2.208, 3.329), Ang = Angle(-0.000, 0.000, -0.002) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_gexagon" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a96.mdl", Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-2.758, -3.517, -0.066), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.737 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 10.377 } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a102.mdl", Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-2.758, -3.731, -0.198), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.381, H = 1.028 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 11.493 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a99.mdl", Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-2.771, -3.603, -0.253), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.302 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 4.221 } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet_red" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_shotgun" }, supp = "iwp_fas_suppressed" }

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/saiga/saiga_muzzle_stereo.ogg", "iwp/shots/saiga/saiga_muzzle_stereo1.ogg", "iwp/shots/saiga/saiga_muzzle_stereo2.ogg", "iwp/shots/saiga/saiga_muzzle_stereo3.ogg", "iwp/shots/saiga/saiga_muzzle_stereo4.ogg", "iwp/shots/saiga/saiga_muzzle_stereo5.ogg", "iwp/shots/saiga/saiga_muzzle_stereo6.ogg", "iwp/shots/saiga/saiga_muzzle_stereo7.ogg" },
    ShotTail              = { "iwp/tails/saiga/saiga_muzzle_stereo.ogg", "iwp/tails/saiga/saiga_muzzle_stereo1.ogg", "iwp/tails/saiga/saiga_muzzle_stereo2.ogg", "iwp/tails/saiga/saiga_muzzle_stereo3.ogg", "iwp/tails/saiga/saiga_muzzle_stereo4.ogg", "iwp/tails/saiga/saiga_muzzle_stereo5.ogg", "iwp/tails/saiga/saiga_muzzle_stereo6.ogg", "iwp/tails/saiga/saiga_muzzle_stereo7.ogg" },
    CloseIndoor           = { "iwp/shots/saiga/indoor/stereo/saiga_muzzle_indoor_stereo.ogg", "iwp/shots/saiga/indoor/stereo/saiga_muzzle_indoor_stereo1.ogg", "iwp/shots/saiga/indoor/stereo/saiga_muzzle_indoor_stereo2.ogg", "iwp/shots/saiga/indoor/stereo/saiga_muzzle_indoor_stereo3.ogg", "iwp/shots/saiga/indoor/stereo/saiga_muzzle_indoor_stereo4.ogg", "iwp/shots/saiga/indoor/stereo/saiga_muzzle_indoor_stereo5.ogg", "iwp/shots/saiga/indoor/stereo/saiga_muzzle_indoor_stereo6.ogg", "iwp/shots/saiga/indoor/stereo/saiga_muzzle_indoor_stereo7.ogg" },
    ShotTailIndoor        = { "iwp/tails/saiga/indoor/stereo/saiga_muzzle_indoor_stereo.ogg", "iwp/tails/saiga/indoor/stereo/saiga_muzzle_indoor_stereo1.ogg", "iwp/tails/saiga/indoor/stereo/saiga_muzzle_indoor_stereo2.ogg", "iwp/tails/saiga/indoor/stereo/saiga_muzzle_indoor_stereo3.ogg", "iwp/tails/saiga/indoor/stereo/saiga_muzzle_indoor_stereo4.ogg", "iwp/tails/saiga/indoor/stereo/saiga_muzzle_indoor_stereo5.ogg", "iwp/tails/saiga/indoor/stereo/saiga_muzzle_indoor_stereo6.ogg", "iwp/tails/saiga/indoor/stereo/saiga_muzzle_indoor_stereo7.ogg" },
    CloseSuppressed       = { "iwp/shots/saiga/saiga_silencer_stereo.ogg", "iwp/shots/saiga/saiga_silencer_stereo1.ogg", "iwp/shots/saiga/saiga_silencer_stereo2.ogg", "iwp/shots/saiga/saiga_silencer_stereo3.ogg", "iwp/shots/saiga/saiga_silencer_stereo4.ogg", "iwp/shots/saiga/saiga_silencer_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/saiga/saiga_silencer_stereo.ogg", "iwp/tails/saiga/saiga_silencer_stereo1.ogg", "iwp/tails/saiga/saiga_silencer_stereo2.ogg", "iwp/tails/saiga/saiga_silencer_stereo3.ogg", "iwp/tails/saiga/saiga_silencer_stereo4.ogg", "iwp/tails/saiga/saiga_silencer_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/saiga/indoor/stereo/saiga_silencer_indoor_stereo.ogg", "iwp/shots/saiga/indoor/stereo/saiga_silencer_indoor_stereo1.ogg", "iwp/shots/saiga/indoor/stereo/saiga_silencer_indoor_stereo2.ogg", "iwp/shots/saiga/indoor/stereo/saiga_silencer_indoor_stereo3.ogg", "iwp/shots/saiga/indoor/stereo/saiga_silencer_indoor_stereo4.ogg", "iwp/shots/saiga/indoor/stereo/saiga_silencer_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/saiga/indoor/stereo/saiga_silencer_indoor_stereo.ogg", "iwp/tails/saiga/indoor/stereo/saiga_silencer_indoor_stereo1.ogg", "iwp/tails/saiga/indoor/stereo/saiga_silencer_indoor_stereo2.ogg", "iwp/tails/saiga/indoor/stereo/saiga_silencer_indoor_stereo3.ogg", "iwp/tails/saiga/indoor/stereo/saiga_silencer_indoor_stereo4.ogg", "iwp/tails/saiga/indoor/stereo/saiga_silencer_indoor_stereo5.ogg" },
    Distant               = { "iwp/saiga/saiga_muzzle_mono_distant.ogg", "iwp/saiga/saiga_muzzle_mono_distant1.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.saiga12m.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_acgc.ogg" })
sound.Add({ name = "IWP.saiga12m.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.saiga12m.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_acgc.ogg" })
sound.Add({ name = "IWP.saiga12m.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/saiga/saiga_misfire.ogg" })
sound.Add({ name = "IWP.saiga12m.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/saiga/saiga_reload.ogg" })
sound.Add({ name = "IWP.saiga12m.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/saiga/saiga_reload_empty.ogg" })
sound.Add({ name = "IWP.saiga12m.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
