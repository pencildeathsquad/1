AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "MP-133"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, reloads, misfire, shoots anims: VOIN, Roozban, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Shotguns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_mp133.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_mp133.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "shotgun"
SWEP.Slot           = 3
SWEP.SlotPos        = 292

SWEP.Primary.ClipSize       = 4
SWEP.Primary.DefaultClip    = 4
SWEP.Primary.Ammo           = "Buckshot"
SWEP.Primary.Damage         = 24
SWEP.Primary.NumShots       = 8
SWEP.Primary.Spread         = 0.044
SWEP.Primary.RPM            = 73.5
SWEP.Primary.Recoil         = 3.2
SWEP.Primary.DryFireSound   = "IWP.mp133.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = false
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.mp133.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.BoltAction             = true
SWEP.InsertReload           = true
SWEP.TubeFed                = true

SWEP.Ejects = {
    { Model = "models/weapons/iwp/casings/12ga.mdl", Attachment = "shell", Pos = Vector(-1.14, 4.49, 1.22), Velocity = Vector(-15, 150, 60), WorldScale = 2.19, Sounds = { "player/pl_shell1.wav", "player/pl_shell2.wav", "player/pl_shell3.wav" } },
}
SWEP.LiveEjects = SWEP.Ejects
SWEP.Anims          = { insert_start_empty = { Seq = "base_insert_start_empty", Eject = 0.19 } }

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.569, -2.970, 1.564), Ang = Angle(0.548, -0.029, 0.000), Zoom = 1.15 },
}
SWEP.AimTime                = 0.32
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.2, PosScale = 1.4, AimPosScale = 0.21, AimRotScale = 1.2, Bounce = 0.75, Speed = 0.95, Shake = { Pitch = 0.5, Yaw = 0.6, Roll = 1.5, Freq = 18, Decay = 13 }, Pivot = Vector(2.57, 6.90, -3.06),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }


SWEP.AttachmentSlots = {
    ammo = { Name = "Ammo", NoneName = "Buckshot", Attachments = { "iwp_ammo_slug" }, MenuAnchor = "b_wpn" },
}
SWEP.PreviewHideBones       = { "^b_wpn_patron", "^b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_shotgun" }, supp = "iwp_fas_suppressed" }

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/mp133/mp133_shoot_muzzle_stereo.ogg", "iwp/mp133/mp133_shoot_muzzle_stereo1.ogg", "iwp/mp133/mp133_shoot_muzzle_stereo2.ogg", "iwp/mp133/mp133_shoot_muzzle_stereo3.ogg", "iwp/mp133/mp133_shoot_muzzle_stereo4.ogg" },
    CloseIndoor           = { "iwp/mp133/indoor/stereo/mp133_shoot_muzzle_indoor_stereo.ogg", "iwp/mp133/indoor/stereo/mp133_shoot_muzzle_indoor_stereo1.ogg", "iwp/mp133/indoor/stereo/mp133_shoot_muzzle_indoor_stereo2.ogg", "iwp/mp133/indoor/stereo/mp133_shoot_muzzle_indoor_stereo3.ogg", "iwp/mp133/indoor/stereo/mp133_shoot_muzzle_indoor_stereo4.ogg" },
    Distant               = { "iwp/mp153/mono/mp153_muzzle_mono_distant.ogg", "iwp/mp153/mono/mp153_muzzle_mono_distant1.ogg", "iwp/mp153/mono/mp153_muzzle_mono_distant2.ogg", "iwp/mp153/mono/mp153_muzzle_mono_distant3.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
}

sound.Add({ name = "IWP.mp133.close", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mp133/mp133_reload_end.ogg" })
sound.Add({ name = "IWP.mp133.cycle", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mp133/mp133_pompa_mp133.ogg" })
sound.Add({ name = "IWP.mp133.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_slmp.ogg" })
sound.Add({ name = "IWP.mp133.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/spas12/spas12_empty.ogg" })
sound.Add({ name = "IWP.mp133.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_slmp.ogg" })
sound.Add({ name = "IWP.mp133.insert", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = { "iwp/mp133/mp133_reload.ogg", "iwp/mp133/mp133_reload1.ogg", "iwp/mp133/mp133_reload2.ogg", "iwp/mp133/mp133_reload3.ogg", "iwp/mp133/mp133_reload4.ogg" } })
sound.Add({ name = "IWP.mp133.insert_first", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mp133/mp133_reload_empty.ogg" })
sound.Add({ name = "IWP.mp133.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mp133/mp133_misfire.ogg" })
sound.Add({ name = "IWP.mp133.open", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mp133/mp133_reload_start.ogg" })
sound.Add({ name = "IWP.mp133.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
