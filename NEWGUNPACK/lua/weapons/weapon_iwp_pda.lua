AddCSLuaFile()
DEFINE_BASECLASS("weapon_sand_base")

SWEP.Base           = "weapon_sand_base"
SWEP.PrintName      = "ПДА"
SWEP.Author         = "rtx"
SWEP.Purpose        = "Персональный полевой информационный терминал сталкера. Служит для связи, получения сводок, просмотра данных и ведения личного архива."
SWEP.Instructions   = "Нажмите ПКМ, чтобы поднять экран ПДА. Повторное нажатие убирает устройство."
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

if SERVER then return end

local screen = Material("models/weapons/iwp/shared/pda_screen")
local pda, target, shownAt, area, clean, cleanFrame
local cleanMat = CreateMaterial("iwp_pda_clean", "UnlitGeneric", { ["$basetexture"] = "vgui/white", ["$ignorez"] = 1, ["$vertexcolor"] = 1 })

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

local function CreateTasks()
    local scroll = vgui.Create("DScrollPanel")
    local list = scroll:Add("Panel")
    list:Dock(TOP)
    scroll.Paint = function(_, w, h)
        surface.SetDrawColor(12, 16, 17)
        surface.DrawRect(0, 0, w, h)
    end

    list.Think = function() list:SetTall(math.max(#emissions.msgs, 1) * ScrH() / 18 + 10) end
    list.Paint = function(_, _, h)
        if #emissions.msgs == 0 then draw.SimpleText("No messages", "Emissions_Notice", 16, 16, Color(135, 123, 116)) end

        local size = ScrH() / 18
        for k, message in ipairs(emissions.msgs) do
            emissions.draw_msg(message, 16, h - k * size + 6, 255)
        end
    end

    return scroll
end

local function ShowOptions(tools, button)
    tools.Pages = tools.Pages or {}

    local page = tools.Pages[button.Name]
    if not IsValid(page) then
        page = vgui.Create("ControlPanel")
        page.Name = button.Name
        page:FillViaTable({ Text = button.Text, ControlPanelBuildFunction = button.ControlPanelBuildFunction })
        tools.Pages[button.Name] = page
    end
    tools:SetActive(page)

    local command = button.Command or ""
    if string.StartWith(command, "gmod_tool ") then
        RunConsoleCommand("gmod_toolmode", button.Name)
    elseif #command > 1 then
        RunConsoleCommand(unpack(string.Split(command, " ")))
    end
end

local function CreateTools(id, tab)
    local tools = vgui.Create("ToolPanel")
    tools:SetTabID(id)
    tools:LoadToolsFromTable(tab.Items)

    for _, category in ipairs(tools.List.pnlCanvas:GetChildren()) do
        for _, button in ipairs(category:GetChildren()) do
            if button ~= category.Header then button.DoClick = function() ShowOptions(tools, button) end end
        end
    end

    return tools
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
    local edge = math.ceil(tall * 0.02)
    pda:DockPadding(edge, edge, edge, edge)
    pda.Paint = function(_, width, height)
        surface.SetDrawColor(12, 16, 17)
        surface.DrawRect(edge, edge, width - edge * 2, height - edge * 2)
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
    if pda.Open == open then return end

    pda.Open = open
    if open then
        pda:MakePopup()
    else
        pda:SetMouseInputEnabled(false)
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

hook.Add("CreateMove", "IWPPda_Buttons", function(cmd)
    if not IsValid(pda) or not pda.Open then return end

    if input.IsMouseDown(MOUSE_LEFT) then cmd:AddKey(IN_ATTACK) end
    if input.IsMouseDown(MOUSE_RIGHT) then cmd:AddKey(IN_ATTACK2) end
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
