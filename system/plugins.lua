--    ______ _             _       
--    | ___ \ |           (_)      
--    | |_/ / |_   _  __ _ _ _ __  
--    |  __/| | | | |/ _` | | '_ \ 
--    | |   | | |_| | (_| | | | | |
--    \_|   |_|\__,_|\__, |_|_| |_|
--                    __/ |        
--                   |___/         

-- ---------- Config ----------
hl.config({

    -- ---------- Plugin ----------
    plugin = {
        hyprcapture = {
            window_background = "transparent", -- transparent, real, white, black, follow-system
            window_border = "remove", -- keep, remove
            window_shadow = "remove", -- keep, remove

            remember_settings = true,

            fullscreen_scope = "current",

            -- Recording --
            record_format = "mp4",
            record_transparent_format = "mp4",
            record_transparent_codec = "auto",
            record_fps = 60,
            record_audio = "system",
            record_codec = "auto",
            record_preset = "veryfast",
            record_countdown_seconds = 3,
            record_max_seconds = 0,

        },
    },
    -- ---------- Plugin ----------
})
-- ---------- Config ----------
