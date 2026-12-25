--      ___            _ _       
--     / _ \          | (_)      
--    / /_\ \_   _  __| |_  ___  
--    |  _  | | | |/ _` | |/ _ \ 
--    | | | | |_| | (_| | | (_) |
--    \_| |_/\__,_|\__,_|_|\___/ 
                              
-- ---------- Audio ----------
-- Swapped on purpose: the "raise" key lowers the volume and vice versa
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"), { locked = true, repeating = true, desc = "lowers the volume" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 2%+"), { locked = true, repeating = true, desc = "raises the volume" })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, desc = "mutes the volume" })
-- ---------- Audio ----------
