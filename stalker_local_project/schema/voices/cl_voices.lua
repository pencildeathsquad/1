-- S.T.A.L.K.E.R. the Local Project
-- Spatial MP3 playback and the faction-specific Voice Commands help section.
if (!CLIENT) then return end

local activeChannels = {}

hook.Add("Think", "SLP_Voices_Update3DPositions", function()
    for channel, speaker in pairs(activeChannels) do
        if (!IsValid(channel)) then
            activeChannels[channel] = nil
        elseif (IsValid(speaker)) then
            channel:SetPos(speaker:GetPos())
        end
    end
end)

local function PlaySequenceLine(speaker, paths, index, isYell, fadeDistance)
    local path = paths[index]
    if (!path) then return end

    if (!IsValid(speaker)) then return end

    sound.PlayFile("sound/" .. path, "3d", function(channel, errorCode, errorText)
        if (!IsValid(channel)) then
            ErrorNoHalt("[SLP Voices] MP3 playback failed for " .. tostring(path) .. ": " .. tostring(errorText or errorCode) .. "\n")
            timer.Simple(0.05, function()
                PlaySequenceLine(speaker, paths, index + 1, isYell, fadeDistance)
            end)
            return
        end

        -- Yell voice lines receive an additional 15% gain over the previous maximum.
        channel:SetVolume(isYell and 1.15 or 0.88)
        channel:SetPos(speaker:GetPos())
        channel:Set3DFadeDistance(70, fadeDistance)
        channel:Play()

        activeChannels[channel] = speaker

        local function WaitForEnd()
            if (!IsValid(channel)) then
                activeChannels[channel] = nil
                return
            end

            if (channel:GetState() == GMOD_CHANNEL_STOPPED) then
                activeChannels[channel] = nil
                channel:Stop()
                PlaySequenceLine(speaker, paths, index + 1, isYell, fadeDistance)
                return
            end

            timer.Simple(0.1, WaitForEnd)
        end

        timer.Simple(0.15, WaitForEnd)
    end)
end

net.Receive("SLP_Voices_PlaySequence", function()
    local speaker = net.ReadEntity()
    local isYell = net.ReadBool()
    local count = net.ReadUInt(8)
    local paths = {}

    for i = 1, count do
        paths[i] = net.ReadString()
    end

    if (!IsValid(speaker) or count == 0) then return end

    local range = ix.config.Get("chatRange", 280)
    if (isYell) then
        range = range * 2
    end

    PlaySequenceLine(speaker, paths, 1, isYell, math.max(range, 180))
end)

local function GetLocalVoiceSet()
    local client = LocalPlayer()
    if (!IsValid(client) or !Schema.voices) then return nil end

    local character = client:GetCharacter()
    if (!character) then return nil end

    local factionValue = character:GetFaction()
    local faction

    if (ix.faction and ix.faction.indices) then
        faction = ix.faction.indices[factionValue]
    end

    if (!faction and ix.faction and ix.faction.teams) then
        faction = ix.faction.teams[factionValue]
    end

    if (!faction and ix.faction and ix.faction.indices) then
        for _, info in pairs(ix.faction.indices) do
            if (info.uniqueID == factionValue or info.index == factionValue) then
                faction = info
                break
            end
        end
    end

    local factionID = faction and faction.uniqueID or tostring(factionValue or "")
    return Schema.voices.GetSet(factionID)
end

hook.Add("PopulateHelpMenu", "SLP_Voices_HelpMenu", function(tabs)
    -- Always expose the section. This also makes missing faction registrations
    -- visible instead of silently hiding the whole feature.
    local set = GetLocalVoiceSet()
    local lines = set and set.lines or {}

    tabs["голосовые команды"] = function(container)
        local header = container:Add("DLabel")
        header:Dock(TOP)
        header:DockMargin(8, 4, 8, 12)
        header:SetFont("ixSmallFont")
        header:SetText("ГОЛОСОВЫЕ КОМАНДЫ ГРУППИРОВКИ")
        header:SetTextColor(Color(218, 139, 77))
        header:SetExpensiveShadow(1, color_black)
        header:SizeToContents()

        local description = container:Add("DLabel")
        description:Dock(TOP)
        description:DockMargin(8, 0, 8, 12)
        description:SetFont("ixSmallFont")
        description:SetText(#lines > 0 and "Нажмите «КОПИРОВАТЬ», вставьте полную фразу в обычный IC-чат или /y и отправьте сообщение. Реплика прозвучит голосом вашего персонажа." or "Для текущей группировки голосовой набор пока не подключён. Сейчас добавлен набор Монолита.")
        description:SetTextColor(Color(190, 188, 176))
        description:SetWrap(true)
        description:SetAutoStretchVertical(true)
        description:SizeToContents()

        for _, entry in ipairs(lines) do
            local row = container:Add("Panel")
            row:Dock(TOP)
            row:DockMargin(4, 0, 4, 6)
            row:SetTall(66)
            row:DockPadding(10, 7, 10, 7)
            row.Paint = function(_, w, h)
                surface.SetDrawColor(24, 26, 23, 235)
                surface.DrawRect(0, 0, w, h)
                surface.SetDrawColor(112, 103, 87, 70)
                surface.DrawOutlinedRect(0, 0, w, h, 1)
                surface.SetDrawColor(184, 105, 54, 140)
                surface.DrawRect(0, 0, 2, h)
            end

            local copy = row:Add("DButton")
            copy:Dock(RIGHT)
            copy:SetWide(142)
            copy:SetText("КОПИРОВАТЬ")
            copy:SetFont("ixSmallFont")
            copy:SetTextColor(Color(224, 220, 207))
            copy.Paint = function(self, w, h)
                surface.SetDrawColor(self:IsHovered() and Color(86, 57, 35, 245) or Color(48, 40, 31, 235))
                surface.DrawRect(0, 0, w, h)
                surface.SetDrawColor(184, 105, 54, 160)
                surface.DrawOutlinedRect(0, 0, w, h, 1)
            end
            copy.DoClick = function()
                SetClipboardText(entry.phrase)
                surface.PlaySound("buttons/button15.wav")
            end

            local phrase = row:Add("DLabel")
            phrase:Dock(FILL)
            phrase:DockMargin(0, 0, 10, 0)
            phrase:SetFont("ixSmallFont")
            phrase:SetText(entry.phrase)
            phrase:SetTextColor(Color(224, 220, 207))
            phrase:SetWrap(true)
            phrase:SetContentAlignment(4)
            phrase:SetExpensiveShadow(1, color_black)
        end
    end
end)
