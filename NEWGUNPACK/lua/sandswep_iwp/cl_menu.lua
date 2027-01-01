local Look = SandSwep.AttInternal
local COL_TEXT, COL_DIM, COL_LINE, COL_RED = Look.COL_TEXT, Look.COL_DIM, Look.COL_LINE, Look.COL_RED
local COL_ROW = Look.COL_ROW
local SpacedWidth, DrawSpaced, Truncate, MenuButton = Look.SpacedWidth, Look.DrawSpaced, Look.Truncate, Look.MenuButton
local COL_HOVER = Color(COL_RED.r, COL_RED.g, COL_RED.b, 80)
local COL_GOOD, COL_BAD = Color(142, 196, 112), Color(224, 92, 74)
local COL_PICTURE = Color(COL_ROW.r, COL_ROW.g, COL_ROW.b)
local COL_LATER, COL_LATER_DIM = Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, 135), Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, 90)
local COL_TRACK = Color(COL_LINE.r, COL_LINE.g, COL_LINE.b, 45)

local FONT_HEAD, FONT_ITEM, FONT_SMALL = "SandAtt_Slot", "SandAtt_Item", "SandAtt_Small"
local EDGE = 0.03
local BUTTON_W, TAB_W, BUTTON_H, BUTTON_GAP = 120, 150, 30, 6
local LIST_W, BOTTOM_H, GAP = 604, 216, 16
local TILE_W, UPGRADE_H, LABEL_H = 168, 74, 24
local TIER_X, TIER_STEP = 32, 194
local STACK_GAP, TRACK_GAP, TILE_GAP = 4, 12, 4
local ROW_H = 24
local STATS_W, PANEL_PAD = 470, 20
local SHEET, SHEET_COLUMNS, CELL_ASPECT = "sandswep/iwp/parts/%s.jpg", 4, 2
local PREVIEW_LIGHT = 1.35
local UPDATE_INTERVAL = 1 / 60
local GOOD_HIGH, GOOD_LOW = 1, -1

local TABS = { { id = "upgrades", title = "UPGRADES" }, { id = "attachments", title = "ATTACHMENTS" } }
local lastTab = "upgrades"

local KINDS = {
    recoil = { label = "Recoil", stat = "Recoil", shots = { 0, 1, 2 } },
    accuracy = { label = "Accuracy", stat = "Spread", inverse = true, shots = { 3, 4 } },
    velocity = { label = "Velocity", stat = "Velocity", shots = { 5, 6 } },
    rpm = { label = "Fire rate", stat = "RPM", shots = { 7, 8 } },
    reliability = { label = "Jams", stat = "MalfunctionChance", shots = { 9, 10 } },
    wear = { label = "Wear", stat = "Wear", shots = { 9, 10 } },
    handling = { label = "Handling", stat = "AimTime", inverse = true, shots = { 11, 12 } },
    weight = { label = "Mobility", stat = "AimMoveSpeed", shots = { 13 } },
    ammo = { label = "Rounds", shots = { 14 } },
    firemode = { label = "Fire mode", shots = { 15 } },
}

local STATE_TEXT = {
    on = { "Installed", COL_TEXT }, open = { "Available", COL_DIM },
    other = { "Replaces the installed one", COL_DIM }, locked = { "Needs the previous upgrade", COL_BAD },
}

local ROWS = {
    { label = "Accuracy", stat = "Spread", sign = GOOD_LOW },
    { label = "Recoil control", stat = "Recoil", sign = GOOD_LOW },
    { label = "Handling", stat = "AimTime", sign = GOOD_LOW },
    { label = "Mobility", stat = "AimMoveSpeed", sign = GOOD_HIGH },
    { label = "Reliability", stat = "MalfunctionChance", sign = GOOD_LOW, jams = true },
    { label = "Durability", stat = "Wear", sign = GOOD_LOW, wear = true },
    { label = "Fire rate", stat = "RPM", sign = GOOD_HIGH, value = function(wep, ratio) return math.Round(wep:GetRPM() * ratio) .. " rpm" end },
    { label = "Bullet speed", stat = "Velocity", sign = GOOD_HIGH, value = function(wep, ratio) return math.Round(wep:GetMuzzleVelocity() * ratio) .. " m/s" end },
}

local CHANGES = {
    { "Recoil", "Recoil" }, { "RecoilLateral", "Sideways recoil" }, { "Spread", "Spread" }, { "RPM", "Fire rate" }, { "Velocity", "Bullet speed" },
    { "AimTime", "Aim time" }, { "AimMoveSpeed", "Speed while aiming" }, { "MalfunctionChance", "Jams" }, { "Wear", "Wear" },
    { "Damage", "Damage" }, { "ReloadSpeed", "Reload speed" }, { "CycleSpeed", "Cycling speed" },
}
local HIGHER_IS_BETTER = { RPM = true, Velocity = true, AimMoveSpeed = true, Damage = true, ReloadSpeed = true, CycleSpeed = true }

local function Percent(mult)
    return string.format("%+d%%", math.Round((mult - 1) * 100))
end

local function Goodness(mult, sign)
    return sign == GOOD_LOW and 1 / math.max(mult, 0.05) or mult
end

local function CanJam(wep)
    return istable(wep.Malfunctions) and (wep.Malfunctions.Chance or 1) > 0
end

local function KindOf(wep, def)
    if def.UpgradeKind == "reliability" and not CanJam(wep) then return KINDS.wear end
    return KINDS[def.UpgradeKind]
end

local function ChangeLines(wep, def)
    local lines, jams = {}, CanJam(wep)

    for _, entry in ipairs(CHANGES) do
        local stat, label = entry[1], entry[2]
        local mult = def.Stats and def.Stats[stat]
        if stat == "RecoilLateral" and mult then mult = mult * (def.Stats.Recoil or 1) end
        if stat == "MalfunctionChance" and not jams then mult = nil end

        if mult and math.Round((mult - 1) * 100) ~= 0 then
            local better = (mult > 1) == (HIGHER_IS_BETTER[stat] or false)
            lines[#lines + 1] = { label = label, value = Percent(mult), better = better }
        end
    end

    if def.MagBonus then lines[#lines + 1] = { label = "Magazine", value = "+" .. def.MagBonus, better = true } end
    if def.FireModes then lines[#lines + 1] = { label = "Fire modes", value = table.concat(def.FireModes, ", ", 2), better = true } end

    return lines
end

local function ShortStat(def, kind)
    if def.MagBonus then return "+" .. def.MagBonus end

    local mult = kind.stat and def.Stats and def.Stats[kind.stat]
    if not mult then return "" end
    return Percent(kind.inverse and 1 / mult or mult)
end

local function Attach(wep, slotName, id)
    local fitted = wep:GetSlotAttachment(slotName) == id
    RunConsoleCommand("sandswep_attach", slotName, fitted and "none" or id)
    SandSwep.UISound(fitted and "ui_remove" or "ui_attach")
end

local function TileState(wep, tile)
    local fitted = wep:GetSlotAttachment(tile.slotName)
    if fitted == tile.id then return "on" end
    if not wep:SlotAvailable(tile.slotName) then return "locked" end
    return fitted and "other" or "open"
end

local function Fill(x, y, w, h, col)
    surface.SetDrawColor(col.r, col.g, col.b, col.a)
    surface.DrawRect(x, y, w, h)
end

local function Wrap(text, font, width)
    local lines, current = {}, nil

    for word in string.gmatch(text, "%S+") do
        local longer = current and (current .. " " .. word) or word
        if current and SpacedWidth(longer, font, 0) > width then
            lines[#lines + 1] = current
            current = word
        else
            current = longer
        end
    end

    lines[#lines + 1] = current
    return lines
end

local function PartSheet(wep)
    local path = string.format(SHEET, string.sub(wep:GetClass(), #"weapon_iwp_" + 1))
    if file.Exists("materials/" .. path, "GAME") then return Material(path, "smooth mips") end
end

local function DrawPart(menu, shot, x, y, w, h, alpha)
    if not menu.sheet then return end

    local size = 1 / SHEET_COLUMNS
    local shown = math.min(CELL_ASPECT * h / w, 1)
    local u, v = (shot % SHEET_COLUMNS) * size, (math.floor(shot / SHEET_COLUMNS) + (1 - shown) * 0.5) * size
    surface.SetMaterial(menu.sheet)
    surface.SetDrawColor(255, 255, 255, 255 * alpha)
    surface.DrawTexturedRectUV(x, y, w, h, u, v, u + size, v + size * shown)
end

local function PaintLabel(menu, tile, w, h, state)
    local S, def = menu.S, tile.def
    local pad, spacing = S(7), S(1)
    local y = h - S(LABEL_H) + (S(LABEL_H) - draw.GetFontHeight(FONT_ITEM)) * 0.5 - S(2)
    local locked = state == "locked"
    local bright, dim = locked and COL_LATER or COL_TEXT, locked and COL_LATER_DIM or COL_DIM

    local kind = KindOf(menu.wep, def)
    local value = ShortStat(def, kind)
    local x = pad
    if value ~= "" then
        DrawSpaced(value, FONT_ITEM, x, y, bright, spacing)
        x = x + SpacedWidth(value, FONT_ITEM, spacing) + S(7)
    end
    DrawSpaced(Truncate(string.upper(kind.label), FONT_ITEM, spacing, w - x - pad), FONT_ITEM, x, y, dim, spacing)
end

local function PaintTile(menu, tile, w, h)
    local S = menu.S
    local state = TileState(menu.wep, tile)
    local pictureH = h - S(LABEL_H)

    Fill(0, 0, w, h, COL_PICTURE)
    DrawPart(menu, tile.shot, 0, 0, w, pictureH, state == "locked" and 0.45 or 1)
    if tile:IsHovered() and state ~= "locked" then Fill(0, 0, w, h, COL_HOVER) end
    PaintLabel(menu, tile, w, h, state)

    local bar = math.max(S(4), 2)
    if state == "on" then Fill(0, h - bar, w, bar, COL_RED) end
end

local function ListPanel(menu, parent)
    local S = menu.S
    local list = vgui.Create("DPanel", parent)
    list:SetPaintBackground(false)
    list.offset, list.content, list.items = 0, 0, {}

    list.Clear = function(self)
        for _, item in ipairs(self.items) do
            if IsValid(item) then item:Remove() end
        end
        self.items, self.content = {}, 0
    end
    list.AddTile = function(self, slotName, id, x, y, h)
        local tile = vgui.Create("DButton", self)
        tile:SetText("")
        tile:SetSize(S(TILE_W), h)
        tile.baseX, tile.baseY = x, y
        tile.slotName, tile.id, tile.def = slotName, id, SandSwep.Attachments[id]
        tile.Paint = function(pnl, w, h) PaintTile(menu, pnl, w, h) end
        tile.DoClick = function(pnl)
            if TileState(menu.wep, pnl) == "locked" then
                SandSwep.UISound("ui_remove")
                return
            end
            Attach(menu.wep, slotName, id)
        end
        self.items[#self.items + 1] = tile
        return tile
    end
    list.Limit = function(self) return math.max(self.content - self:GetTall(), 0) end
    list.PerformLayout = function(self)
        self.offset = math.Clamp(self.offset, 0, self:Limit())
        for _, item in ipairs(self.items) do item:SetPos(item.baseX, item.baseY - self.offset) end
    end
    list.OnMouseWheeled = function(self, delta)
        self.offset = self.offset - delta * S(70)
        self:InvalidateLayout(true)
        return true
    end
    list.Think = function(self)
        if not self.dragging then return end
        if not input.IsMouseDown(MOUSE_LEFT) then
            self.dragging = false
            return
        end

        local _, y = self:CursorPos()
        self.offset = (y / self:GetTall()) * self.content - self:GetTall() * 0.5
        self:InvalidateLayout(true)
    end
    list.OnMousePressed = function(self, code)
        local x = self:CursorPos()
        if code == MOUSE_LEFT and x > self:GetWide() - S(16) and self:Limit() > 0 then self.dragging = true end
    end
    list.PaintOver = function(self, w, h)
        if self:Limit() <= 0 then return end

        local bar = math.max(S(3), 2)
        local tall = math.max(h * h / self.content, S(30))
        Fill(w - bar, 0, bar, h, COL_TRACK)
        Fill(w - bar, (h - tall) * self.offset / self:Limit(), bar, tall, COL_DIM)
    end

    return list
end

local function UpgradeTracks(wep)
    local tracks = {}
    for name, slot in pairs(wep:GetAttachmentSlots()) do
        local place = slot.Upgrade
        if place then
            tracks[place.Track] = tracks[place.Track] or {}
            table.insert(tracks[place.Track], { name = name, tier = place.Tier, ids = slot.Attachments })
        end
    end

    for _, track in ipairs(tracks) do table.sort(track, function(a, b) return a.tier < b.tier end) end
    return tracks
end

local function BuildUpgrades(menu)
    local S, list, wep = menu.S, menu.list, menu.wep
    local tileH, gap = S(UPGRADE_H), S(STACK_GAP)
    local used, y = {}, 0

    for index, track in ipairs(UpgradeTracks(wep)) do
        local tallest = 1
        for _, tier in ipairs(track) do tallest = math.max(tallest, #tier.ids) end
        local rowH = tallest * tileH + (tallest - 1) * gap
        local link = { number = index, y = y, h = rowH, tiers = {} }

        for _, tier in ipairs(track) do
            local x = S(TIER_X) + (tier.tier - 1) * S(TIER_STEP)
            local stackH = #tier.ids * tileH + (#tier.ids - 1) * gap
            local node = { x = x, right = x + S(TILE_W), slot = tier.name, ids = tier.ids, centers = {} }
            link.tiers[tier.tier] = node

            for i, id in ipairs(tier.ids) do
                local top = math.Round((rowH - stackH) * 0.5) + (i - 1) * (tileH + gap)
                local tile = list:AddTile(tier.name, id, x, y + top, tileH)
                local shots = KindOf(wep, tile.def).shots
                local count = used[shots] or 0
                used[shots] = count + 1
                tile.shot = shots[count % #shots + 1]
                node.centers[i] = top + math.floor(tileH * 0.5)
            end
        end

        menu.links[index] = link
        y = y + rowH + S(TRACK_GAP)
    end

    list.content = y - S(TRACK_GAP)
end

local function PaintBranch(menu, node, after, y)
    local S = menu.S
    local thick = math.max(S(2), 1)
    local left, right = node.right, after.x
    local bus = math.Round((left + right) * 0.5)
    local fitted = menu.wep:GetSlotAttachment(node.slot)
    local col = fitted and COL_RED or COL_TRACK

    local top, bottom = math.huge, -math.huge
    for i, center in ipairs(node.centers) do
        if not fitted or node.ids[i] == fitted then
            Fill(left, y + center - 1, bus - left, thick, col)
            top, bottom = math.min(top, center), math.max(bottom, center)
        end
    end
    for _, center in ipairs(after.centers) do
        Fill(bus, y + center - 1, right - bus, thick, col)
        top, bottom = math.min(top, center), math.max(bottom, center)
    end
    Fill(bus, y + top - 1, thick, bottom - top + thick, col)
end

local function PaintList(menu, list)
    for _, link in ipairs(menu.links) do
        local y = link.y - list.offset
        DrawSpaced(tostring(link.number), FONT_HEAD, 0, y + (link.h - draw.GetFontHeight(FONT_HEAD)) * 0.5, COL_DIM, 1)
        for tier, node in ipairs(link.tiers) do
            if link.tiers[tier + 1] then PaintBranch(menu, node, link.tiers[tier + 1], y) end
        end
    end
end

local function UpdateFocus(menu)
    local pnl = vgui.GetHoveredPanel()
    menu.hovered = IsValid(pnl) and pnl:GetParent() == menu.list and pnl.def and pnl or nil
    if menu.hovered then menu.focus = menu.hovered end
end

local function KeepFocus(menu)
    local old = menu.focus
    menu.hovered, menu.focus = nil, menu.list.items[1]
    if not old then return end

    for _, tile in ipairs(menu.list.items) do
        if tile.slotName == old.slotName and tile.id == old.id then menu.focus = tile end
    end
end

local function PreviewMult(menu, stat)
    local tile, now = menu.hovered, menu.wep:GetStatMult(stat)
    if not tile or not IsValid(tile) then return now, now end

    local fitted = menu.wep:GetSlotAttachment(tile.slotName)
    local old = fitted and SandSwep.Attachments[fitted]
    local out = old and old.Stats and old.Stats[stat] or 1
    local add = fitted ~= tile.id and tile.def.Stats and tile.def.Stats[stat] or 1

    return now, now / out * add
end

local function DrawMeter(x, y, w, h, from, to, col)
    if to > from then Fill(x + math.Round(w * from), y, math.Round(w * (to - from)), h, col) end
end

local function DrawValue(menu, label, value, x, y, w, col)
    DrawSpaced(string.upper(label), FONT_ITEM, x, y, COL_DIM, menu.S(1))
    DrawSpaced(string.upper(value), FONT_ITEM, x + w, y, col, menu.S(1), true)
end

local function PaintStats(menu, x, y, w)
    local S, wep, jams = menu.S, menu.wep, CanJam(menu.wep)
    local meterX, meterW, meterH = x + S(150), w - S(250), math.max(S(4), 2)

    for _, row in ipairs(ROWS) do
        if (row.jams and not jams) or (row.wear and jams) then continue end

        local now, after = PreviewMult(menu, row.stat)
        local good, goodAfter = Goodness(now, row.sign), Goodness(after, row.sign)
        local a, b = math.Clamp(good * 0.5, 0, 1), math.Clamp(goodAfter * 0.5, 0, 1)
        local change = goodAfter - good
        local col = math.abs(change) < 0.004 and COL_TEXT or (change > 0 and COL_GOOD or COL_BAD)
        local meterY = y + S(7)

        DrawMeter(meterX, meterY, meterW, meterH, 0, 1, COL_TRACK)
        DrawMeter(meterX, meterY, meterW, meterH, 0, math.min(a, b), COL_TEXT)
        DrawMeter(meterX, meterY, meterW, meterH, math.min(a, b), math.max(a, b), col)

        DrawValue(menu, row.label, row.value and row.value(wep, after / now) or math.Round(goodAfter * 100) .. "%", x, y, w, col)
        y = y + S(ROW_H)
    end
end

local function PaintChanges(menu, def, x, y, w)
    local S = menu.S
    local columnW = math.floor((w - S(40)) * 0.5)

    for i, line in ipairs(ChangeLines(menu.wep, def)) do
        local left = x + (i - 1) % 2 * (columnW + S(40))
        local top = y + math.floor((i - 1) / 2) * S(ROW_H)
        DrawValue(menu, line.label, line.value, left, top, columnW, line.better and COL_GOOD or COL_BAD)
    end
end

local function PaintCondition(menu, x, y)
    local S, wep = menu.S, menu.wep
    if not wep.UsesMalfunctions or not wep:UsesMalfunctions() then return end

    local percent = math.Clamp(wep:GetDurabilityPercent(), 0, 100)
    local meterX, meterW, meterH = x + S(110), S(200), math.max(S(4), 2)
    DrawMeter(meterX, y + S(7), meterW, meterH, 0, 1, COL_TRACK)
    DrawMeter(meterX, y + S(7), meterW, meterH, 0, percent / 100, percent > 30 and COL_TEXT or COL_BAD)
    DrawValue(menu, "Condition", math.floor(percent) .. "%", x, y, S(370), COL_TEXT)
end

local function PaintInfo(menu, box)
    local S, tile = menu.S, menu.focus
    local pad, statsW = S(PANEL_PAD), S(STATS_W)
    local x, y, w = box.x + pad, box.y + S(16), box.w - statsW - pad * 4

    Fill(box.x, box.y, box.w, box.h, COL_ROW)
    PaintStats(menu, box.x + box.w - statsW - pad, box.y + S(22), statsW)
    PaintCondition(menu, x, box.y + box.h - S(36))
    if not IsValid(tile) then return end

    local def = tile.def
    local state = STATE_TEXT[TileState(menu.wep, tile)]
    local text = string.upper(state[1])
    local titleW = w - SpacedWidth(text, FONT_SMALL, S(2)) - S(20)
    DrawSpaced(text, FONT_SMALL, x + w, y + S(9), state[2], S(2), true)
    DrawSpaced(Truncate(string.upper(def.Name or tile.id), FONT_HEAD, 1, titleW), FONT_HEAD, x, y, COL_TEXT, 1)

    y = y + S(40)
    if def.Description then
        for i, line in ipairs(Wrap(def.Description, FONT_ITEM, w)) do
            if i > 3 then break end
            DrawSpaced(line, FONT_ITEM, x, y, COL_TEXT, 0)
            y = y + S(20)
        end
        y = y + S(10)
    end

    PaintChanges(menu, def, x, y, w)
end

local function PaintDetail(menu, box)
    local tile = menu.focus
    Fill(box.x, box.y, box.w, box.h, COL_ROW)
    if IsValid(tile) then DrawPart(menu, tile.shot, box.x, box.y, box.w, box.h, 1) end
end

local function PaintName(menu, w)
    local name = string.upper(menu.wep:GetPrintName() or "")
    DrawSpaced(name, FONT_HEAD, (w - SpacedWidth(name, FONT_HEAD, 1)) * 0.5,
        menu.top + (menu.S(BUTTON_H) - draw.GetFontHeight(FONT_HEAD)) * 0.5, COL_TEXT, 1)
end

local function PlaceRow(buttons, x, y, w, h, gap)
    for i, btn in ipairs(buttons) do
        btn:SetPos(x + (i - 1) * (w + gap), y)
        btn:SetSize(w, h)
    end
end

local function Layout(menu)
    local S, st = menu.S, menu.st
    local w, h = menu.frame:GetSize()
    local left, top = math.Round(w * EDGE), math.Round(h * EDGE)
    local right, bottom = w - left, h - top - S(BOTTOM_H)
    local buttonH, gap = S(BUTTON_H), S(BUTTON_GAP)
    local listY, listW = top + buttonH + S(GAP), S(LIST_W)
    local listH, pictureW = bottom - S(GAP) - listY, S(BOTTOM_H) * CELL_ASPECT

    menu.top = top
    menu.detail = { x = left, y = bottom, w = pictureW, h = S(BOTTOM_H) }
    menu.info = { x = left + pictureW + S(TILE_GAP), y = bottom, w = right - left - pictureW - S(TILE_GAP), h = S(BOTTOM_H) }

    PlaceRow(menu.textButtons, right - #menu.textButtons * (S(BUTTON_W) + gap) + gap, top, S(BUTTON_W), buttonH, gap)

    menu.list:SetPos(left, listY)
    menu.list:SetSize(listW, listH)

    st.rects.gun = { x = left + listW + S(GAP), y = listY, w = right - left - listW - S(GAP), h = listH }
    st.rects.side = { x = math.Round(w * 0.635), y = listY, w = math.Round(w * 0.335), h = listH }
end

local function BuildUpgradeMenu(st, Internal)
    local frame, wep = st.frame, st.wep
    local scale = st.scale
    local function S(size) return math.Round(size * scale) end

    local menu = { st = st, frame = frame, wep = wep, scale = scale, S = S, links = {}, sheet = PartSheet(wep) }

    menu.list = ListPanel(menu, frame)
    menu.list.Paint = function(self) PaintList(menu, self) end
    menu.textButtons = {
        MenuButton(scale, frame, "PRESETS", function() Internal.OpenPresets(st) end, function() return IsValid(st.presetPanel) end),
        MenuButton(scale, frame, "SHUFFLE", function()
            RunConsoleCommand("sandswep_shuffle")
            SandSwep.UISound("ui_attach")
        end),
        MenuButton(scale, frame, "RESET", function()
            RunConsoleCommand("sandswep_resetatts")
            SandSwep.UISound("ui_remove")
        end),
    }

    menu.Refresh = function()
        menu.list:Clear()
        menu.links = {}
        BuildUpgrades(menu)
        menu.list:InvalidateLayout(true)
        KeepFocus(menu)
    end

    local function AttachmentKey()
        return wep:GetAttData() .. "|" .. wep:GetAttSkins()
    end

    local function Rebuild()
        Internal.BuildPreview(st.preview, wep)
        menu.Refresh()
        frame.lastKey = AttachmentKey()
    end
    frame.Rebuild = Rebuild

    local onRemove = frame.OnRemove
    frame.OnRemove = function(self)
        Internal.ReleaseThumbs()
        if onRemove then onRemove(self) end
    end

    frame.Think = function(self)
        local now = SysTime()
        if now - self.lastUpdate < UPDATE_INTERVAL then return end
        self.lastUpdate, self.tick = now, self.tick + 1

        if st.ShouldClose() then
            SandSwep.CloseAttachMenu()
            return
        end

        if AttachmentKey() ~= self.lastKey then Rebuild() end
        UpdateFocus(menu)
    end

    frame.Paint = function(self, w, h)
        Internal.DrawMenuBackground(self, w, h)
        Internal.DrawPreviewGun(self, st.preview, wep, st.rects.gun, w, h)
        PaintName(menu, w)
        PaintDetail(menu, menu.detail)
        PaintInfo(menu, menu.info)
    end

    Layout(menu)
    Rebuild()
end

local function IsAttachmentSlot(slot)
    return not slot.Upgrade
end

local function OpenTabs(wep)
    local upgrades, attachments = false, false
    for _, slot in pairs(wep:GetAttachmentSlots()) do
        if slot.Upgrade then upgrades = true elseif not slot.Hidden then attachments = true end
    end
    return upgrades, attachments
end

local function BuildMenu(st, Internal)
    local frame, scale = st.frame, st.scale
    local upgrades, attachments = OpenTabs(st.wep)
    local onRemove = frame.OnRemove
    local current

    st.SlotFilter = IsAttachmentSlot
    st.preview.light = PREVIEW_LIGHT

    local function Show(id)
        current = id
        frame:Clear()
        frame.OnRemove = onRemove
        st.selected, st.rects = nil, {}

        local build = id == "upgrades" and BuildUpgradeMenu or Internal.BuildBarMenu
        build(st, Internal)
        if not (upgrades and attachments) then return end

        local buttons = {}
        for i, tab in ipairs(TABS) do
            buttons[i] = MenuButton(scale, frame, tab.title, function()
                if current == tab.id then return end
                lastTab = tab.id
                Show(tab.id)
                SandSwep.UISound("ui_navigate")
            end, function() return current == tab.id end)
        end

        local w, h = frame:GetSize()
        PlaceRow(buttons, math.Round(w * EDGE), math.Round(h * EDGE), math.Round(TAB_W * scale), st.btnH, st.btnGap)
    end

    if upgrades and attachments then
        Show(lastTab)
    else
        Show(upgrades and "upgrades" or "attachments")
    end
end

SandSwep.RegisterUIStyle("iwp", { BuildMenu = BuildMenu })
