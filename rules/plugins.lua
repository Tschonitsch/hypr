--    ______ _             _                        _
--    | ___ \ |           (_)                      | |
--    | |_/ / |_   _  __ _ _ _ __  ___   _ __ _   _| | ___  ___
--    |  __/| | | | |/ _` | | '_ \/ __| | '__| | | | |/ _ \/ __|
--    | |   | | |_| | (_| | | | | \__ \ | |  | |_| | |  __/\__ \
--    \_|   |_|\__,_|\__, |_|_| |_|___/ |_|   \__,_|_|\___||___/
--                    __/ |
--                   |___/

-- ---------- rules ----------
-- -- confined-floats --
hl.window_rule({
    name = "confined-floats",
    match = {
        class = ".*",
        float = true,
    },
    ["confined-floats:confine"] = true,
})
-- -- confined-floats --

-- -- Hymission --
if hl.plugin and hl.plugin.hymission then
    hl.bind("SUPER + TAB", hl.plugin.hymission.toggle, {
        description = "Mission Control"
    })
end
-- -- Hymission --
-- ---------- rules ----------
