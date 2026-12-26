local reaper = {}
rawset(_G, "sttalis_reaper", reaper)

dofile(core.get_modpath(core.get_current_modname()) .. "/config.lua")
dofile(core.get_modpath(core.get_current_modname()) .. "/storage.lua")
dofile(core.get_modpath(core.get_current_modname()) .. "/particles.lua")
dofile(core.get_modpath(core.get_current_modname()) .. "/player.lua")
dofile(core.get_modpath(core.get_current_modname()) .. "/commands.lua")

for _, texture in ipairs({reaper.reaper_skin, reaper.normal_skin}) do
	if not mcl_skins.texture_to_simple_skin[texture] then
		mcl_skins.register_simple_skin({texture = texture})
	end
end
core.log("action", "[sttalis_reaper] Loaded exclusive reaper configuration")
