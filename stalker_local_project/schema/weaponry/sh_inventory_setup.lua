-- S.T.A.L.K.E.R. the Local Project
-- Inventory layout dimensions and P2P distribution for the background artwork.

if (!ix or !ix.config) then return end

ix.config.SetDefault("inventoryWidth", 11)
ix.config.SetDefault("inventoryHeight", 16)

if (SERVER) then
    -- The background contains exactly 11 columns by 16 rows.
    -- Set the framework defaults so both new and restored characters use that grid.
    if (ix.config.Get("inventoryWidth") != 11) then
        ix.config.Set("inventoryWidth", 11)
    end

    if (ix.config.Get("inventoryHeight") != 16) then
        ix.config.Set("inventoryHeight", 16)
    end

    resource.AddFile("materials/stalker_local_project/inventory_background.jpg")
end

print("[SLP Inventory] 11x16 grid configuration loaded.")
