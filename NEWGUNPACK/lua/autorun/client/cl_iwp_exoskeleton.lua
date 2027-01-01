local key = CreateClientConVar("cl_iwp_key_exoskeleton", "none", true, false, "Key that takes off the exoskeleton")
local vignette = Material("models/weapons/iwp/fx/exo_vignette")
local glass = {}
local held = false
local power, tired, hurt = 1, false, false
local breath, breathName

sound.Add({ name = "IWP.Exo.Breath", channel = CHAN_STATIC, volume = 1, level = 0, sound = "iwp/exo/breath.wav" })
sound.Add({ name = "IWP.Exo.Hurt", channel = CHAN_STATIC, volume = 1, level = 0, sound = "iwp/exo/low_health.wav" })

local function KeyCode()
    local name = string.lower(string.Trim(key:GetString()))
    if name == "" or name == "none" then return 0 end

    return math.max(input.GetKeyCode(name), 0)
end

hook.Add("PreDrawHUD", "IWP_ExoVisor", function()
    if SandSwep.RenderingPIP then return end

    local ply = LocalPlayer()
    if not IsValid(ply) or not ply:Alive() or ply:ShouldDrawLocalPlayer() or ply:GetViewEntity() ~= ply then return end

    local stage = ply:GetNWInt("IWPExoStage")
    if stage < 1 then return end

    glass[stage] = glass[stage] or Material("models/weapons/iwp/fx/exo_visor_" .. stage)
    render.UpdateScreenEffectTexture()
    render.SetMaterial(glass[stage])
    render.DrawScreenQuad()

    cam.Start2D()
    surface.SetMaterial(vignette)
    surface.SetDrawColor(255, 255, 255)
    surface.DrawTexturedRect(0, 0, ScrW(), ScrH())
    cam.End2D()
end)

local function Breathe(name)
    if name == breathName then return end

    if breath then breath:FadeOut(0.5) end
    breath, breathName = nil, name
    if not name then return end

    breath = CreateSound(LocalPlayer(), name)
    breath:SetSoundLevel(0)
    breath:Play()
end

timer.Create("IWP_ExoBreath", 0.25, 0, function()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end

    local sprints = ply:KeyDown(IN_SPEED) and ply:OnGround() and ply:GetVelocity():Length2D() > ply:GetWalkSpeed()
    power = math.Clamp(power + (sprints and -0.0125 or 0.004), 0, 1)
    tired = power < (tired and 0.24 or 0.1)
    hurt = ply:Health() < ply:GetMaxHealth() * (hurt and 0.3 or 0.29)

    local worn = ply:Alive() and ply:GetNWInt("IWPExoStage") > 0
    Breathe(worn and (hurt and "IWP.Exo.Hurt" or tired and "IWP.Exo.Breath") or nil)
end)

hook.Add("Think", "IWP_ExoKey", function()
    local code = KeyCode()
    local down = code > 0 and input.IsButtonDown(code)
    local pressed = down and not held
    held = down
    if not pressed or vgui.CursorVisible() then return end

    if LocalPlayer():GetNWInt("IWPExoStage") > 0 then RunConsoleCommand("iwp_exoskeleton_drop") end
end)

hook.Add("PopulateToolMenu", "IWP_Options", function()
    spawnmenu.AddToolMenuOption("Options", "SandSwep", "iwp_options", "I.W.P.", "", "", function(panel)
        panel:ClearControls()
        panel:Help("Press MOUSE2 to unbind.")

        local row = vgui.Create("DPanel", panel)
        row:SetTall(24)
        row:SetPaintBackground(false)

        local text = vgui.Create("DLabel", row)
        text:SetText("Take off exoskeleton")
        text:SetDark(true)
        text:Dock(LEFT)
        text:SetWide(150)

        local binder = vgui.Create("DBinder", row)
        binder:Dock(FILL)
        binder:SetValue(KeyCode())

        function binder:OnChange(code)
            local name = code and code > 0 and input.GetKeyName(code)
            RunConsoleCommand("cl_iwp_key_exoskeleton", name and string.lower(name) or "none")
        end

        function binder:DoRightClick()
            self:SetValue(0)
        end

        panel:AddItem(row)
    end)
end)

list.Set("ContentCategoryIcons", "Sandstorm - IWP", "vgui/sandswep_iwp_logo")
