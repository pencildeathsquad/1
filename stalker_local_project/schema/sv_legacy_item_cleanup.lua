-- Remove obsolete item instances left in the Helix database by discarded inventory experiments.
-- Only explicitly listed legacy IDs are affected; current/unknown addon items are untouched.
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

local function CleanupLegacyItems()
    if not mysql or not mysql.Delete then
        ErrorNoHalt("[SLP Cleanup] MySQL is not available; legacy item cleanup was skipped.\\n")
        return
    end

    local query = mysql:Delete("ix_items")
    query:WhereIn("unique_id", LEGACY_ITEM_IDS)
    query:Execute()
end

-- Queue immediately so the DELETE is ordered before normal character inventory
-- restores; repeat once after startup in case the database was still connecting.
timer.Simple(0, CleanupLegacyItems)
timer.Simple(15, CleanupLegacyItems)
