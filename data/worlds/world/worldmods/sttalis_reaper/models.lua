local sttalis_reaper = rawget(_G, "sttalis_reaper")

sttalis_reaper.overlays = {}

core.register_entity("sttalis_reaper:overlay", {
	initial_properties = {
		physical = false,
		collide_with_objects = false,
		pointable = false,
		static_save = false,
		visual = "mesh",
		mesh = sttalis_reaper.model,
		textures = {sttalis_reaper.model_texture},
		visual_size = {x = 1.0, y = 1.0, z = 1.0},
		glow = 5,
		backface_culling = false,
		armor_groups = {immortal = 1},
	},
	on_activate = function(self)
		self.object:set_armor_groups({immortal = 1})
	end,
	on_deactivate = function(self)
		if self.player_name then
			sttalis_reaper.overlays[self.player_name] = nil
		end
	end,
})

function sttalis_reaper.remove_overlay(player)
	local name = player:get_player_name()
	local object = sttalis_reaper.overlays[name]
	if object and object:is_valid() then
		object:remove()
	end
	sttalis_reaper.overlays[name] = nil
end

function sttalis_reaper.add_overlay(player)
	local name = player:get_player_name()
	sttalis_reaper.remove_overlay(player)
	local pos = player:get_pos()
	local object = core.add_entity(pos, "sttalis_reaper:overlay")
	if not object then
		core.log("error", "[sttalis_reaper] Failed to create overlay for " .. name)
		return
	end
	object:set_attach(player, "", vector.new(0, 0, 0), vector.zero())
	object:set_armor_groups({immortal = 1})
	local entity = object:get_luaentity()
	if entity then
		entity.player_name = name
	end
	sttalis_reaper.overlays[name] = object
end
