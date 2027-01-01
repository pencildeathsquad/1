AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "OTs-33 Pernach"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model: RedRogueXIII, Textures: Millenia, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Pistols"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_ots33.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_ots33.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "pistol"
SWEP.Slot           = 1
SWEP.SlotPos        = 241

SWEP.Primary.ClipSize       = 27
SWEP.Primary.DefaultClip    = 27
SWEP.Primary.Ammo           = "Pistol"
SWEP.Primary.Damage         = 32
SWEP.Primary.Spread         = 0.013
SWEP.Primary.RPM            = 800
SWEP.Primary.Recoil         = 0.4
SWEP.Primary.DryFireSound   = "IWP.ots33.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.ots33.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/9x19.mdl", Attachment = "shell", Pos = Vector(-0.28, -13.36, 8.22), Velocity = Vector(-10, 100, 120), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.261, -0.007, 1.518), Ang = Angle(0.344, -0.070, 0.003), Zoom = 1.15 },
}
SWEP.AimTime                = 0.22
SWEP.CameraAnimScale        = 0.25
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.0, PosScale = 1.0, AimPosScale = 0.07, AimRotScale = 1.2, Bounce = 0.75, Speed = 1.4, Shake = { Pitch = 0.7, Yaw = 0.9, Roll = 2.2, Freq = 24, Decay = 13 }, Pivot = Vector(3.26, 16.54, -3.02),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }


SWEP.AttachmentSlots = {}

SWEP.MagRoundBones          = { "b_wpn_bullet1", "b_wpn_bullet2", "b_wpn_bullet3", "b_wpn_bullet4", "b_wpn_bullet5", "b_wpn_bullet6", "b_wpn_bullet7", "b_wpn_bullet8", "b_wpn_bullet9", "b_wpn_bullet10", "b_wpn_bullet11" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_ots" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "9x18"
SWEP.MuzzleVelocity         = 320

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/fort/oc33_muzzle_stereo.ogg", "iwp/shots/fort/oc33_muzzle_stereo1.ogg", "iwp/shots/fort/oc33_muzzle_stereo2.ogg", "iwp/shots/fort/oc33_muzzle_stereo3.ogg", "iwp/shots/fort/oc33_muzzle_stereo4.ogg", "iwp/shots/fort/oc33_muzzle_stereo5.ogg", "iwp/shots/fort/oc33_muzzle_stereo6.ogg", "iwp/shots/fort/oc33_muzzle_stereo7.ogg", "iwp/shots/fort/oc33_muzzle_stereo8.ogg", "iwp/shots/fort/oc33_muzzle_stereo9.ogg" },
    ShotTail              = { "iwp/tails/fort/oc33_muzzle_stereo.ogg", "iwp/tails/fort/oc33_muzzle_stereo1.ogg", "iwp/tails/fort/oc33_muzzle_stereo2.ogg", "iwp/tails/fort/oc33_muzzle_stereo3.ogg", "iwp/tails/fort/oc33_muzzle_stereo4.ogg", "iwp/tails/fort/oc33_muzzle_stereo5.ogg", "iwp/tails/fort/oc33_muzzle_stereo6.ogg", "iwp/tails/fort/oc33_muzzle_stereo7.ogg", "iwp/tails/fort/oc33_muzzle_stereo8.ogg", "iwp/tails/fort/oc33_muzzle_stereo9.ogg" },
    CloseIndoor           = { "iwp/shots/fort/indoor/stereo/oc33_muzzle_indoor_stereo.ogg", "iwp/shots/fort/indoor/stereo/oc33_muzzle_indoor_stereo1.ogg", "iwp/shots/fort/indoor/stereo/oc33_muzzle_indoor_stereo2.ogg", "iwp/shots/fort/indoor/stereo/oc33_muzzle_indoor_stereo3.ogg", "iwp/shots/fort/indoor/stereo/oc33_muzzle_indoor_stereo4.ogg", "iwp/shots/fort/indoor/stereo/oc33_muzzle_indoor_stereo5.ogg", "iwp/shots/fort/indoor/stereo/oc33_muzzle_indoor_stereo6.ogg", "iwp/shots/fort/indoor/stereo/oc33_muzzle_indoor_stereo7.ogg", "iwp/shots/fort/indoor/stereo/oc33_muzzle_indoor_stereo8.ogg", "iwp/shots/fort/indoor/stereo/oc33_muzzle_indoor_stereo9.ogg" },
    ShotTailIndoor        = { "iwp/tails/fort/indoor/stereo/oc33_muzzle_indoor_stereo.ogg", "iwp/tails/fort/indoor/stereo/oc33_muzzle_indoor_stereo1.ogg", "iwp/tails/fort/indoor/stereo/oc33_muzzle_indoor_stereo2.ogg", "iwp/tails/fort/indoor/stereo/oc33_muzzle_indoor_stereo3.ogg", "iwp/tails/fort/indoor/stereo/oc33_muzzle_indoor_stereo4.ogg", "iwp/tails/fort/indoor/stereo/oc33_muzzle_indoor_stereo5.ogg", "iwp/tails/fort/indoor/stereo/oc33_muzzle_indoor_stereo6.ogg", "iwp/tails/fort/indoor/stereo/oc33_muzzle_indoor_stereo7.ogg", "iwp/tails/fort/indoor/stereo/oc33_muzzle_indoor_stereo8.ogg", "iwp/tails/fort/indoor/stereo/oc33_muzzle_indoor_stereo9.ogg" },
    LastClick             = { "iwp/fort/fort_snag_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.ots33.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_p.ogg" })
sound.Add({ name = "IWP.ots33.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fort/fort_empty.ogg" })
sound.Add({ name = "IWP.ots33.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_p.ogg" })
sound.Add({ name = "IWP.ots33.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fort/fort_snag_misfire.ogg" })
sound.Add({ name = "IWP.ots33.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fort/fort_snag_reload.ogg" })
sound.Add({ name = "IWP.ots33.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fort/fort_snag_reload_empty.ogg" })
sound.Add({ name = "IWP.ots33.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/glock/glock18_firemode.ogg" })
