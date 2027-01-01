-- SLP IWP underbarrel grenade bridge.
-- Underbarrel ammunition is stored on the exact Helix weapon item, never in
-- the shared SMG1_Grenade reserve used by unrelated weapons.
if (!ix or !ix.item or !Schema or !Schema.IWP) then return end

local I = Schema.IWP

function I.GetUnderbarrelFeed(weapon)
    if (!IsValid(weapon)) then return nil end

    local cfg = isfunction(weapon.GetGLConfig) and weapon:GetGLConfig() or nil
    local haystack = ""

    if (istable(cfg)) then
        -- SandStorm forks expose the projectile identity under different keys.
        -- Serializing the complete config catches Model, Ammo, Projectile and
        -- nested launcher metadata without depending on one addon revision.
        local encoded = util.TableToJSON(cfg, false)
        haystack = string.lower(tostring(encoded or ""))
    end

    if (isfunction(weapon.GetAttData)) then
        haystack = haystack .. " " .. string.lower(tostring(weapon:GetAttData() or ""))
    end

    -- Launcher models are sometimes named after the mounting system,
    -- not the projectile. M203-family launchers use M433; GP-25-family
    -- launchers use VOG-25 in this project.
    if (string.find(haystack, "m433", 1, true) or string.find(haystack, "m203", 1, true)) then
        return "underbarrel_m433"
    end
    if (string.find(haystack, "vog25", 1, true) or string.find(haystack, "vog_25", 1, true)
        or string.find(haystack, "vog-25", 1, true)
        or string.find(haystack, "gp25", 1, true) or string.find(haystack, "gp_25", 1, true)
        or string.find(haystack, "gp-25", 1, true)) then
        return "underbarrel_vog25"
    end

    return nil
end

function I.SupportsAmmoFeed(spec, feed)
    if (!istable(spec)) then return false end
    if (!feed) then return spec.feed == nil end
    if (spec.feed == feed) then return true end
    return istable(spec.feeds) and spec.feeds[feed] == true
end

local function IsBusy(weapon)
    if (!IsValid(weapon) or weapon.SLPAmmoUnloadPending) then return true end
    if (isfunction(weapon.IsReloading) and weapon:IsReloading()) then return true end
    if (isfunction(weapon.GetReloadStage) and weapon:GetReloadStage() != 0) then return true end
    if (isfunction(weapon.IsGLReloading) and weapon:IsGLReloading()) then return true end
    if (isfunction(weapon.IsUsing) and weapon:IsUsing()) then return true end
    return false
end

-- Extend the existing Load action only for a matching installed underbarrel.
-- All primary-magazine checks remain in the original action.
for uniqueID, spec in pairs(I.AmmoBoxByItem or {}) do
    local item = ix.item.list[uniqueID]
    local action = item and item.functions and item.functions.SLP_2_Load
    if (action and isfunction(action.OnCanRun)) then
        local oldCanRun = action.OnCanRun
        local boxSpec = spec

        action.OnCanRun = function(self, ...)
            local client = self.player
            if (IsValid(client) and client:GetCharacter()) then
                local weapon = isfunction(I.GetLoadWeaponForAmmo)
                    and I.GetLoadWeaponForAmmo(client, boxSpec) or client:GetActiveWeapon()
                local feed = I.GetUnderbarrelFeed(weapon)
                if (feed and I.SupportsAmmoFeed(boxSpec, feed)) then
                    local rounds = math.max(0, math.floor(tonumber(self:GetData("rounds", self.ammoAmount)) or 0))
                    local info = IsValid(weapon) and I.WeaponInfo[weapon:GetClass()]
                    if (rounds > 0 and info and info.kind == "firearm"
                        and weapon.ixItem and weapon.ixItem.isIWP
                        and weapon.ixItem:GetData("equip", false) == true
                        and !IsBusy(weapon)
                        and !(isfunction(weapon.GetGLMode) and weapon:GetGLMode())) then
                        return true
                    end
                end
            end

            return oldCanRun(self, ...)
        end
    end
end

-- Separate action: primary ammunition and underbarrel ammunition are unloaded
-- independently, preserving the exact projectile type and weapon instance.
for className, uniqueID in pairs(I.Weapons or {}) do
    local info = I.WeaponInfo[className]
    local item = ix.item.list[uniqueID]
    if (item and info and info.kind == "firearm") then
        item.functions = item.functions or {}
        item.functions.UnloadGLIWP = {
            name = "Разрядить подствольный гранатомёт",
            tip = "Вернуть ВОГ-25 или M433 в отдельные предметы инвентаря",
            icon = "icon16/arrow_down.png",
            OnRun = function(self)
                if (isfunction(I.UnloadUnderbarrelAmmo)) then
                    return I.UnloadUnderbarrelAmmo(self)
                end
                if (IsValid(self.player)) then self.player:Notify("Адаптер подствольного гранатомёта пока недоступен.") end
                return false
            end,
            OnCanRun = function(self)
                local client = self.player
                if (!IsValid(client) or !client:GetCharacter() or IsValid(self.entity)
                    or self:GetData("equip", false) != true) then return false end

                local weapon = client:GetWeapon(self.class)
                if (!IsValid(weapon) or weapon.ixItem != self or IsBusy(weapon)
                    or (isfunction(weapon.GetGLMode) and weapon:GetGLMode())) then return false end

                local reserves = self:GetData("iwpGLReserves", {})
                if (istable(reserves)) then
                    for _, amount in pairs(reserves) do
                        if (tonumber(amount) and tonumber(amount) > 0) then return true end
                    end
                end

                return weapon:Clip2() > 0
            end
        }
    end
end

-- Replace SandStorm's shared reserve behavior for IWP underbarrels. The
-- authoritative server implementation is installed by sv_iwp_gl.lua.
local base = weapons.GetStored("weapon_iwp_base")
if (istable(base)) then
    base.GetGLReserve = function(self)
        if (CLIENT) then return self:GetNW2Int("SLP_GLReserve", 0) end

        local item = self.ixItem
        local feed = I.GetUnderbarrelFeed(self)
        if (!item or !feed) then return 0 end

        local reserves = item:GetData("iwpGLReserves", {})
        return istable(reserves) and math.max(0, math.floor(tonumber(reserves[feed]) or 0)) or 0
    end

    base.FinishGLReload = function(self)
        if (SERVER and isfunction(I.FinishUnderbarrelGLReload)) then
            return I.FinishUnderbarrelGLReload(self)
        end
    end

    base.UpdateGLState = function(self)
        if (SERVER and isfunction(I.UpdateUnderbarrelGLState)) then
            return I.UpdateUnderbarrelGLState(self)
        end

        -- Client-side visual state only. Never mint shared GMod reserve ammo.
        local key = self:GetAttData()
        if (self._idleAttKey != key) then
            local first = self._idleAttKey == nil
            self._idleAttKey = key
            if (!first and !self:IsActionBusy() and !self:GetSprinting()) then self:PlayIdleAnim() end
        end

        local cfg = self:GetGLConfig()
        if (!cfg) then
            if (self:GetGLMode()) then
                self:SetGLMode(false)
                self:PlayIdleAnim()
            end
            self:ClearAction("glreload")
        end
    end
end

print("[SLP IWP GL] Shared underbarrel feed registry loaded.")
