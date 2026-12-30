-- Remove obsolete item instances left in the Helix database by discarded inventory experiments.
-- This does not touch characters, factions, rank data, or any currently registered item.
if not SERVER then return end

local LEGACY_ITEM_IDS = {
    "stalker_bag",
    "medkit",
    "bandage",
    "mre",
    "food_mre",
    "ammo_pistol",
    "junk_files"
}

timer.Simple(15, function()
    if not mysql or not mysql.Delete then
        ErrorNoHalt("[SLP Cleanup] MySQL is not available; legacy item cleanup was skipped.\n")
        return
    end

    local query = mysql:Delete("ix_items")
    query:WhereIn("unique_id", LEGACY_ITEM_IDS)
    query:Execute()
end)
