-- S.T.A.L.K.E.R. the Local Project
-- Ground interaction, tool-menu conversion and short-range dropping for Anomaly arsenal items.
-- Uses Helix's native ix_item entity, item actions, inventory transfer and weapons base.

if (!Schema or !Schema.AnomalyArsenal) then return end

local A = Schema.AnomalyArsenal
local function IsSLPArsenalItem(item)
    return item and item.slpAnomaly == true
end

local function GetAmmoLabel(ammoType)
    local uniqueID = A.Ammo and A.Ammo[ammoType]
    local ammoItem = uniqueID and ix.item.list[uniqueID]

    if (ammoItem and isstring(ammoItem.name)) then
        return string.gsub(ammoItem.name, "^Патроны%s*", "")
    end

    return isstring(ammoType) and ammoType or "Неизвестный калибр"
end

local function AddItemIcon(tooltip, item)
    local name = tooltip:GetRow("name")

    if (!IsValid(name) or !item.model) then return end

    local iconSize = 44
    name:SetTextInset(iconSize + 8, 0)
    name:SetWide(name:GetWide() + iconSize + 8)
    name:SetTall(math.max(name:GetTall(), iconSize + 4))

    local icon = name:Add("SpawnIcon")
    icon:Dock(LEFT)
    icon:SetSize(iconSize, iconSize)
    icon:SetModel(item.model)
    icon:SetMouseInputEnabled(false)
end

local function GetDropPosition(client)
    local forward = client:GetForward()
    local desired = client:GetPos() + forward * 36 + Vector(0, 0, 24)
    local trace = util.TraceHull({
        start = client:GetPos() + Vector(0, 0, 24),
        endpos = desired,
        mins = Vector(-8, -8, -8),
        maxs = Vector(8, 8, 8),
        filter = client,
        mask = MASK_SOLID
    })

    local position = trace.Hit and trace.HitPos or desired
    local ground = util.TraceLine({
        start = position + Vector(0, 0, 32),
        endpos = position - Vector(0, 0, 96),
        filter = client,
        mask = MASK_SOLID
    })

    if (ground.Hit) then
        position = ground.HitPos + Vector(0, 0, 8)
    end

    return position
end

local function InstallDropFunction(item)
    item.functions.drop = {
        name = "drop",
        tip = "dropTip",
        icon = "icon16/world.png",
        OnRun = function(self)
            local client = self.player

            if (!IsValid(client) or !client:GetCharacter()) then
                return false
            end

            -- The weapons base's drop hook runs before this callback and stores the current clip.
            local success, errorMessage = self:Transfer(0, nil, nil, client, true, true)

            if (!success) then
                client:NotifyLocalized(errorMessage or "unknownError")
                return false
            end

            local position = GetDropPosition(client)
            local dropped = self:Spawn(position, Angle(0, client:EyeAngles().y, 0))

            if (IsValid(dropped)) then
                dropped:SetPos(position)
                dropped:SetAngles(Angle(0, client:EyeAngles().y, 0))
            end

            client:EmitSound("npc/zombie/foot_slide" .. math.random(1, 3) .. ".wav", 75, math.random(90, 120), 1)
            return false
        end,
        OnCanRun = function(self)
            return !IsValid(self.entity) and !self.noDrop
        end
    }
end

local function InstallGroundActions(item, canEquip)
    item.functions.SLP_1_Take = {
        name = "Взять",
        tip = "Поместить предмет в инвентарь",
        icon = "icon16/box.png",
        OnRun = function(self)
            local client = self.player
            local character = IsValid(client) and client:GetCharacter()

            if (!character) then return false end

            local success, errorMessage = self:Transfer(character:GetInventory():GetID(), nil, nil, client)

            if (!success) then
                client:NotifyLocalized(errorMessage or "unknownError")
                return false
            end

            client:EmitSound("npc/zombie/foot_slide" .. math.random(1, 3) .. ".wav", 75, math.random(90, 120), 1)
            return true
        end,
        OnCanRun = function(self)
            return IsValid(self.entity) and IsValid(self.player) and self.player:GetCharacter() != nil
        end
    }

    if (canEquip) then
        item.functions.SLP_2_Equip = {
            name = "Экипировать",
            tip = "Поместить оружие в активный слот",
            icon = "icon16/gun.png",
            OnRun = function(self)
                local client = self.player
                local character = IsValid(client) and client:GetCharacter()

                if (!character) then return false end

                local inventory = character:GetInventory()

                for other, _ in inventory:Iter() do
                    if (other.id != self.id and other.isWeapon and
                        other.weaponCategory == self.weaponCategory and other:GetData("equip")) then
                        client:NotifyLocalized("weaponSlotFilled", self.weaponCategory)
                        return false
                    end
                end

                if (hook.Run("CanPlayerEquipItem", client, self) == false) then
                    return false
                end

                local success, errorMessage = self:Transfer(inventory:GetID(), nil, nil, client)

                if (!success) then
                    client:NotifyLocalized(errorMessage or "unknownError")
                    return false
                end

                self:Equip(client)

                if (self:GetData("equip") != true) then
                    client:Notify("Оружие добавлено в инвентарь, но экипировать его не удалось.")
                end

                return true
            end,
            OnCanRun = function(self)
                return IsValid(self.entity) and IsValid(self.player) and self.player:GetCharacter() != nil
            end
        }
    end
end

-- Weapon items inherit Helix's base_weapons, including Equip/Unequip and clip persistence.
for className, uniqueID in pairs(A.Weapons or {}) do
    local item = ix.item.list[uniqueID]
    local swep = weapons.GetStored(className)

    if (item and istable(swep)) then
        item.slpAnomaly = true
        item.ammoType = istable(swep.Primary) and swep.Primary.Ammo or nil
        item.caliber = GetAmmoLabel(item.ammoType)

        if (isstring(swep.Description) and swep.Description != "") then
            item.description = swep.Description
        else
            item.description = "Оружие из арсенала S.T.A.L.K.E.R. Anomaly."
        end

        if (CLIENT) then
            function item:PopulateTooltip(tooltip)
                AddItemIcon(tooltip, self)

                if (self.ammoType and self.ammoType != "") then
                    local caliber = tooltip:AddRow("slp_caliber")
                    caliber:SetText("Калибр: " .. tostring(self.caliber))
                    caliber:SizeToContents()
                end
            end
        end

        InstallDropFunction(item)
        InstallGroundActions(item, true)
    end
end

-- Ammo boxes are ordinary one-cell Helix items. Loading gives reserve ammo;
-- the player still reloads the weapon themselves with the normal reload key.
for _, uniqueID in pairs(A.AmmoItems or {}) do
    local item = ix.item.list[uniqueID]

    if (item) then
        item.slpAnomaly = true
        item.caliber = GetAmmoLabel(item.ammo)

        function item:GetDescription()
            local rounds = math.max(0, math.floor(tonumber(self:GetData("rounds", self.ammoAmount)) or 0))
            return "Боеприпасы для оружия.\nКалибр: " .. tostring(self.caliber) ..
                "\nВ упаковке: " .. tostring(rounds) .. " шт."
        end

        if (ix.ammo and isstring(item.ammo)) then
            ix.ammo.Register(item.ammo)
        end

        if (CLIENT) then
            function item:PopulateTooltip(tooltip)
                AddItemIcon(tooltip, self)

                local caliber = tooltip:AddRow("slp_caliber")
                caliber:SetText("Калибр: " .. tostring(self.caliber))
                caliber:SizeToContents()
            end
        end

        item.functions.Load = nil
        item.functions.SLP_2_Load = {
            name = "Зарядить",
            tip = "Добавить патроны в запас",
            icon = "icon16/add.png",
            OnRun = function(self)
                local client = self.player

                if (!IsValid(client) or !client:IsPlayer()) then
                    return false
                end

                local rounds = math.max(0, math.floor(tonumber(self:GetData("rounds", self.ammoAmount)) or 0))

                if (rounds <= 0) then
                    client:Notify("В этой упаковке не осталось боеприпасов.")
                    return false
                end

                client:GiveAmmo(rounds, self.ammo)
                client:EmitSound(self.useSound or "items/ammo_pickup.wav", 80)

                -- Consume the complete box explicitly. Returning false prevents Helix
                -- from treating a ground entity as a transferred inventory item.
                if (IsValid(self.entity)) then
                    self.entity.ixIsSafe = true
                end

                self:Remove()
                return false
            end,
            OnCanRun = function(self)
                return IsValid(self.player) and (IsValid(self.entity) or (self.invID or 0) > 0)
            end
        }

        InstallDropFunction(item)
        InstallGroundActions(item, false)
    end
end

if (CLIENT and ix.hud) then
    -- Helix's pickup arc can produce a two-vertex polygon during the final
    -- fractions of a second. Skip that degenerate final sliver instead of
    -- passing it to surface.DrawPoly.
    ix.hud.DrawItemPickup = function()
        local pickupTime = ix.config.Get("itemPickupTime", 0.5)
        if (pickupTime <= 0) then return end
        local client = LocalPlayer()
        local entity = client.ixInteractionTarget
        local startTime = client.ixInteractionStartTime
        if (!IsValid(entity) or !startTime) then return end
        local sysTime = SysTime()
        local endTime = startTime + pickupTime
        if (sysTime >= endTime or client:GetEyeTrace().Entity != entity) then
            client.ixInteractionTarget = nil
            client.ixInteractionStartTime = nil
            return
        end
        local fraction = math.min((endTime - sysTime) / pickupTime, 1)
        local startAngle = 90
        local endAngle = startAngle + (1 - fraction) * 360
        if (endAngle - startAngle < 2) then return end
        ix.util.DrawArc(ScrW() / 2, ScrH() / 2, 32, 6, startAngle, endAngle, 2, ColorAlpha(color_white, fraction * 255))
    end
end
if (SERVER) then
    -- Q-menu weapons/SENTs become Helix item entities at the exact original spawn transform.
    local function ConvertSpawnedEntity(client, entity, uniqueID)
        if (!IsValid(entity) or !uniqueID) then return end

        local position = entity:GetPos()
        local angles = entity:GetAngles()

        ix.item.Spawn(uniqueID, position, function(item, itemEntity)
            if (IsValid(itemEntity)) then
                itemEntity:SetPos(position)
                itemEntity:SetAngles(angles)
                itemEntity:SetCreator(client)
            end

            if (IsValid(entity)) then
                entity:Remove()
            end
        end, angles)
    end

    hook.Add("PlayerSpawnedSWEP", "SLP_AnomalyConvertSpawnedSWEP", function(client, entity)
        if (!IsValid(entity)) then return end
        local uniqueID = A.Weapons and A.Weapons[entity:GetClass()]

        if (uniqueID) then
            ConvertSpawnedEntity(client, entity, uniqueID)
        end
    end)
    -- Q-menu Weapons tab gives SWEPs directly to the player instead of
    -- spawning a world entity. Cancel that path and create the Helix item at
    -- the point under the player's crosshair.
    hook.Add("PlayerSpawnSWEP", "SLP_AnomalySpawnWeaponAsItem", function(client, className)
        local uniqueID = A.Weapons and A.Weapons[className]
        if (!uniqueID or !IsValid(client)) then return end
        local trace = client:GetEyeTraceNoCursor()
        local position = (trace.Hit and !trace.HitSky) and (trace.HitPos + trace.HitNormal * 32) or (client:GetPos() + client:GetForward() * 48 + Vector(0, 0, 12))
        ix.item.Spawn(uniqueID, position, function(item, itemEntity)
            if (IsValid(itemEntity)) then
                itemEntity:SetPos(position)
                itemEntity:SetAngles(Angle(0, client:EyeAngles().y, 0))
                itemEntity:SetCreator(client)
            end
        end, Angle(0, client:EyeAngles().y, 0))
        return false
    end)

    hook.Add("PlayerSpawnSENT", "SLP_AnomalySpawnAmmoAsItem", function(client, className)
        local uniqueID = A.AmmoItems and A.AmmoItems[className]
        if (!uniqueID or !IsValid(client)) then return end
        local trace = client:GetEyeTraceNoCursor()
        local position = (trace.Hit and !trace.HitSky) and (trace.HitPos + trace.HitNormal * 32) or (client:GetPos() + client:GetForward() * 48 + Vector(0, 0, 12))
        ix.item.Spawn(uniqueID, position, function(item, itemEntity)
            if (IsValid(itemEntity)) then
                itemEntity:SetPos(position)
                itemEntity:SetAngles(Angle(0, client:EyeAngles().y, 0))
                itemEntity:SetCreator(client)
            end
        end, Angle(0, client:EyeAngles().y, 0))
        return false
    end)
    hook.Add("PlayerGiveSWEP", "SLP_AnomalyConvertQMenuWeapon", function(client, className)
        local uniqueID = A.Weapons and A.Weapons[className]

        if (!uniqueID or !IsValid(client)) then return end

        local trace = client:GetEyeTraceNoCursor()
        local position

        if (trace.Hit and !trace.HitSky) then
            position = trace.HitPos + trace.HitNormal * 32
        else
            position = client:GetPos() + client:GetForward() * 48 + Vector(0, 0, 12)
        end

        ix.item.Spawn(uniqueID, position, function(item, itemEntity)
            if (IsValid(itemEntity)) then
                itemEntity:SetPos(position)
                itemEntity:SetAngles(Angle(0, client:EyeAngles().y, 0))
                itemEntity:SetCreator(client)
            end
        end, Angle(0, client:EyeAngles().y, 0))

        return false
    end)

    hook.Add("PlayerSpawnedSENT", "SLP_AnomalyConvertSpawnedAmmo", function(client, entity)
        if (!IsValid(entity)) then return end
        local uniqueID = A.AmmoItems and A.AmmoItems[entity:GetClass()]

        if (uniqueID) then
            ConvertSpawnedEntity(client, entity, uniqueID)
        end
    end)

    -- Helix's default ix_item:Use takes items automatically. SLP arsenal items
    -- instead use the native release-E entity menu with Take/Equip/Load choices.
    hook.Add("PlayerUse", "SLP_AnomalyDisableAutomaticPickup", function(client, entity)
        if (IsValid(entity) and entity:GetClass() == "ix_item") then
            local item = entity:GetItemTable()

            if (IsSLPArsenalItem(item)) then
                return false
            end
        end
    end)
end

print("[SLP Arsenal] Helix ground interaction and inventory actions loaded.")
