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
    -- Helix ix_item:Use directly indexes item.functions.take.OnCanRun().
    -- Keep the native key present, but disable its automatic pickup path so
    -- the player gets the explicit ground interaction menu (Take/Equip/Load).
    item.functions.take = {
        name = "take",
        OnCanRun = function(self)
            return false
        end
    }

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

                -- Helix's standard Equip action checks CanPlayerEquipItem only
                -- after the item is already in an inventory (item.entity is nil).
                -- Calling the hook here while the item is still a world entity can
                -- make otherwise valid ground equips fail silently.
                local success, errorMessage = self:Transfer(inventory:GetID(), nil, nil, client)

                if (!success) then
                    client:NotifyLocalized(errorMessage or "unknownError")
                    return false
                end

                -- Let Helix finish removing the old world entity first. The same
                -- item instance has already been transferred into the character inventory.
                -- Equip on the next tick, when its world-entity reference is cleared.
                local itemID = self.id
                timer.Simple(0, function()
                    if (!IsValid(client) or !client:GetCharacter()) then return end

                    local inventoryItem = ix.item.instances[itemID]

                    if (!inventoryItem) then
                        client:Notify("Оружие перемещено в инвентарь, но предмет не найден для экипировки.")
                        return
                    end

                    if (hook.Run("CanPlayerEquipItem", client, inventoryItem) == false) then
                        client:Notify("Оружие помещено в инвентарь, но экипировка запрещена текущими правилами.")
                        return
                    end

                    inventoryItem:Equip(client)

                    if (inventoryItem:GetData("equip") != true) then
                        client:Notify("Оружие помещено в инвентарь, но экипировать его не удалось.")
                    end
                end)

                -- true tells Helix to remove the ground entity, not the transferred item.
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

        if (!isstring(item.description) or item.description == "") then
            item.description = (isstring(swep.Description) and swep.Description != "") and swep.Description or
                "Образец стрелкового оружия, встречающийся в Зоне. Подробные сведения о происхождении отсутствуют."
        end

        if (CLIENT) then
            function item:PopulateTooltip(tooltip)
                AddItemIcon(tooltip, self)

                if (self.ammoType and self.ammoType != "") then
                    local caliber = tooltip:AddRow("slp_caliber")
                    caliber:SetText("Калибр: " .. tostring(self.caliber))
                    caliber:SizeToContents()
                end

                local weight = tooltip:AddRow("slp_weight")
                weight:SetText("Масса: " .. string.format("%.2f кг", (tonumber(self.weightGrams) or 0) / 1000))
                weight:SizeToContents()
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
                "\nВ упаковке: " .. tostring(rounds) .. " шт." ..
                "\nМасса: " .. string.format("%.2f кг", (tonumber(self.weightGrams) or 100) / 1000)
        end

        if (ix.ammo and isstring(item.ammo)) then
            ix.ammo.Register(item.ammo)
        end

        if (CLIENT) then
            function item:PopulateTooltip(tooltip)
                AddItemIcon(tooltip, self)
                local weight = tooltip:AddRow("slp_weight")
                weight:SetText("Масса: " .. string.format("%.2f кг", (tonumber(self.weightGrams) or 0) / 1000))
                weight:SizeToContents()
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

-- Helix's stock entity tooltip uses TraceHull, but its KeyRelease entity-menu
-- lookup uses a thin TraceLine. Small/irregular weapon and ammo models can
-- therefore display a tooltip while E never finds the entity. Use the same
-- forgiving hull trace for SLP arsenal items and open Helix's native menu.
if (CLIENT) then
    hook.Add("KeyRelease", "SLP_AnomalyGroundEntityMenu", function(client, key)
        if (key != IN_USE or !IsValid(client) or !client:GetCharacter()) then
            return
        end

        local startPosition = client:GetShootPos()
        local trace = util.TraceHull({
            start = startPosition,
            endpos = startPosition + client:GetAimVector() * 96,
            mins = Vector(-5, -5, -5),
            maxs = Vector(5, 5, 5),
            filter = client,
            mask = MASK_SHOT_HULL
        })
        local entity = trace.Entity

        if (!IsValid(entity) or entity:GetClass() != "ix_item" or !isfunction(entity.GetItemTable)) then
            return
        end

        local item = entity:GetItemTable()

        if (!item or item.slpAnomaly != true) then
            return
        end

        timer.Remove("ixItemUse")
        client.ixInteractionTarget = nil
        client.ixInteractionStartTime = nil

        if (!ix.menu.IsOpen()) then
            hook.Run("ShowEntityMenu", entity)
        end

        -- Prevent Helix's thinner TraceLine lookup from running again.
        return true
    end)
end

if (CLIENT and ix.hud) then
    -- The stock Helix arc precache can produce malformed polygons at the
    -- end of its animation. This HUD element is decorative only; disabling
    -- it leaves Helix interaction and E-key menus untouched.
    ix.hud.DrawItemPickup = function() end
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
    -- Q-menu Weapons tab gives SWEPs directly to the player. Create the
    -- matching Helix item and remove only the newly granted temporary copy.
    hook.Add("PlayerGiveSWEP", "SLP_AnomalyConvertQMenuWeapon", function(client, className)
        local uniqueID = A.Weapons and A.Weapons[className]

        if (!uniqueID or !IsValid(client)) then return end

        local trace = client:GetEyeTraceNoCursor()
        local position
        local alreadyOwned = client:HasWeapon(className)
        local previousWeapon = client:GetActiveWeapon()
        local definition = weapons.GetStored(className)
        local ammoName = istable(definition) and istable(definition.Primary) and definition.Primary.Ammo or nil
        local ammoID = isstring(ammoName) and game.GetAmmoID(ammoName) or -1
        local previousAmmo = ammoID and ammoID >= 0 and client:GetAmmoCount(ammoID) or nil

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

        -- PlayerGiveSWEP is a permission hook: returning false makes Sandbox
        -- display "Object creation was blocked". Let the command finish, then
        -- remove only the newly granted copy and restore the previous weapon.
        timer.Simple(0, function()
            if (!IsValid(client) or alreadyOwned or !client:HasWeapon(className)) then return end
            client:StripWeapon(className)

            -- Sandbox GiveSWEP may add the SWEP's default reserve ammo before
            -- this post-grant cleanup runs. Restore the exact previous reserve
            -- count so spawning an inventory item never grants ammunition.
            if (previousAmmo != nil and ammoID >= 0) then
                client:SetAmmo(previousAmmo, ammoID)
            end

            if (IsValid(previousWeapon) and client:HasWeapon(previousWeapon:GetClass())) then
                client:SelectWeapon(previousWeapon:GetClass())
            end
        end)
    end)

    hook.Add("PlayerSpawnedSENT", "SLP_AnomalyConvertSpawnedAmmo", function(client, entity)
        if (!IsValid(entity)) then return end
        local uniqueID = A.AmmoItems and A.AmmoItems[entity:GetClass()]

        if (uniqueID) then
            ConvertSpawnedEntity(client, entity, uniqueID)
        end
    end)

    -- Do not block PlayerUse for ix_item entities: Helix uses this interaction
    -- to open its item action menu (Take/Equip/Load) when the player releases E.
    -- Returning false here suppresses the menu entirely.
end

print("[SLP Arsenal] Helix ground interaction and inventory actions loaded.")
