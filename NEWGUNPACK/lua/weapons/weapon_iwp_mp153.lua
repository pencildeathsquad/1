AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "MP-153"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model: Textures: BSG, reloads and misfire anims: VOIN, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Shotguns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_mp153.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_mp153.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "shotgun"
SWEP.Slot           = 3
SWEP.SlotPos        = 293

SWEP.Primary.ClipSize       = 7
SWEP.Primary.DefaultClip    = 7
SWEP.Primary.Ammo           = "Buckshot"
SWEP.Primary.Damage         = 24
SWEP.Primary.NumShots       = 8
SWEP.Primary.Spread         = 0.044
SWEP.Primary.RPM            = 225
SWEP.Primary.Recoil         = 3.2
SWEP.Primary.DryFireSound   = "IWP.mp153.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.mp153.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.InsertReload           = true
SWEP.TubeFed                = true

SWEP.Ejects = {
    { Model = "models/weapons/iwp/casings/12ga.mdl", Attachment = "shell", Pos = Vector(-1.08, 4.54, 1.19), Velocity = Vector(-15, 150, 60), WorldScale = 2.19, Sounds = { "player/pl_shell1.wav", "player/pl_shell2.wav", "player/pl_shell3.wav" } },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.566, -2.959, 1.635), Ang = Angle(0.089, -0.043, 0.000), Zoom = 1.15 },
}
SWEP.AimTime                = 0.32
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.2, PosScale = 1.4, AimPosScale = 0.21, AimRotScale = 1.2, Bounce = 0.75, Speed = 0.95, Shake = { Pitch = 0.5, Yaw = 0.6, Roll = 1.5, Freq = 18, Decay = 13 }, Pivot = Vector(2.57, 7.06, -3.14),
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
    Close                 = { "iwp/shots/mp133/mp133_shoot_muzzle_stereo.ogg", "iwp/shots/mp133/mp133_shoot_muzzle_stereo1.ogg", "iwp/shots/mp133/mp133_shoot_muzzle_stereo2.ogg", "iwp/shots/mp133/mp133_shoot_muzzle_stereo3.ogg", "iwp/shots/mp133/mp133_shoot_muzzle_stereo4.ogg" },
    ShotTail              = { "iwp/tails/mp133/mp133_shoot_muzzle_stereo.ogg", "iwp/tails/mp133/mp133_shoot_muzzle_stereo1.ogg", "iwp/tails/mp133/mp133_shoot_muzzle_stereo2.ogg", "iwp/tails/mp133/mp133_shoot_muzzle_stereo3.ogg", "iwp/tails/mp133/mp133_shoot_muzzle_stereo4.ogg" },
    CloseIndoor           = { "iwp/shots/mp133/indoor/stereo/mp133_shoot_muzzle_indoor_stereo.ogg", "iwp/shots/mp133/indoor/stereo/mp133_shoot_muzzle_indoor_stereo1.ogg", "iwp/shots/mp133/indoor/stereo/mp133_shoot_muzzle_indoor_stereo2.ogg", "iwp/shots/mp133/indoor/stereo/mp133_shoot_muzzle_indoor_stereo3.ogg", "iwp/shots/mp133/indoor/stereo/mp133_shoot_muzzle_indoor_stereo4.ogg" },
    ShotTailIndoor        = { "iwp/tails/mp133/indoor/stereo/mp133_shoot_muzzle_indoor_stereo.ogg", "iwp/tails/mp133/indoor/stereo/mp133_shoot_muzzle_indoor_stereo1.ogg", "iwp/tails/mp133/indoor/stereo/mp133_shoot_muzzle_indoor_stereo2.ogg", "iwp/tails/mp133/indoor/stereo/mp133_shoot_muzzle_indoor_stereo3.ogg", "iwp/tails/mp133/indoor/stereo/mp133_shoot_muzzle_indoor_stereo4.ogg" },
    LastClick             = { "iwp/spas12/spas12_click.ogg" },
    LastClickIndoor       = { "iwp/spas12/spas12_click.ogg" },
    Distant               = { "iwp/mp153/mono/mp153_muzzle_mono_distant.ogg", "iwp/mp153/mono/mp153_muzzle_mono_distant1.ogg", "iwp/mp153/mono/mp153_muzzle_mono_distant2.ogg", "iwp/mp153/mono/mp153_muzzle_mono_distant3.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.mp153.close", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mp133/mp133_reload_end.ogg" })
sound.Add({ name = "IWP.mp153.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_slmp.ogg" })
sound.Add({ name = "IWP.mp153.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/spas12/spas12_empty.ogg" })
sound.Add({ name = "IWP.mp153.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_slmp.ogg" })
sound.Add({ name = "IWP.mp153.insert", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = { "iwp/mp133/mp133_reload.ogg", "iwp/mp133/mp133_reload1.ogg", "iwp/mp133/mp133_reload2.ogg", "iwp/mp133/mp133_reload3.ogg", "iwp/mp133/mp133_reload4.ogg" } })
sound.Add({ name = "IWP.mp153.insert_first", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/spas12/spas12_reload_empty.ogg" })
sound.Add({ name = "IWP.mp153.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/spas12/spas12_misfire.ogg" })
sound.Add({ name = "IWP.mp153.open", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mp133/mp133_reload_start.ogg" })
sound.Add({ name = "IWP.mp153.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
