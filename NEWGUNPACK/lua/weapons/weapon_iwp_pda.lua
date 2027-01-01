AddCSLuaFile()

-- The physical PDA is deliberately independent from SandStorm's weapon/device
-- base. SandStorm's base supplies its own tools/context interface; this device
-- must display only the SLP field terminal.
SWEP.Base           = "weapon_base"
SWEP.PrintName      = "ПДА"
SWEP.Author         = "rtx"
SWEP.Purpose        = "Персональный полевой информационный терминал сталкера. Служит для связи, получения сводок, просмотра данных и ведения личного архива."
SWEP.Instructions   = "Нажмите ПКМ, чтобы открыть экран ПДА. Повторное нажатие убирает экран."
SWEP.Category       = "S.T.A.L.K.E.R."
SWEP.Spawnable      = true
SWEP.AdminOnly      = false
SWEP.UseHands       = true
SWEP.ViewModel      = "models/weapons/v_iwp_pda.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_pda.mdl"
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "slam"
SWEP.Slot           = 5
SWEP.SlotPos        = 240
SWEP.DrawCrosshair  = false
SWEP.AutoSwitchTo   = false
SWEP.AutoSwitchFrom = false

SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "none"
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"

sound.Add({ name = "IWP.pda.draw", channel = CHAN_ITEM, volume = 1, level = 65,
    sound = { "iwp/pda/draw_1.ogg", "iwp/pda/draw_2.ogg", "iwp/pda/draw_3.ogg" } })

function SWEP:Initialize()
    self:SetHoldType("slam")
    if SERVER then self:SetNW2Bool("SLP_PDA_Aiming", false) end
end

function SWEP:GetAiming()
    return self:GetNW2Bool("SLP_PDA_Aiming", false)
end

function SWEP:GetAimProgress()
    return self:GetAiming() and 1 or 0
end

function SWEP:SetAiming(value)
    if SERVER then self:SetNW2Bool("SLP_PDA_Aiming", value == true) end
end

function SWEP:SetAimState(raised)
    self:SetAiming(raised)
end

function SWEP:Deploy()
    self:SetHoldType("slam")
    self:EmitSound("IWP.pda.draw")
    self:SendWeaponAnim(ACT_VM_DRAW)
    return true
end

function SWEP:Holster()
    self:SetAiming(false)
    return true
end

function SWEP:SecondaryAttack()
    if CurTime() < self:GetNextSecondaryFire() then return end
    self:SetNextSecondaryFire(CurTime() + 0.3)
    self:SetAimState(not self:GetAiming())
    self:SendWeaponAnim(ACT_VM_IDLE)
end

function SWEP:PrimaryAttack()
    if not self:GetAiming() or CurTime() < self:GetNextPrimaryFire() then return end
    self:SetNextPrimaryFire(CurTime() + 0.25)
    self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
end

function SWEP:Reload()
    -- No reload, tools, or context-menu action on the PDA.
end

function SWEP:Think()
    -- Intentionally empty; no inherited SandStorm device Think routine.
end

if SERVER then return end

local screen = Material("models/weapons/iwp/shared/pda_screen")
local pda, target, shownAt, area, clean, cleanFrame
local cleanMat = CreateMaterial("iwp_pda_clean", "UnlitGeneric", { ["$basetexture"] = "vgui/white", ["$ignorez"] = 1, ["$vertexcolor"] = 1 })

-- Sandbox's C-menu is a separate system from the PDA screen. Block it while
-- this physical device is equipped so it cannot cover or steal input from the
-- field terminal. The hook is conditional and leaves normal gameplay intact.
hook.Add("ContextMenuOpen", "IWPPda_BlockSandboxContextMenu", function()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end
    local weapon = ply:GetActiveWeapon()
    if IsValid(weapon) and weapon:GetClass() == "weapon_iwp_pda" then
        if IsValid(g_ContextMenu) and g_ContextMenu:IsVisible() then
            g_ContextMenu:Close()
        end
        return false
    end
end)

function SWEP:GetViewModelPosition(pos, ang)
    -- Bring the PDA screen closer to the player's view when RMB raises it.
    -- Interpolation keeps the transition smooth and avoids a hard snap.
    local raised = self:GetAimProgress()
    local aimPos = pos + ang:Forward() * 5 + ang:Right() * -2 + ang:Up() * 2
    local aimAng = Angle(ang.p - 8, ang.y, ang.r)
    return LerpVector(raised, pos, aimPos), LerpAngle(raised, ang, aimAng)
end

function SWEP:PreDrawViewModel(vm)
    local x, y = input.GetCursorPos()
    local move = Vector(x - (self.CursorX or x), (self.CursorY or y) - y)
    self.CursorX, self.CursorY = x, y
    move = move:Length() > ScrH() * 0.12 * FrameTime() and self:GetAiming() and move:GetNormalized() or vector_origin

    self.Stick = LerpVector(1 - math.exp(-15 * FrameTime()), self.Stick or vector_origin, move)
    vm:SetPoseParameter("stick_x", math.max(self.Stick.x, -0.25))
    vm:SetPoseParameter("stick_y", self.Stick.y)
    vm:InvalidateBoneCache()

    local level = 1 / math.max(render.GetToneMappingScaleLinear().x, 0.01)
    if level < 1 then level = level ^ (1 / 2.2) end
    screen:SetVector("$color", Vector(level, level, level))
end

local function CreatePDA()
    local w, h = ScrW(), ScrH()
    local tall = math.Round(h * 0.94)
    local wide = math.Round(tall * 1.3795)
    local x, y = math.Round((w - wide) / 2 - tall * 0.0095), math.Round((h - tall) / 2 - tall * 0.0031)

    pda = vgui.Create("EditablePanel")
    pda:SetPos(x, y)
    pda:SetSize(wide, tall)
    pda:SetVisible(false)
    -- This is only the display surface. The physical model is the outer shell;
    -- never draw a second PDA case/frame inside its screen.
    pda.Paint = function(_, width, height)
        surface.SetDrawColor(9, 10, 10, 255)
        surface.DrawRect(0, 0, width, height)
    end

    -- The PDA display accepts left-clicks on its embedded controls, but a
    -- right-click on the empty display surface must never open a VGUI menu.
    pda.OnMousePressed = function(_, code)
        if code == MOUSE_RIGHT then return end
    end

    -- Never show the Sandbox context/tool browser on the PDA.
    -- The Helix schema can finish loading after this SWEP file, so defer
    -- attaching the real field terminal until SLP_OpenPDA becomes available.
    if (isfunction(SLP_OpenPDA)) then
        pda.SLPUIBuilt = true
        SLP_OpenPDA(pda, true)
    else
        pda.SLPWaitingForSLP = true
        pda.Paint = function(_, width, height)
            surface.SetDrawColor(12, 16, 17)
            surface.DrawRect(0, 0, width, height)
            draw.SimpleText("ЗАГРУЗКА ПОЛЕВОГО ТЕРМИНАЛА", "DermaDefaultBold",
                width / 2, height / 2, Color(150, 150, 142), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end

    target = GetRenderTargetEx("iwp_pda_" .. w .. "x" .. h, w, h, RT_SIZE_LITERAL, MATERIAL_RT_DEPTH_SEPARATE, 4 + 8, 0, IMAGE_FORMAT_BGRA8888)
    local place = Matrix()
    place:SetTranslation(Vector(x / w, y / h, 0))
    place:SetScale(Vector(wide / w, tall / h, 1))
    area = {
        { x = x, y = y, u = x / w, v = y / h },
        { x = x + wide, y = y, u = (x + wide) / w, v = y / h },
        { x = x + wide, y = y + tall, u = (x + wide) / w, v = (y + tall) / h },
        { x = x, y = y + tall, u = x / w, v = (y + tall) / h },
    }
    clean = GetRenderTargetEx("iwp_pda_clean_" .. w .. "x" .. h, w, h, RT_SIZE_LITERAL, MATERIAL_RT_DEPTH_NONE, 4 + 8, 0, 16)
    cleanMat:SetTexture("$basetexture", clean)
    screen:SetTexture("$basetexture", target)
    screen:SetMatrix("$basetexturetransform", place)
end

local function SetOpen(open)
    open = open == true
    if pda.Open == open then return end

    pda.Open = open
    if open then
        -- Make the actual screen panel the input target. Its child VGUI
        -- controls are laid out in the same screen-space rectangle used by
        -- the render target, so normal panel hit-testing can reach them.
        pda:SetVisible(true)
        pda:MakePopup()
        pda:MoveToFront()
        pda:SetMouseInputEnabled(true)
        gui.EnableScreenClicker(true)
    else
        pda:SetMouseInputEnabled(false)
        gui.EnableScreenClicker(false)
        CloseDermaMenus()
    end
    pda:SetKeyboardInputEnabled(false)
end

hook.Add("Think", "IWPPda_Open", function()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end

    local wep = ply:GetActiveWeapon()
    local held = ply:Alive() and not ply:InVehicle() and IsValid(wep) and wep:GetClass() == "weapon_iwp_pda"
    if held and not IsValid(pda) then CreatePDA() end
    if not IsValid(pda) then return end

    if (held and pda.SLPWaitingForSLP and isfunction(SLP_OpenPDA)) then
        pda.SLPWaitingForSLP = nil
        pda.SLPUIBuilt = true
        SLP_OpenPDA(pda, true)
    end

    if held and not pda:IsVisible() then shownAt = CurTime() end
    pda:SetVisible(held)
    SetOpen(held and wep:GetAiming() and wep:GetAimProgress() >= 1)
    pda.OnScreen = not pda.Open or not ply:ShouldDrawLocalPlayer()
    pda:SetPaintedManually(pda.OnScreen)
end)

hook.Add("PreDrawPlayerHands", "IWPPda_Glass", function(_, vm, _, wep)
    if wep:GetClass() ~= "weapon_iwp_pda" then return end

    local bone = vm:GetBoneMatrix(vm:LookupBone("b_wpn_display") or 0)
    if not bone then return end

    local eye = EyePos()
    local center = bone * Vector(0, -0.687, 0.548)
    if (eye - center):Dot(bone:GetUp()) <= 0 then return end

    local lift = 0.4 / eye:Distance(center)
    local function Corner(x, y) return LerpVector(lift, bone * Vector(x, y, 0.548), eye) end

    render.SetColorMaterial()
    render.OverrideColorWriteEnable(true, false)
    render.OverrideDepthEnable(true, true)
    render.DrawQuad(Corner(-1.24, -2.396), Corner(-1.24, 1.023), Corner(1.24, 1.023), Corner(1.24, -2.396))
    render.OverrideDepthEnable(false, false)
    render.OverrideColorWriteEnable(false, false)
end)

hook.Add("PostDrawPlayerHands", "IWPPda_Clean", function(_, _, _, wep)
    if not IsValid(pda) or not pda.Open or wep:GetClass() ~= "weapon_iwp_pda" then return end

    render.CopyRenderTargetToTexture(clean)
    cleanFrame = FrameNumber()
end)

hook.Add("RenderScreenspaceEffects", "IWPPda_Clean", function()
    if cleanFrame ~= FrameNumber() then return end

    local tone = render.GetToneMappingScaleLinear()
    render.SetToneMappingScaleLinear(Vector(1, 1, 1))
    cam.Start2D()
    surface.SetMaterial(cleanMat)
    surface.SetDrawColor(255, 255, 255)
    surface.DrawPoly(area)
    cam.End2D()
    render.SetToneMappingScaleLinear(tone)
end)

hook.Add("PostRenderVGUI", "IWPPda_Draw", function()
    if not IsValid(pda) or not pda:IsVisible() or not pda.OnScreen then return end

    render.PushRenderTarget(target)
    cam.Start2D()
    render.Clear(0, 0, 0, 255, true)
    if CurTime() > shownAt + 0.85 then pda:PaintManual() end
    cam.End2D()
    render.PopRenderTarget()
end)

-- Let the embedded VGUI receive real mouse input. Converting mouse buttons
-- into weapon attacks caused RMB to invoke SecondaryAttack again and close
-- the raised PDA as soon as the player tried to interact with its screen.

hook.Add("OnTextEntryGetFocus", "IWPPda_Keyboard", function(entry)
    if IsValid(pda) and entry:HasParent(pda) then pda:SetKeyboardInputEnabled(true) end
end)

hook.Add("OnTextEntryLoseFocus", "IWPPda_Keyboard", function(entry)
    if IsValid(pda) and entry:HasParent(pda) then pda:SetKeyboardInputEnabled(false) end
end)

hook.Add("OnScreenSizeChanged", "IWPPda_Size", function()
    if IsValid(pda) then pda:Remove() end
end)
