-- Server-schema override for the packed IWP PDA. The GMA is never modified.
-- This file is included after mounted addons, so the original SWEP definition exists.
local BaseClass = baseclass.Get("weapon_sand_base")
local original = weapons.GetStored("weapon_iwp_pda")
if (!istable(original)) then
    ErrorNoHalt("[SLP PDA] weapon_iwp_pda is not registered. Check IWP addon load order.\n")
    return
end
local SWEP = table.Copy(original)

SWEP.Base           = "weapon_sand_base"
SWEP.PrintName      = "ПДА"
SWEP.Author         = "rtx"
SWEP.Purpose        = "Персональный полевой информационный терминал сталкера. Служит для связи, получения сводок, просмотра данных и ведения личного архива."
SWEP.Instructions   = "Нажмите ПКМ, чтобы поднять или опустить экран ПДА."
SWEP.Category       = "S.T.A.L.K.E.R."
SWEP.SubCategory    = "Снаряжение"
SWEP.Spawnable      = true
SWEP.NoMagCheck     = true

SWEP.ViewModel      = "models/weapons/v_iwp_pda.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_pda.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "slam"
SWEP.Slot           = 5
SWEP.SlotPos        = 240
SWEP.DrawCrosshair  = false
SWEP.AutoSwitchTo   = false
SWEP.AutoSwitchFrom = false

SWEP.Primary.ClipSize    = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic   = false
SWEP.Primary.Ammo        = "none"

SWEP.FireModes       = { "semi" }
SWEP.DefaultFireMode = "semi"
SWEP.ChamberRound    = false
SWEP.ShellModel      = ""
SWEP.StartingMags    = 0
SWEP.IdleFidgetTime  = 0
SWEP.HolsterSound    = "SandSwep.SS.Holster_Sidearm_1p"
SWEP.SprintPos       = Vector(1, -2, -3)
SWEP.SprintAng       = Angle(-12, 20, -8)
SWEP.CameraAnimScale = 0.5

SWEP.AimTime         = 0.3
SWEP.AimInSound      = nil
SWEP.AimOutSound     = nil
SWEP.Sights          = { { Name = "SCREEN", Pos = Vector(0, 0, 0), Ang = Angle(0, 0, 0), Zoom = 1, ViewModelFOV = 24.488 } }

sound.Add({ name = "IWP.pda.draw", channel = CHAN_ITEM, volume = 1, level = 65, sound = { "iwp/pda/draw_1.ogg", "iwp/pda/draw_2.ogg", "iwp/pda/draw_3.ogg" } })

function SWEP:GetAnimEntry(name)
    self.Clips = self.Clips or {}
    self.Clips[name] = self.Clips[name] or { Seq = name }
    return self.Clips[name]
end

function SWEP:CountCharges() return "" end
function SWEP:GetMagSize() return 1 end
function SWEP:GetRoundsInMag() return 1 end
function SWEP:GetMags() return {} end
function SWEP:IsChambered() return true end
function SWEP:IsBoltLocked() return false end
function SWEP:AbsorbReserveAmmo() end
function SWEP:EquipAmmo() end
function SWEP:Resupply() end
function SWEP:CanStartReload() return false end
function SWEP:WantsAimToggle() return true end
function SWEP:TogglePointAim() end
function SWEP:UpdateFocus() end

function SWEP:Deploy()
    self:EmitSound("IWP.pda.draw")

    return BaseClass.Deploy(self)
end

function SWEP:SetAimState(raised)
    if raised == self:GetAiming() then return end

    BaseClass.SetAimState(self, raised)
    local name = raised and "aim_in" or "aim_out"
    self:PlayAnim(name, self:GetAnimLength(name) / self.AimTime)
end

function SWEP:PlayIdleAnim()
    if self:GetAiming() then return self:PlayLoopAnim("aim_idle") end

    BaseClass.PlayIdleAnim(self)
end

function SWEP:StartHolster(wep)
    local raised = self:GetAimProgress()
    BaseClass.StartHolster(self, wep)
    if raised <= 0 then return end

    self:SetAimFrom(raised)
    self:SetAimChangeTime(CurTime())
    self:PlayAnim("aim_holster")
    self:SetIdleTime(0)
end

function SWEP:PrimaryAttack()
    if self:GetAimProgress() < 1 or CurTime() < self:GetNextPrimaryFire() then return end

    self:PlayAnim("aim_click")
    self:SetNextPrimaryFire(CurTime() + self:GetAnimLength("aim_click"))
end

-- Register the replacement on both realms before client-only render code is evaluated.
weapons.Register(SWEP, "weapon_iwp_pda")

if SERVER then return end

local screen = Material("models/weapons/iwp/shared/pda_screen")
local pda, target, shownAt, area, clean, cleanFrame
local cleanMat = CreateMaterial("iwp_pda_clean", "UnlitGeneric", { ["$basetexture"] = "vgui/white", ["$ignorez"] = 1, ["$vertexcolor"] = 1 })

concommand.Add("slp_iwp_pda_diag", function()
    local definition = weapons.GetStored("weapon_iwp_pda")
    local ply = LocalPlayer()
    local active = IsValid(ply) and ply:GetActiveWeapon() or NULL
    local embedded = ix and ix.gui and ix.gui.slpPDAEmbedded

    print("[SLP PDA DIAG] ----------")
    print("[SLP PDA DIAG] Stored PrintName: " .. tostring(definition and definition.PrintName))
    print("[SLP PDA DIAG] Stored Base: " .. tostring(definition and definition.Base))
    print("[SLP PDA DIAG] Active weapon: " .. (IsValid(active) and active:GetClass() or "none"))
    print("[SLP PDA DIAG] SLP_OpenPDA: " .. tostring(isfunction(SLP_OpenPDA)))
    print("[SLP PDA DIAG] Embedded SLP panel: " .. tostring(IsValid(embedded)))
    print("[SLP PDA DIAG] Sandbox context menu visible: " .. tostring(IsValid(g_ContextMenu) and g_ContextMenu:IsVisible()))
    print("[SLP PDA DIAG] ----------")
end)




local function IsPhysicalPDACurrentlyHeld()
    local ply = LocalPlayer()
    if not IsValid(ply) then return false end
    local weapon = ply:GetActiveWeapon()
    return IsValid(weapon) and weapon:GetClass() == "weapon_iwp_pda"
end

-- Prevent the Sandbox context menu from appearing while the physical PDA is active.
hook.Add("ContextMenuEnabled", "IWPPda_DisableSandboxContextMenu", function()
    if IsPhysicalPDACurrentlyHeld() then return false end
end)

hook.Add("ContextMenuOpen", "IWPPda_BlockSandboxContextMenu", function()
    if IsPhysicalPDACurrentlyHeld() then return false end
end)

function SWEP:GetViewModelPosition(pos, ang)
    local eyePos, eyeAng = Vector(pos), Angle(ang)
    local raised = self:GetAimProgress()
    pos, ang = BaseClass.GetViewModelPosition(self, pos, ang)

    return LerpVector(raised, pos, eyePos), LerpAngle(raised, ang, eyeAng)
end

function SWEP:PreDrawViewModel(vm)
    BaseClass.PreDrawViewModel(self, vm)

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

local RequestLowerPhysicalPDA
local rightMouseWasDown = false

local function CreatePDA()
    local w, h = ScrW(), ScrH()
    local tall = math.Round(h * 0.94)
    local wide = math.Round(tall * 1.3795)
    local x, y = math.Round((w - wide) / 2 - tall * 0.0095), math.Round((h - tall) / 2 - tall * 0.0031)

    pda = vgui.Create("EditablePanel")
    pda:SetPos(x, y)
    pda:SetSize(wide, tall)
    pda:SetVisible(false)
    local edge = math.ceil(tall * 0.02)
    pda:DockPadding(edge, edge, edge, edge)
    pda.Paint = function(_, width, height)
        surface.SetDrawColor(9, 10, 10, 255)
        surface.DrawRect(0, 0, width, height)
    end
    pda.OnMousePressed = function(_, code)
        if code == MOUSE_RIGHT and RequestLowerPhysicalPDA then
            RequestLowerPhysicalPDA()
            return true
        end
    end

    -- Keep the physical IWP/Sandstorm device and its native animations.
    -- Replace only the original Sandbox tools page with the SLP field terminal.
    if isfunction(SLP_OpenPDA) then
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
    if pda.Open == open then return end

    pda.Open = open
    if open then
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

-- One authoritative close path is shared by the VGUI mouse event and the
-- engine's +attack2 bind. This avoids depending on a polled mouse edge while
-- the render-target panel owns the screen clicker.
RequestLowerPhysicalPDA = function()
    local ply = LocalPlayer()
    if not IsValid(ply) then return false end
    local weapon = ply:GetActiveWeapon()
    if not IsValid(weapon) or weapon:GetClass() ~= "weapon_iwp_pda" then return false end
    if not isfunction(weapon.GetAiming) or not weapon:GetAiming() then return false end
    if IsValid(pda) and pda.SLPCloseRequested then return true end

    if IsValid(pda) then
        -- Do not hide/disable the terminal optimistically. The server owns the
        -- SandStorm aim transition; the Think hook closes the screen only
        -- after GetAiming() replicates as false.
        pda.SLPCloseRequested = true
    end

    net.Start("SLP_IWP_PDA_Close")
    net.SendToServer()
    return true
end

hook.Add("PlayerBindPress", "IWPPda_CloseOnSingleRMB", function(ply, bind, pressed)
    if ply ~= LocalPlayer() or not pressed or bind ~= "+attack2" then return end
    local weapon = ply:GetActiveWeapon()
    if IsValid(weapon) and weapon:GetClass() == "weapon_iwp_pda"
        and isfunction(weapon.GetAiming) and weapon:GetAiming() then
        RequestLowerPhysicalPDA()
        return true
    end
end)

-- VGUI owns the mouse while the physical PDA screen is open, so the RMB
-- may never reach +attack2. This hook receives presses on child controls too.
hook.Add("VGUIMousePressed", "IWPPda_CloseFromVGUI", function(panel, mouseCode)
    if (mouseCode ~= MOUSE_RIGHT or not IsValid(pda) or not pda.Open) then return end
    local ply = LocalPlayer()
    if (!IsValid(ply)) then return end
    local weapon = ply:GetActiveWeapon()
    if (!IsValid(weapon) or weapon:GetClass() ~= "weapon_iwp_pda"
        or !isfunction(weapon.GetAiming) or !weapon:GetAiming()) then return end

    RequestLowerPhysicalPDA()
    return true
end)

-- input.WasMousePressed is sampled from CreateMove and still sees mouse presses
-- while the screen clicker/VGUI owns focus (unlike the weapon +attack2 bind).
hook.Add("CreateMove", "IWPPda_CloseFromCreateMove", function(cmd)
    if (!input.WasMousePressed(MOUSE_RIGHT)) then return end

    local ply = LocalPlayer()
    if (!IsValid(ply)) then return end

    local weapon = ply:GetActiveWeapon()
    if (!IsValid(weapon) or weapon:GetClass() ~= "weapon_iwp_pda"
        or !isfunction(weapon.GetAiming) or !weapon:GetAiming()) then return end

    RequestLowerPhysicalPDA()
end)

hook.Add("Think", "IWPPda_Open", function()

    local ply = LocalPlayer()
    if not IsValid(ply) then return end

    local wep = ply:GetActiveWeapon()
    local held = ply:Alive() and not ply:InVehicle() and IsValid(wep) and wep:GetClass() == "weapon_iwp_pda"

    -- Read the physical mouse state directly: when the PDA render panel owns
    -- the screen clicker, +attack2 may never reach PlayerBindPress and the
    -- actual click target is a nested SLP child rather than the root panel.
    local rightMouseDown = input.IsMouseDown(MOUSE_RIGHT)
    local rightMousePressed = rightMouseDown and not rightMouseWasDown
    rightMouseWasDown = rightMouseDown
    if held and wep:GetAiming() and rightMousePressed and not (IsValid(pda) and pda.SLPCloseRequested) then
        RequestLowerPhysicalPDA()
    end

    if held and not IsValid(pda) then CreatePDA() end
    if not IsValid(pda) then return end

    -- The schema client file may finish loading after the SWEP is first equipped.
    -- Build the SLP terminal once the shared opener becomes available.
    if held and pda.SLPWaitingForSLP and isfunction(SLP_OpenPDA) then
        pda.SLPWaitingForSLP = nil
        pda.SLPUIBuilt = true
        pda:Clear()
        SLP_OpenPDA(pda, true)
    end

    -- Re-arm the next raise only after SandStorm confirms that the PDA is lowered.
    if not held or not wep:GetAiming() then
        pda.SLPCloseRequested = nil
    end

    if held and not pda:IsVisible() then shownAt = CurTime() end
    pda:SetVisible(held)
    local shouldOpen = held and wep:GetAiming() and wep:GetAimProgress() >= 1
    SetOpen(shouldOpen)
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



hook.Add("OnTextEntryGetFocus", "IWPPda_Keyboard", function(entry)
    if IsValid(pda) and entry:HasParent(pda) then pda:SetKeyboardInputEnabled(true) end
end)

hook.Add("OnTextEntryLoseFocus", "IWPPda_Keyboard", function(entry)
    if IsValid(pda) and entry:HasParent(pda) then pda:SetKeyboardInputEnabled(false) end
end)

hook.Add("OnScreenSizeChanged", "IWPPda_Size", function()
    if IsValid(pda) then pda:Remove() end
end)
