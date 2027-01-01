AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Remington 870"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, reloads, misfire, shoots anims: VOIN, Roozban, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Shotguns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_m870.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_m870.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "shotgun"
SWEP.Slot           = 3
SWEP.SlotPos        = 302

SWEP.Primary.ClipSize       = 10
SWEP.Primary.DefaultClip    = 10
SWEP.Primary.Ammo           = "Buckshot"
SWEP.Primary.Damage         = 24
SWEP.Primary.NumShots       = 8
SWEP.Primary.Spread         = 0.044
SWEP.Primary.RPM            = 75
SWEP.Primary.Recoil         = 3.2
SWEP.Primary.DryFireSound   = "IWP.m870.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = false
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.m870.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.BoltAction             = true
SWEP.InsertReload           = true
SWEP.TubeFed                = true

SWEP.Ejects = {
    { Model = "models/weapons/iwp/casings/12ga.mdl", Attachment = "shell", Pos = Vector(-1.30, 4.01, 1.21), Velocity = Vector(-15, 150, 60), WorldScale = 2.19, Sounds = { "player/pl_shell1.wav", "player/pl_shell2.wav", "player/pl_shell3.wav" } },
}
SWEP.LiveEjects = SWEP.Ejects
SWEP.Anims          = { insert_start_empty = { Seq = "base_insert_start_empty", Eject = 0.19 } }

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.721, -2.974, 1.249), Ang = Angle(1.006, -0.143, 0.000), Zoom = 1.15 },
}
SWEP.AimTime                = 0.32
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.2, PosScale = 1.4, AimPosScale = 0.21, AimRotScale = 1.2, Bounce = 0.75, Speed = 0.95, Shake = { Pitch = 0.5, Yaw = 0.6, Roll = 1.5, Freq = 18, Decay = 13 }, Pivot = Vector(2.72, 7.80, -2.75),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }


SWEP.AttachmentSlots = {
    ammo = { Name = "Ammo", NoneName = "Buckshot", Attachments = { "iwp_ammo_slug" }, MenuAnchor = "b_wpn" },
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_ac10632", "iwp_eot", "iwp_microt1" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(0.000, 0.791, 2.462), Ang = Angle(-0.001, 0.001, -0.001) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.004, 2.071, 2.551), Ang = Angle(-0.001, 0.001, -0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.003, 0.796, 2.621), Ang = Angle(-0.000, 0.000, 0.000) },
        },
    },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a84.mdl", Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-2.741, -4.691, 0.245), Ang = Angle(1.006, -0.143, 0.000), Lens = { Attachment = "lens", Radius = 0.645 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 9.210 } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a87.mdl", Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-2.733, -3.961, 0.178), Ang = Angle(1.006, -0.143, 0.000), Lens = { Attachment = "lens", W = 1.178, H = 0.876 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 9.034 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a87.mdl", Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-2.712, -4.504, 0.308), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.265 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.710 } } } },
}
SWEP.PreviewHideBones       = { "^b_wpn_patron", "^b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_shotgun" }, supp = "iwp_fas_suppressed" }

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/mossberg/m590_muzzle_stereo.ogg", "iwp/mossberg/m590_muzzle_stereo1.ogg", "iwp/mossberg/m590_muzzle_stereo2.ogg", "iwp/mossberg/m590_muzzle_stereo3.ogg" },
    CloseIndoor           = { "iwp/mossberg/indoor/stereo/m590_muzzle_indoor_stereo.ogg" },
    Distant               = { "iwp/mossberg/mono/winchester1300_muzzle_mono_distant.ogg", "iwp/mossberg/mono/winchester1300_muzzle_mono_distant1.ogg", "iwp/mossberg/mono/winchester1300_muzzle_mono_distant2.ogg", "iwp/mossberg/mono/winchester1300_muzzle_mono_distant3.ogg", "iwp/mossberg/mono/winchester1300_muzzle_mono_distant4.ogg", "iwp/mossberg/mono/winchester1300_muzzle_mono_distant5.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
}

sound.Add({ name = "IWP.m870.close", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m870/m870_reload_end.ogg" })
sound.Add({ name = "IWP.m870.cycle", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m870/m870_pompa_m870.ogg" })
sound.Add({ name = "IWP.m870.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_slmp.ogg" })
sound.Add({ name = "IWP.m870.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/spas12/spas12_empty.ogg" })
sound.Add({ name = "IWP.m870.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_slmp.ogg" })
sound.Add({ name = "IWP.m870.insert", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = { "iwp/m870/m870_reload.ogg", "iwp/m870/m870_reload1.ogg", "iwp/m870/m870_reload2.ogg", "iwp/m870/m870_reload3.ogg", "iwp/m870/m870_reload4.ogg" } })
sound.Add({ name = "IWP.m870.insert_first", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m870/m870_reload_empty.ogg" })
sound.Add({ name = "IWP.m870.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m870/m870_misfire.ogg" })
sound.Add({ name = "IWP.m870.open", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m870/m870_reload_start.ogg" })
sound.Add({ name = "IWP.m870.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
