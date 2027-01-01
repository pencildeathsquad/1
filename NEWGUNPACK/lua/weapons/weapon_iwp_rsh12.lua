AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "RSh-12"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, movement anims: Strifer, other anims: Roozban; adapted by Roozban"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Pistols"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_rsh12.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_rsh12.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "revolver"
SWEP.Slot           = 1
SWEP.SlotPos        = 255

SWEP.Primary.ClipSize       = 5
SWEP.Primary.DefaultClip    = 5
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 115
SWEP.Primary.Spread         = 0.006
SWEP.Primary.RPM            = 55
SWEP.Primary.Recoil         = 6.0
SWEP.Primary.DryFireSound   = "IWP.rsh12.dryfire"

SWEP.StartingMags           = 4
SWEP.ChamberRound           = false
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.rsh12.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.OpenChambers           = true
SWEP.ReloadByRounds         = true

SWEP.Ejects = {}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.308, -0.007, 1.115), Ang = Angle(-0.057, 0.087, 0.003), Zoom = 1.15 },
}
SWEP.AimTime                = 0.22
SWEP.CameraAnimScale        = 0.25
SWEP.VMRecoil            = { Curve = "pistol", Scale = 2.8, PosScale = 1.0, AimPosScale = 0.07, AimRotScale = 1.2, Bounce = 0.75, Speed = 1.4, Shake = { Pitch = 0.7, Yaw = 0.9, Roll = 2.2, Freq = 24, Decay = 13 }, Pivot = Vector(3.31, 16.00, -2.61),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }


SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_ac10632", "iwp_eot", "iwp_microt1" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(0.005, -11.069, 5.653), Ang = Angle(-0.001, 0.000, -0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.006, -10.883, 5.737), Ang = Angle(0.000, 0.000, -0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.002, -10.428, 5.807), Ang = Angle(-0.000, 0.001, 0.000) },
        },
    },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a96.mdl", Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-3.312, -4.080, 0.051), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.737 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 4.630 } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a99.mdl", Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-3.312, -6.226, -0.033), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.340, H = 0.997 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 4.827 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a96.mdl", Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-3.320, -5.110, -0.104), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.293 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 2.025 } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet1", "b_wpn_bullet2", "b_wpn_bullet3", "b_wpn_bullet4", "b_wpn_bullet5" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_pistol_rbull" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "127x55"
SWEP.MuzzleVelocity         = 290

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/rsh12/stereo/rsh12_muzzle_stereo.ogg", "iwp/rsh12/stereo/rsh12_muzzle_stereo1.ogg", "iwp/rsh12/stereo/rsh12_muzzle_stereo2.ogg", "iwp/rsh12/stereo/rsh12_muzzle_stereo3.ogg", "iwp/rsh12/stereo/rsh12_muzzle_stereo4.ogg", "iwp/rsh12/stereo/rsh12_muzzle_stereo5.ogg" },
    CloseIndoor           = { "iwp/rsh12/indoor/stereo/rsh12_muzzle_indoor_stereo.ogg" },
    Distant               = { "iwp/rsh12/mono/rsh12_muzzle_mono_distant.ogg", "iwp/rsh12/mono/rsh12_muzzle_mono_distant1.ogg", "iwp/rsh12/mono/rsh12_muzzle_mono_distant2.ogg", "iwp/rsh12/mono/rsh12_muzzle_mono_distant3.ogg" },
    Mech                  = { "iwp/rsh12/hammer.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
}

sound.Add({ name = "IWP.rsh12.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_p.ogg" })
sound.Add({ name = "IWP.rsh12.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rsh12/rsh12_click.ogg" })
sound.Add({ name = "IWP.rsh12.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_p.ogg" })
sound.Add({ name = "IWP.rsh12.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rsh12/rsh12_misfire.ogg" })
sound.Add({ name = "IWP.rsh12.reload_1", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rsh12/rsh12_reload_four.ogg" })
sound.Add({ name = "IWP.rsh12.reload_2", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rsh12/rsh12_reload_three.ogg" })
sound.Add({ name = "IWP.rsh12.reload_3", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rsh12/rsh12_reload_two.ogg" })
sound.Add({ name = "IWP.rsh12.reload_4", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rsh12/rsh12_reload_one.ogg" })
sound.Add({ name = "IWP.rsh12.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rsh12/rsh12_reload_five.ogg" })
sound.Add({ name = "IWP.rsh12.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
