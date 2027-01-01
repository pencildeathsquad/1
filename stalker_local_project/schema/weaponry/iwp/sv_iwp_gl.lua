-- SLP IWP underbarrel grenade adapter.
-- Each equipped Helix weapon item owns its own VOG-25 / M433 reserve.
-- The shared SMG1_Grenade bucket is deliberately never read, granted or spent.
if (!SERVER or !Schema or !Schema.IWP) then return end

local I = Schema.IWP

local function GetReserves(item)
    local value = item and item:GetData("iwpGLReserves", {}) or {}
    return istable(value) and table.Copy(value) or {}
end

local function CleanReserves(reserves)
    local result = {}
    for feed, amount in pairs(reserves or {}) do
        amount = math.max(0, math.floor(tonumber(amount) or 0))
        if (amount > 0 and isstring(feed)) then result[feed] = amount end
    end
    return result
end

local function IsBusy(weapon)
    if (!IsValid(weapon) or weapon.SLPAmmoUnloadPending) then return true end
    if (isfunction(weapon.IsReloading) and weapon:IsReloading()) then return true end
    if (isfunction(weapon.GetReloadStage) and weapon:GetReloadStage() != 0) then return true end
    if (isfunction(weapon.IsGLReloading) and weapon:IsGLReloading()) then return true end
    if (isfunction(weapon.IsUsing) and weapon:IsUsing()) then return true end
    return false
end

local function SaveReserves(item, reserves)
    item:SetData("iwpGLReserves", CleanReserves(reserves))
end

local function SyncReserve(weapon, item, feed)
    if (!IsValid(weapon)) then return end
    local reserves = GetReserves(item)
    local amount = feed and math.max(0, math.floor(tonumber(reserves[feed]) or 0)) or 0
    weapon:SetNW2Int("SLP_GLReserve", amount)
end

local function FindSpecForFeed(feed)
    for _, spec in pairs(I.AmmoBoxByItem or {}) do
        if (spec.noAttachment and I.SupportsAmmoFeed(spec, feed)) then return spec end
    end
end

local function ReturnLoadedRound(weapon, item, feed)
    if (!IsValid(weapon) or !item or !isstring(feed)) then return false end
    local loaded = math.max(0, math.floor(tonumber(weapon:Clip2()) or 0))
    if (loaded <= 0) then
        item:SetData("iwpGLLoadedFeed", nil)
        weapon.SLPGLLoadedFeed = nil
        return true
    end

    local oldReserves = GetReserves(item)
    local nextReserves = table.Copy(oldReserves)
    nextReserves[feed] = (tonumber(nextReserves[feed]) or 0) + loaded
    SaveReserves(item, nextReserves)

    weapon:SetClip2(0)
    item:SetData("iwpGLLoadedFeed", nil)
    weapon.SLPGLLoadedFeed = nil
    SyncReserve(weapon, item, I.GetUnderbarrelFeed(weapon))

    local saved, err = I.SaveItemState(item, weapon)
    if (!saved) then
        SaveReserves(item, oldReserves)
        weapon:SetClip2(loaded)
        item:SetData("iwpGLLoadedFeed", feed)
        weapon.SLPGLLoadedFeed = feed
        SyncReserve(weapon, item, I.GetUnderbarrelFeed(weapon))
        ErrorNoHalt("[SLP IWP GL] Failed to save returned grenade: " .. tostring(err) .. "\n")
        return false
    end

    return true
end

function I.FinishUnderbarrelGLReload(weapon)
    if (!IsValid(weapon)) then return end

    local item = weapon.ixItem
    local feed = I.GetUnderbarrelFeed(weapon)
    if (!item or !item.isIWP or !feed or weapon:Clip2() > 0) then return end

    local reserves = GetReserves(item)
    local available = math.max(0, math.floor(tonumber(reserves[feed]) or 0))
    if (available <= 0) then return end

    local oldReserves = table.Copy(reserves)
    local oldFeed = item:GetData("iwpGLLoadedFeed")
    reserves[feed] = available - 1
    SaveReserves(item, reserves)
    item:SetData("iwpGLLoadedFeed", feed)
    weapon.SLPGLLoadedFeed = feed
    weapon:SetClip2(1)
    SyncReserve(weapon, item, feed)

    local saved, err = I.SaveItemState(item, weapon)
    if (!saved) then
        SaveReserves(item, oldReserves)
        item:SetData("iwpGLLoadedFeed", oldFeed)
        weapon.SLPGLLoadedFeed = oldFeed
        weapon:SetClip2(0)
        SyncReserve(weapon, item, feed)
        ErrorNoHalt("[SLP IWP GL] Reload state save failed: " .. tostring(err) .. "\n")
    end
end

function I.UpdateUnderbarrelGLState(weapon)
    if (!IsValid(weapon)) then return end

    local key = weapon:GetAttData()
    if (weapon._idleAttKey != key) then
        local first = weapon._idleAttKey == nil
        weapon._idleAttKey = key
        if (!first and !weapon:IsActionBusy() and !weapon:GetSprinting()) then weapon:PlayIdleAnim() end
    end

    local cfg = weapon:GetGLConfig()
    local item = weapon.ixItem
    local feed = I.GetUnderbarrelFeed(weapon)
    local loaded = math.max(0, math.floor(tonumber(weapon:Clip2()) or 0))
    local loadedFeed = (item and item:GetData("iwpGLLoadedFeed")) or weapon.SLPGLLoadedFeed

    if (loaded > 0 and loadedFeed and loadedFeed != feed) then
        ReturnLoadedRound(weapon, item, loadedFeed)
        loaded = math.max(0, math.floor(tonumber(weapon:Clip2()) or 0))
        loadedFeed = (item and item:GetData("iwpGLLoadedFeed")) or weapon.SLPGLLoadedFeed
    elseif (loaded > 0 and !loadedFeed and feed and item) then
        -- Migrate an existing loaded Clip2 into an explicit per-item feed label.
        loadedFeed = feed
        item:SetData("iwpGLLoadedFeed", feed)
        weapon.SLPGLLoadedFeed = feed
        I.SaveItemState(item, weapon)
    end

    if (!cfg or !feed) then
        if (weapon:GetGLMode()) then
            weapon:SetGLMode(false)
            weapon:PlayIdleAnim()
        end
        weapon:ClearAction("glreload")

        if (loaded > 0 and loadedFeed and item) then
            ReturnLoadedRound(weapon, item, loadedFeed)
        end
        SyncReserve(weapon, item, nil)
        return
    end

    -- Mark initialization complete but do not grant SandStorm's default
    -- loaded round or StartAmmo reserve. Ammunition must come from inventory.
    if (!weapon:GetGLGiven()) then weapon:SetGLGiven(true) end
    SyncReserve(weapon, item, feed)
end

-- Keep the existing reload state machine/animations; replace only the reserve
-- source and completion callback with item-bound data.
local base = weapons.GetStored("weapon_iwp_base")
if (istable(base)) then
    base.GetGLReserve = function(self)
        local item = self.ixItem
        local feed = I.GetUnderbarrelFeed(self)
        if (!item or !feed) then return 0 end
        local reserves = GetReserves(item)
        return math.max(0, math.floor(tonumber(reserves[feed]) or 0))
    end

    base.FinishGLReload = function(self)
        return I.FinishUnderbarrelGLReload(self)
    end

    base.UpdateGLState = function(self)
        return I.UpdateUnderbarrelGLState(self)
    end

    -- FireGL decrements Clip2 directly. Persist that transition immediately so
    -- a fired round cannot reappear after a weapon strip or server restart.
    local sandBase = weapons.GetStored(base.Base or "weapon_sand_base")
    local originalStartGLReload = base.StartGLReload or (istable(sandBase) and sandBase.StartGLReload)
    if (isfunction(originalStartGLReload)) then
        base.StartGLReload = function(self, ...)
            if (self.SLPAmmoUnloadPending) then return end
            return originalStartGLReload(self, ...)
        end
    end

    local originalToggleGLMode = base.ToggleGLMode or (istable(sandBase) and sandBase.ToggleGLMode)
    if (isfunction(originalToggleGLMode)) then
        base.ToggleGLMode = function(self, ...)
            if (self.SLPAmmoUnloadPending) then return end
            return originalToggleGLMode(self, ...)
        end
    end

    local originalFireGL = base.FireGL or (istable(sandBase) and sandBase.FireGL)
    if (isfunction(originalFireGL)) then
        base.FireGL = function(self, ...)
            if (self.SLPAmmoUnloadPending) then return end
            local before = math.max(0, math.floor(tonumber(self:Clip2()) or 0))
            local resultA, resultB, resultC = originalFireGL(self, ...)
            if (before > self:Clip2() and SERVER) then
                local item = self.ixItem
                if (item and item.isIWP) then
                    item:SetData("iwpGLLoadedFeed", nil)
                    self.SLPGLLoadedFeed = nil
                    local saved, err = I.SaveItemState(item, self)
                    if (!saved) then
                        ErrorNoHalt("[SLP IWP GL] Fired round state save failed: " .. tostring(err) .. "\n")
                    end
                end
            end
            return resultA, resultB, resultC
        end
    end
end

function I.LoadUnderbarrelAmmoBox(boxItem, client)
    client = client or (boxItem and boxItem.player)
    if (!IsValid(client) or !client:GetCharacter() or IsValid(boxItem.entity)) then return false end

    local weapon = isfunction(I.GetLoadWeaponForAmmo)
        and I.GetLoadWeaponForAmmo(client, boxItem.iwpAmmoSpec or I.AmmoBoxByItem[boxItem.uniqueID])
        or client:GetActiveWeapon()
    local info = IsValid(weapon) and I.WeaponInfo[weapon:GetClass()]
    local item = IsValid(weapon) and weapon.ixItem
    local feed = IsValid(weapon) and I.GetUnderbarrelFeed(weapon)
    local spec = boxItem.iwpAmmoSpec or I.AmmoBoxByItem[boxItem.uniqueID]

    if (!info or info.kind != "firearm" or !item or !item.isIWP
        or item:GetData("equip", false) != true or !feed
        or !spec or !I.SupportsAmmoFeed(spec, feed)) then
        client:Notify("Эта коробка не подходит к установленному подствольному гранатомёту.")
        return false
    end

    if (IsBusy(weapon) or (isfunction(weapon.GetGLMode) and weapon:GetGLMode())) then
        client:Notify("Нельзя заряжать подствольный гранатомёт во время действия или переключения режима.")
        return false
    end

    local loadedFeed = item:GetData("iwpGLLoadedFeed") or weapon.SLPGLLoadedFeed
    if (weapon:Clip2() > 0 and loadedFeed != feed) then
        client:Notify("В подствольном гранатомёте уже заряжен другой тип выстрела.")
        return false
    end

    local rounds = math.max(0, math.floor(tonumber(boxItem:GetData("rounds", boxItem.ammoAmount)) or 0))
    if (rounds <= 0) then
        client:Notify("В коробке не осталось выстрелов.")
        return false
    end

    local oldReserves = GetReserves(item)
    local reserves = table.Copy(oldReserves)
    reserves[feed] = (tonumber(reserves[feed]) or 0) + rounds
    SaveReserves(item, reserves)
    SyncReserve(weapon, item, feed)

    -- A 40 mm underbarrel launcher is a single-shot system. When its chamber
    -- is empty, load the first round immediately so the player can switch to
    -- GL mode and fire without relying on SandStorm's generic reserve loader.
    local loadedImmediately = false
    if (weapon:Clip2() <= 0 and isfunction(I.FinishUnderbarrelGLReload)) then
        I.FinishUnderbarrelGLReload(weapon)
        loadedImmediately = weapon:Clip2() > 0
            and ((item:GetData("iwpGLLoadedFeed") or weapon.SLPGLLoadedFeed) == feed)
    else
        local saved, err = I.SaveItemState(item, weapon)
        if (!saved) then
            SaveReserves(item, oldReserves)
            SyncReserve(weapon, item, feed)
            ErrorNoHalt("[SLP IWP GL] Ammo-box load rolled back: " .. tostring(err) .. "\n")
            client:Notify("Не удалось сохранить запас гранат. Коробка не израсходована.")
            return false
        end
    end

    if (weapon:Clip2() <= 0 and !loadedImmediately) then
        SaveReserves(item, oldReserves)
        SyncReserve(weapon, item, feed)
        I.SaveItemState(item, weapon)
        client:Notify("Не удалось дослать выстрел в подствольный гранатомёт. Коробка не израсходована.")
        return false
    end

    boxItem:SetData("rounds", 0)
    client:EmitSound("items/ammo_pickup.wav", 75, 100, 0.8)
    client:Notify("В запас подствольного гранатомёта добавлено " .. rounds .. " выстр.")
    return true
end

local oldLoadAmmoBox = I.LoadAmmoBox
if (isfunction(oldLoadAmmoBox)) then
    I.LoadAmmoBox = function(boxItem, client)
        client = client or (boxItem and boxItem.player)
        local spec = boxItem and (boxItem.iwpAmmoSpec or I.AmmoBoxByItem[boxItem.uniqueID])
        local weapon = IsValid(client) and (isfunction(I.GetLoadWeaponForAmmo)
            and I.GetLoadWeaponForAmmo(client, spec) or client:GetActiveWeapon())
        local feed = IsValid(weapon) and I.GetUnderbarrelFeed(weapon)

        if (feed and spec and I.SupportsAmmoFeed(spec, feed)) then
            return I.LoadUnderbarrelAmmoBox(boxItem, client)
        end

        return oldLoadAmmoBox(boxItem, client)
    end
end

local function GetTargetInventories(inventory)
    local result = {inventory}
    local seen = {[inventory:GetID()] = true}

    for _, bagID in ipairs(inventory:GetBags()) do
        if (!seen[bagID]) then
            local bag = ix.item.inventories[bagID]
            if (bag) then
                seen[bagID] = true
                result[#result + 1] = bag
            end
        end
    end

    return result
end

local function FindFreeAmmoSlots(inventory, amount)
    local slots = {}
    for _, target in ipairs(GetTargetInventories(inventory)) do
        for y = 1, target.h do
            for x = 1, target.w do
                if (!target:GetItemAt(x, y)) then
                    slots[#slots + 1] = {inventory = target, x = x, y = y}
                    if (#slots >= amount) then return slots end
                end
            end
        end
    end
end

local function BuildBoxPlan(ammoItem, rounds)
    local capacity = math.max(1, math.floor(tonumber(ammoItem.ammoAmount) or 1))
    local plan, remaining = {}, rounds
    while (remaining > 0) do
        local count = math.min(capacity, remaining)
        plan[#plan + 1] = count
        remaining = remaining - count
    end
    return plan
end

function I.UnloadUnderbarrelAmmo(item)
    local client = item and item.player
    local character = IsValid(client) and client:GetCharacter()
    local inventory = character and character:GetInventory()
    if (!inventory or !item or item:GetData("equip", false) != true) then return false end

    local weapon = client:GetWeapon(item.class)
    if (!IsValid(weapon) or weapon.ixItem != item or IsBusy(weapon)
        or (isfunction(weapon.GetGLMode) and weapon:GetGLMode())) then
        client:Notify("Сначала завершите действие с оружием и выключите режим подствольного гранатомёта.")
        return false
    end

    local reserves = GetReserves(item)
    local loaded = math.max(0, math.floor(tonumber(weapon:Clip2()) or 0))
    local loadedFeed = item:GetData("iwpGLLoadedFeed") or weapon.SLPGLLoadedFeed
    if (loaded > 0 and !loadedFeed) then loadedFeed = I.GetUnderbarrelFeed(weapon) end
    if (loaded > 0 and !loadedFeed) then
        client:Notify("Не удалось определить тип заряженного выстрела. Разрядка отменена.")
        return false
    end

    local totals = table.Copy(reserves)
    if (loaded > 0) then totals[loadedFeed] = (tonumber(totals[loadedFeed]) or 0) + loaded end

    local feedList = {}
    for feed, amount in pairs(totals) do
        amount = math.max(0, math.floor(tonumber(amount) or 0))
        if (amount > 0) then feedList[#feedList + 1] = feed end
    end
    table.sort(feedList)

    if (#feedList == 0) then
        client:Notify("Подствольный гранатомёт пуст.")
        return false
    end

    local plan, totalRounds = {}, 0
    for _, feed in ipairs(feedList) do
        local spec = FindSpecForFeed(feed)
        local ammoItem = spec and spec.itemUniqueID and ix.item.list[spec.itemUniqueID]
        if (!spec or !ammoItem or ammoItem.width != 1 or ammoItem.height != 1) then
            client:Notify("Не найдена точная коробка для типа выстрела " .. tostring(feed) .. ". Разрядка отменена.")
            return false
        end

        local amount = math.max(0, math.floor(tonumber(totals[feed]) or 0))
        local counts = BuildBoxPlan(ammoItem, amount)
        for _, count in ipairs(counts) do
            plan[#plan + 1] = {spec = spec, rounds = count}
        end
        totalRounds = totalRounds + amount
    end

    local freeSlots = FindFreeAmmoSlots(inventory, #plan)
    if (!freeSlots or #freeSlots < #plan) then
        client:Notify("Недостаточно места в инвентаре для всех гранат.")
        return false
    end

    local beforeState, captureError = I.CaptureWeapon(weapon)
    if (!beforeState) then
        client:Notify("Не удалось сохранить состояние оружия. Разрядка отменена.")
        ErrorNoHalt("[SLP IWP GL] Pre-unload capture failed: " .. tostring(captureError) .. "\n")
        return false
    end

    local oldReserves = table.Copy(reserves)
    local oldLoadedFeed = item:GetData("iwpGLLoadedFeed")
    local reservedSlots = {}

    for _, slot in ipairs(freeSlots) do
        local target = slot.inventory
        target.slots[slot.x] = target.slots[slot.x] or {}
        if (target.slots[slot.x][slot.y] != nil) then
            for _, reserved in ipairs(reservedSlots) do
                reserved.inventory.slots[reserved.x][reserved.y] = nil
            end
            client:Notify("Инвентарь изменился. Повторите разрядку.")
            return false
        end
        target.slots[slot.x][slot.y] = true
        reservedSlots[#reservedSlots + 1] = slot
    end

    local transaction = {created = {}, nextIndex = 1, finished = false}
    weapon.SLPAmmoUnloadPending = true

    local function ReleaseUnusedReservations()
        for _, slot in ipairs(reservedSlots) do
            local target = slot.inventory
            if (target.slots[slot.x] and target.slots[slot.x][slot.y] == true) then
                target.slots[slot.x][slot.y] = nil
            end
        end
    end

    local function RollbackCreated()
        for index = #transaction.created, 1, -1 do
            local entry = transaction.created[index]
            if (entry.item and entry.inventory) then entry.inventory:Remove(entry.item:GetID()) end
        end
        transaction.created = {}
    end

    local function RestoreOriginal()
        if (IsValid(weapon) and weapon.ixItem == item) then
            I.RestoreWeapon(weapon, beforeState)
            SaveReserves(item, oldReserves)
            item:SetData("iwpGLLoadedFeed", oldLoadedFeed)
            weapon.SLPGLLoadedFeed = oldLoadedFeed
            SyncReserve(weapon, item, I.GetUnderbarrelFeed(weapon))
            I.SaveItemState(item, weapon)
        else
            item:SetData("iwpState", beforeState)
            SaveReserves(item, oldReserves)
            item:SetData("iwpGLLoadedFeed", oldLoadedFeed)
        end
    end

    local function Abort(reason)
        if (transaction.finished) then return end
        transaction.finished = true
        ReleaseUnusedReservations()
        RollbackCreated()
        RestoreOriginal()
        if (IsValid(weapon)) then weapon.SLPAmmoUnloadPending = nil end
        if (IsValid(client)) then
            client:Notify("Разрядка подствольного гранатомёта отменена: " .. tostring(reason) .. ".")
        end
        ErrorNoHalt("[SLP IWP GL] Unload transaction aborted: " .. tostring(reason) .. "\n")
    end

    local function Commit()
        if (transaction.finished) then return end
        if (!IsValid(client) or !IsValid(weapon) or weapon.ixItem != item
            or item:GetData("equip", false) != true) then
            Abort("оружие или владелец больше недоступны")
            return
        end

        weapon:SetClip2(0)
        SaveReserves(item, {})
        item:SetData("iwpGLLoadedFeed", nil)
        weapon.SLPGLLoadedFeed = nil
        SyncReserve(weapon, item, nil)

        local saved, saveError = I.SaveItemState(item, weapon)
        if (!saved) then
            Abort("не удалось сохранить пустое состояние: " .. tostring(saveError))
            return
        end

        transaction.finished = true
        weapon.SLPAmmoUnloadPending = nil
        client:EmitSound("items/ammo_pickup.wav", 75, 100, 0.8)
        client:Notify("Извлечено " .. totalRounds .. " гранат подствольного гранатомёта в " .. #plan .. " предметов.")
    end

    local function CreateNext()
        if (transaction.finished) then return end
        local index = transaction.nextIndex
        if (index > #plan) then Commit() return end

        local entry = plan[index]
        local slot = reservedSlots[index]
        local target = slot.inventory
        local targetID, x, y = target:GetID(), slot.x, slot.y
        transaction.nextIndex = index + 1

        local function OnCreated(newItem)
            if (transaction.finished) then
                if (newItem and isfunction(newItem.Remove)) then
                    newItem.gridX = x
                    newItem.gridY = y
                    newItem:Remove()
                end
                return
            end
            if (!newItem) then Abort("Helix не создал предмет гранаты") return end

            newItem.gridX = x
            newItem.gridY = y
            for xOffset = 0, newItem.width - 1 do
                local gridX = x + xOffset
                target.slots[gridX] = target.slots[gridX] or {}
                for yOffset = 0, newItem.height - 1 do
                    target.slots[gridX][y + yOffset] = newItem
                end
            end

            target:SendSlot(x, y, newItem)
            hook.Run("InventoryItemAdded", nil, target, newItem)
            transaction.created[#transaction.created + 1] = {inventory = target, item = newItem}
            CreateNext()
        end

        local ok, err = pcall(ix.item.Instance,
            targetID,
            entry.spec.itemUniqueID,
            {rounds = entry.rounds},
            x,
            y,
            OnCreated,
            character:GetID(),
            client:SteamID64()
        )
        if (!ok) then Abort("ошибка создания предмета: " .. tostring(err)) end
    end

    CreateNext()
    timer.Simple(20, function()
        if (!transaction.finished) then Abort("тайм-аут сохранения предметов") end
    end)
    return false
end

print("[SLP IWP GL] Server-side per-weapon underbarrel ammunition adapter loaded.")

if (ix.command) then
    ix.command.Add("SLPIWPGLDebug", {
        description = "Показать конфигурацию подствольного гранатомёта в руках.",
        adminOnly = true,
        OnRun = function(self, client)
            local weapon = client:GetActiveWeapon()
            if (!IsValid(weapon)) then return "Нет активного оружия." end
            client:ChatPrint("[SLP GL DEBUG] SWEP: " .. weapon:GetClass())
            local feed = I.GetUnderbarrelFeed(weapon)
            local item = weapon.ixItem
            local spec = I.AmmoBoxByItem["slp_anomaly_ammo_m209"]
            local reserves = item and GetReserves(item) or {}
            client:ChatPrint("[SLP GL DEBUG] feed: " .. tostring(feed))
            client:ChatPrint("[SLP GL DEBUG] ixItem: " .. tostring(item and item.uniqueID)
                .. "; equip: " .. tostring(item and item:GetData("equip", false)))
            client:ChatPrint("[SLP GL DEBUG] GLMode: " .. tostring(isfunction(weapon.GetGLMode) and weapon:GetGLMode())
                .. "; Clip2: " .. tostring(weapon:Clip2())
                .. "; reserve[" .. tostring(feed) .. "]: " .. tostring(feed and reserves[feed] or 0))
            client:ChatPrint("[SLP GL DEBUG] M209 spec: " .. tostring(spec and spec.feed)
                .. "; compatible: " .. tostring(spec and I.SupportsAmmoFeed(spec, feed)))
            client:ChatPrint("[SLP GL DEBUG] AttData: " .. tostring(isfunction(weapon.GetAttData) and weapon:GetAttData() or "нет метода"))
            if (isfunction(weapon.GetGLConfig)) then
                local cfg = weapon:GetGLConfig()
                client:ChatPrint("[SLP GL DEBUG] GLConfig: " .. string.sub(util.TableToJSON(cfg or {}, false) or tostring(cfg), 1, 900))
            else
                client:ChatPrint("[SLP GL DEBUG] GetGLConfig: нет метода")
            end
            local attData = isfunction(weapon.GetAttData) and weapon:GetAttData() or ""
            for token in string.gmatch(tostring(attData or ""), "[^;]+") do
                local _, attachmentID = string.match(token, "^([%w_]+)=([%w_]+)$")
                local definition = attachmentID and SandSwep and SandSwep.Attachments and SandSwep.Attachments[attachmentID]
                if (definition) then
                    local gl = definition.GL
                    client:ChatPrint("[SLP GL DEBUG] " .. tostring(attachmentID) .. " GL="
                        .. string.sub(util.TableToJSON(gl or {}, false) or tostring(gl), 1, 500))
                end
            end
            return "Диагностика GL выведена в чат."
        end
    })

    ix.command.Add("SLPIWPGLAudit", {
        description = "Проверить коробки и адаптеры подствольных гранатомётов IWP.",
        adminOnly = true,
        OnRun = function(self, client)
            local vog = ix.item.list["slp_anomaly_ammo_vog_25"]
            local m433 = ix.item.list["slp_anomaly_ammo_m433"]
            local vogCount, m433Count, m203Count = 0, 0, 0

            for attachmentID, definition in pairs((SandSwep and SandSwep.Attachments) or {}) do
                local gl = istable(definition) and definition.GL
                if (istable(gl)) then
                    local haystack = string.lower(tostring(attachmentID) .. " "
                        .. tostring(definition.Name or "") .. " "
                        .. tostring(gl.Model or "") .. " "
                        .. tostring(util.TableToJSON(gl, false) or ""))
                    if (string.find(haystack, "m203", 1, true) or string.find(haystack, "m209", 1, true)) then
                        m203Count = m203Count + 1
                        client:ChatPrint("M203/M209 модуль: " .. attachmentID)
                    elseif (string.find(haystack, "m433", 1, true)) then
                        m433Count = m433Count + 1
                        client:ChatPrint("M433 модуль: " .. attachmentID)
                    elseif (string.find(haystack, "vog25", 1, true) or string.find(haystack, "vog_25", 1, true)
                        or string.find(haystack, "vog-25", 1, true)) then
                        vogCount = vogCount + 1
                        client:ChatPrint("ВОГ-25 модуль: " .. attachmentID)
                    end
                end
            end

            client:ChatPrint("[SLP IWP GL] ВОГ-25 item: " .. (vog and "OK" or "ОТСУТСТВУЕТ")
                .. "; M433 item: " .. (m433 and "OK" or "ОТСУТСТВУЕТ")
                .. "; M209 item: " .. (ix.item.list["slp_anomaly_ammo_m209"] and "OK" or "ОТСУТСТВУЕТ")
                .. "; модулей ВОГ-25: " .. vogCount .. "; модулей M433: " .. m433Count
                .. "; модулей M203/M209: " .. m203Count)

            return "Проверка подствольных гранатомётов завершена."
        end
    })
end
