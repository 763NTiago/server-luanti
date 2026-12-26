local reaper = {}
rawset(_G, "sttalis_reaper", reaper)

dofile(core.get_modpath(core.get_current_modname()) .. "/config.lua")
dofile(core.get_modpath(core.get_current_modname()) .. "/storage.lua")
dofile(core.get_modpath(core.get_current_modname()) .. "/models.lua")
dofile(core.get_modpath(core.get_current_modname()) .. "/particles.lua")
dofile(core.get_modpath(core.get_current_modname()) .. "/player.lua")
dofile(core.get_modpath(core.get_current_modname()) .. "/commands.lua")

mcl_skins.register_simple_skin({texture = "sttalis_reaper_skin.png"})
mcl_skins.register_simple_skin({texture = "family_access_sttalis.png"})
core.log("action", "[sttalis_reaper] Loaded exclusive reaper configuration")
