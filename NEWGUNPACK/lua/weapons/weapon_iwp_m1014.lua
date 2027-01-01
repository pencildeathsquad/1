AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Benelli M4 Super 90"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Back4Blood, reloads and misfire anims: VOIN, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Shotguns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_m1014.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_m1014.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "shotgun"
SWEP.Slot           = 3
SWEP.SlotPos        = 299

SWEP.Primary.ClipSize       = 7
SWEP.Primary.DefaultClip    = 7
SWEP.Primary.Ammo           = "Buckshot"
SWEP.Primary.Damage         = 24
SWEP.Primary.NumShots       = 8
SWEP.Primary.Spread         = 0.044
SWEP.Primary.RPM            = 240
SWEP.Primary.Recoil         = 3.2
SWEP.Primary.DryFireSound   = "IWP.m1014.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.m1014.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.InsertReload           = true
SWEP.TubeFed                = true

SWEP.Ejects = {
    { Model = "models/weapons/iwp/casings/12ga.mdl", Attachment = "shell", Pos = Vector(-1.16, 3.82, 1.69), Velocity = Vector(-15, 150, 60), WorldScale = 2.19, Sounds = { "player/pl_shell1.wav", "player/pl_shell2.wav", "player/pl_shell3.wav" } },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.844, -2.963, 1.247), Ang = Angle(0.376, -0.100, 0.000), Zoom = 1.15 },
}
SWEP.AimTime                = 0.32
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.2, PosScale = 1.4, AimPosScale = 0.21, AimRotScale = 1.2, Bounce = 0.75, Speed = 0.95, Shake = { Pitch = 0.5, Yaw = 0.6, Roll = 1.5, Freq = 18, Decay = 13 }, Pivot = Vector(2.84, 7.94, -2.75),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }

SWEP.Bodygroups = { mount = 0 }

SWEP.AttachmentSlots = {
    ammo = { Name = "Ammo", NoneName = "Buckshot", Attachments = { "iwp_ammo_slug" }, MenuAnchor = "b_wpn" },
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_ac10632", "iwp_eot", "iwp_microt1" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(0.006, 1.526, 2.858), Ang = Angle(-0.002, 0.000, -0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.007, 2.866, 2.933), Ang = Angle(-0.000, 0.001, 0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.003, 1.908, 3.006), Ang = Angle(0.001, 0.000, -0.002) },
        },
    },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a90.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-2.827, -4.375, 0.312), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.691 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 9.297 } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a90.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-2.826, -4.032, 0.237), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.219, H = 0.907 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 9.286 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a90.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-2.837, -4.032, 0.163), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.274 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.716 } } } },
}
SWEP.PreviewHideBones       = { "^b_wpn_patron", "^b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_m3" }, supp = "iwp_fas_suppressed" }

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/m1014/muzzle_beneli_stereo.ogg", "iwp/shots/m1014/muzzle_beneli_stereo1.ogg", "iwp/shots/m1014/muzzle_beneli_stereo2.ogg", "iwp/shots/m1014/muzzle_beneli_stereo3.ogg", "iwp/shots/m1014/muzzle_beneli_stereo4.ogg" },
    ShotTail              = { "iwp/tails/m1014/muzzle_beneli_stereo.ogg", "iwp/tails/m1014/muzzle_beneli_stereo1.ogg", "iwp/tails/m1014/muzzle_beneli_stereo2.ogg", "iwp/tails/m1014/muzzle_beneli_stereo3.ogg", "iwp/tails/m1014/muzzle_beneli_stereo4.ogg" },
    CloseIndoor           = { "iwp/shots/m1014/indoor/stereo/benelli_shoot_muzzle_indoor_stereo.ogg" },
    ShotTailIndoor        = { "iwp/tails/m1014/indoor/stereo/benelli_shoot_muzzle_indoor_stereo.ogg" },
    LastClick             = { "iwp/m1014/m1014_click.ogg" },
    LastClickIndoor       = { "iwp/m1014/m1014_click.ogg" },
    Distant               = { "iwp/mossberg/mono/winchester1300_muzzle_mono_distant.ogg", "iwp/mossberg/mono/winchester1300_muzzle_mono_distant1.ogg", "iwp/mossberg/mono/winchester1300_muzzle_mono_distant2.ogg", "iwp/mossberg/mono/winchester1300_muzzle_mono_distant3.ogg", "iwp/mossberg/mono/winchester1300_muzzle_mono_distant4.ogg", "iwp/mossberg/mono/winchester1300_muzzle_mono_distant5.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.m1014.close", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/spas12/spas12_reload_end.ogg" })
sound.Add({ name = "IWP.m1014.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_slmp.ogg" })
sound.Add({ name = "IWP.m1014.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/spas12/spas12_empty.ogg" })
sound.Add({ name = "IWP.m1014.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_slmp.ogg" })
sound.Add({ name = "IWP.m1014.insert", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = { "iwp/mp133/mp133_reload.ogg", "iwp/mp133/mp133_reload1.ogg", "iwp/mp133/mp133_reload2.ogg", "iwp/mp133/mp133_reload3.ogg", "iwp/mp133/mp133_reload4.ogg" } })
sound.Add({ name = "IWP.m1014.insert_first", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/spas12/spas12_reload_empty.ogg" })
sound.Add({ name = "IWP.m1014.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/spas12/spas12_misfire.ogg" })
sound.Add({ name = "IWP.m1014.open", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/spas12/spas12_reload_start.ogg" })
sound.Add({ name = "IWP.m1014.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
