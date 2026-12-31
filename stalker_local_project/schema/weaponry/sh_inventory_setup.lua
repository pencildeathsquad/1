-- S.T.A.L.K.E.R. the Local Project
-- Logical inventory dimensions for the custom SLP grid. No background artwork is required.

if (!ix or !ix.config) then return end

ix.config.SetDefault("inventoryWidth", 11)
ix.config.SetDefault("inventoryHeight", 16)

if (SERVER) then
    -- The custom interface renders an independently positioned 11x16 grid.
    -- Set the framework defaults so both new and restored characters use that grid.
    if (ix.config.Get("inventoryWidth") != 11) then
        ix.config.Set("inventoryWidth", 11)
    end

    if (ix.config.Get("inventoryHeight") != 16) then
        ix.config.Set("inventoryHeight", 16)
    end

end

print("[SLP Inventory] 11x16 grid configuration loaded.")
