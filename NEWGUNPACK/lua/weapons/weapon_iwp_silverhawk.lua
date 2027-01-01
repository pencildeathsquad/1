AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Silver Hawk"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: ELIZION, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Pistols"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_silverhawk.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_silverhawk.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "pistol"
SWEP.Slot           = 1
SWEP.SlotPos        = 238

SWEP.Primary.ClipSize       = 8
SWEP.Primary.DefaultClip    = 8
SWEP.Primary.Ammo           = "357"
SWEP.Primary.Damage         = 85
SWEP.Primary.Spread         = 0.012
SWEP.Primary.RPM            = 210
SWEP.Primary.Recoil         = 3.2
SWEP.Primary.DryFireSound   = "IWP.silverhawk.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.silverhawk.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/9x19.mdl", Attachment = "shell", Pos = Vector(-0.65, -15.54, 8.56), Velocity = Vector(-10, 100, 120), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.278, 0.001, 1.338), Ang = Angle(-0.057, -0.056, 0.003), Zoom = 1.15 },
}
SWEP.AimTime                = 0.22
SWEP.CameraAnimScale        = 0.25
SWEP.VMRecoil            = { Curve = "pistol", Scale = 2.3, PosScale = 1.0, AimPosScale = 0.07, AimRotScale = 1.2, Bounce = 0.75, Speed = 1.4, Shake = { Pitch = 0.7, Yaw = 0.9, Roll = 2.2, Freq = 24, Decay = 13 }, Pivot = Vector(3.28, 16.53, -2.84),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }


SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_ac10632", "iwp_eot", "iwp_microt1" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(0.235, -9.177, 4.831), Ang = Angle(-0.001, -0.000, -0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.239, -7.902, 4.939), Ang = Angle(0.000, 0.001, 0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(0.226, -9.352, 4.974), Ang = Angle(-0.000, -0.000, -0.000) },
        },
    },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a87.mdl", Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-3.274, -4.080, 0.469), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.668 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 4.653 } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a90.mdl", Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-3.271, -6.226, 0.361), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.219, H = 0.907 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 5.359 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a87.mdl", Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-3.283, -5.110, 0.326), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.265 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 1.950 } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet2", "b_wpn_bullet3", "b_wpn_bullet4", "b_wpn_bullet5", "b_wpn_bullet6", "b_wpn_bullet7", "b_wpn_bullet8", "b_wpn_bullet9" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_pistol_deagle" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "50ae"
SWEP.MuzzleVelocity         = 470

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/deagle/muzzle_deagle_stereo.ogg", "iwp/shots/deagle/muzzle_deagle_stereo1.ogg", "iwp/shots/deagle/muzzle_deagle_stereo2.ogg", "iwp/shots/deagle/muzzle_deagle_stereo3.ogg", "iwp/shots/deagle/muzzle_deagle_stereo4.ogg", "iwp/shots/deagle/muzzle_deagle_stereo5.ogg" },
    ShotTail              = { "iwp/tails/deagle/muzzle_deagle_stereo.ogg", "iwp/tails/deagle/muzzle_deagle_stereo1.ogg", "iwp/tails/deagle/muzzle_deagle_stereo2.ogg", "iwp/tails/deagle/muzzle_deagle_stereo3.ogg", "iwp/tails/deagle/muzzle_deagle_stereo4.ogg", "iwp/tails/deagle/muzzle_deagle_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/deagle/indoor/stereo/muzzle_deagle_indoor_stereo.ogg", "iwp/shots/deagle/indoor/stereo/muzzle_deagle_indoor_stereo1.ogg", "iwp/shots/deagle/indoor/stereo/muzzle_deagle_indoor_stereo2.ogg", "iwp/shots/deagle/indoor/stereo/muzzle_deagle_indoor_stereo3.ogg", "iwp/shots/deagle/indoor/stereo/muzzle_deagle_indoor_stereo4.ogg", "iwp/shots/deagle/indoor/stereo/muzzle_deagle_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/deagle/indoor/stereo/muzzle_deagle_indoor_stereo.ogg", "iwp/tails/deagle/indoor/stereo/muzzle_deagle_indoor_stereo1.ogg", "iwp/tails/deagle/indoor/stereo/muzzle_deagle_indoor_stereo2.ogg", "iwp/tails/deagle/indoor/stereo/muzzle_deagle_indoor_stereo3.ogg", "iwp/tails/deagle/indoor/stereo/muzzle_deagle_indoor_stereo4.ogg", "iwp/tails/deagle/indoor/stereo/muzzle_deagle_indoor_stereo5.ogg" },
    Distant               = { "iwp/deagle/mono/deagle_muzzle_mono_distant.ogg", "iwp/deagle/mono/deagle_muzzle_mono_distant1.ogg", "iwp/deagle/mono/deagle_muzzle_mono_distant2.ogg", "iwp/deagle/mono/deagle_muzzle_mono_distant3.ogg", "iwp/deagle/mono/deagle_muzzle_mono_distant4.ogg", "iwp/deagle/mono/deagle_muzzle_mono_distant5.ogg" },
    LastClick             = { "iwp/deagle/deagle_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.silverhawk.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_dr.ogg" })
sound.Add({ name = "IWP.silverhawk.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/deagle/deagle_empty.ogg" })
sound.Add({ name = "IWP.silverhawk.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_dr.ogg" })
sound.Add({ name = "IWP.silverhawk.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/deagle/deagle_misfire.ogg" })
sound.Add({ name = "IWP.silverhawk.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/deagle/deagle_reload.ogg" })
sound.Add({ name = "IWP.silverhawk.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/deagle/deagle_reload_empty.ogg" })
sound.Add({ name = "IWP.silverhawk.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
