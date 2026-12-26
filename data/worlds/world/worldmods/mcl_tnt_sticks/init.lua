mcl_tnt_sticks = {
	registered_sticks = {},
}

local S = core.get_translator(core.get_current_modname())
-- steal translated strings from other mods that are known to have them
local ST = core.get_translator("mcl_throwing")
local STNT = core.get_translator("mcl_tnt")

local stack_max = tonumber(core.settings:get("mcl_tnt_sticks.stack_max")) or 16
local craft_output = tonumber(core.settings:get("mcl_tnt_sticks.craft_output")) or 2

local CANONICAL_NAME = "tnt_stick"
local GRAVITY = tonumber(core.settings:get("movement_gravity")) or 9.81

local last_usages = {} -- index by TNT stick key, then index by player ObjectRef
core.register_on_leaveplayer(function(player)
	for name, tbl in pairs(last_usages) do
		tbl[player] = nil
	end
end)

-- taken from mcl_throwing
-- originally by Wuzzy, AFCMS, cora, ryvnf, halon, and other Mineclonia contributors
-- source: <https://codeberg.org/mineclonia/mineclonia/src/commit/886612e0bf6585e9244a8e704a805f4948524a57/mods/ITEMS/mcl_throwing/register.lua#L55-L79>
local function check_object_hit(self, pos, dmg)
	local thrower = self._thrower
	if type(thrower) == "string" then
		thrower = core.get_player_by_name(thrower)
	end

	for object in core.objects_inside_radius(pos, 1.5) do
		local entity = object:get_luaentity()
		if not entity or entity.name ~= self.object:get_luaentity().name then
			local is_player = object:is_player()
			local is_valid_entity = entity and (entity.is_mob == true or entity._hittable_by_projectile)
			if (is_player or is_valid_entity) and (thrower ~= object or self.timer > 0.5) then
				local pl = thrower and thrower.is_player and thrower or type(thrower) == "string" and core.get_player_by_name(thrower)
				if pl then
					object:punch(pl, 1.0, {
						full_punch_interval = 1.0,
						damage_groups = dmg,
					}, nil)
					return true
				end
			end
		end
	end
	return false
end

local function explode_and_self_destruct(pos, range, def_param, obj)
	local param = table.copy(def_param)
	if #(core.find_nodes_in_area(pos:add(-1), pos:add(1), {"group:water"})) > 0 then
		param.griefing = false
	end
	mcl_explosions.explode(pos, range, param, obj)
	obj:remove()
end

mcl_tnt_sticks.tpl_item_def = {
	_doc_items_usagehelp = ST("Use the place key to throw."),
	stack_max = stack_max,
	groups = {weapon_ranged = 1, tnt_stick = 1},
	_on_dispense = mcl_throwing.dispense_function,
}

mcl_tnt_sticks.tpl_entity_def = {
	physical = false,
	timer = 0,
	visual_size = {x = 0.9, y = 0.9},
	pointable = false,
	get_staticdata = mcl_throwing.get_staticdata,
	on_activate = mcl_throwing.on_activate,
	_thrower = nil,
	_lastpos = {},
	_stuck = false,
}

function mcl_tnt_sticks.get_on_step_function(def) return function(self, dtime)
	self.timer = self.timer + dtime
	local pos = self.object:get_pos()
	local node = core.get_node(pos)
	local node_def = core.registered_nodes[node.name]

	if self._lastpos.x then
		local is_solid = not node_def or node_def.walkable
		if def.timed then
			if is_solid then
				self.object:set_velocity(vector.zero())
				self.object:set_acceleration(vector.zero())

				if not self._stuck then
					self._stuck = true
					self.timer = 0
					core.sound_play("tnt_ignite", {
						pos = pos,
						gain = 0.8,
						max_hear_distance = 10
					}, true)
				end

				if self.timer > tnt.BOOMTIMER then
					explode_and_self_destruct(pos, def.range, def.param, self.object)
				end
				return
			elseif self._stuck then
				self._stuck = false
				self.object:set_acceleration(vector.new(0, -GRAVITY, 0))
			end
		elseif is_solid then
			explode_and_self_destruct(pos, def.range, def.param, self.object)
			return
		end
	end

	if (not def.timed) and check_object_hit(self, pos, 0) then
		explode_and_self_destruct(pos, def.range, def.param, self.object)
		return
	end

	self._lastpos = pos
end end

function mcl_tnt_sticks.get_throw_function(name, cooldown)
	cooldown = cooldown or 3
	-- taken from mcl_throwing
	-- originally by Wuzzy, AFCMS, cora, ryvnf, and other Mineclonia contributors
	-- source: <https://codeberg.org/mineclonia/mineclonia/src/commit/886612e0bf6585e9244a8e704a805f4948524a57/mods/ITEMS/mcl_throwing/init.lua#L41-L56>
	return function(item, player, pointed_thing)
		local rc = mcl_util.call_on_rightclick(item, player, pointed_thing)
		if rc then return rc end

		if mcl_util.place_was_held(player) then
			return
		end

		local now = os.time()
		if now - (last_usages[name][player] or (now - cooldown)) < cooldown then
			return
		end
		last_usages[name][player] = now

		local ppos = player:get_pos()
		local dir = player:get_look_dir()
		mcl_throwing.throw(item, vector.offset(ppos, 0, 1.5, 0), dir, velocity, player:get_player_name())
		if not core.is_creative_enabled(player:get_player_name()) then
			item:take_item()
		end
		return item
	end
end

function mcl_tnt_sticks.generate_tt_help(help_string, range)
	return table.concat({
		ST("Throwable"),
		help_string,
		STNT("Explosion radius: @1", tostring(range or 3))
	}, "\n")
end

function mcl_tnt_sticks.register_stick(name, def)
	local is_canonical = name == CANONICAL_NAME

	def.range = def.range or 3 -- explosion range default

	local item_name = def.item_name or ("mcl_tnt_sticks:" .. name)
	local entity_name = def.entity_name or (item_name .. "_entity")
	local texture = "mcl_tnt_sticks_" .. name .. ".png"

	-- register the TNT stick entity that will be thrown
	core.register_entity(entity_name, table.merge(mcl_tnt_sticks.tpl_entity_def, {
		textures = {texture},
		on_step = mcl_tnt_sticks.get_on_step_function(def)
	}, def.entity_def or {}))

	-- register craftitem that players will actually interact with
	core.register_craftitem(item_name, table.merge(mcl_tnt_sticks.tpl_item_def, {
		inventory_image = texture,
		on_place = mcl_tnt_sticks.get_throw_function(name, def.cooldown),
		on_secondary_use = mcl_tnt_sticks.get_throw_function(name, def.cooldown),
	}, def.item_def or {}))

	-- 22 is the velocity that every throwable object uses
	-- but those are really light, e.g. snowballs and eggs
	-- thus it is set 2 points higher here to account for "gravitation"
	mcl_throwing.register_throwable_object(item_name, entity_name, def.velocity or 24)

	-- construct the crafting recipe
	if def.craft_item and not is_canonical then
		core.register_craft({
			type = "shapeless",
			output = item_name,
			recipe = {def.craft_item, "mcl_tnt_sticks:" .. CANONICAL_NAME},
		})
	end

	mcl_tnt_sticks.registered_sticks[name] = table.update_nil(def, {
		item_name = item_name,
		entity_name = entity_name,
	})
	last_usages[name] = {}
end

mcl_tnt_sticks.register_stick("tnt_stick", {
	item_def = {
		description = S("TNT Stick"),
		_tt_help = mcl_tnt_sticks.generate_tt_help(S("Explodes on impact")),
	},
})

mcl_tnt_sticks.register_stick("sticky_tnt_stick", {
	item_def = {
		description = S("Sticky TNT Stick"),
		_tt_help = mcl_tnt_sticks.generate_tt_help(S("Sticks to surfaces and explodes after 4 seconds")),
	},
	craft_item = "mcl_mobitems:slimeball",
	timed = true,
})

mcl_tnt_sticks.register_stick("fire_tnt_stick", {
	item_def = {
		description = S("Fire TNT Stick"),
		_tt_help = mcl_tnt_sticks.generate_tt_help(S("Explodes on impact and ignites nearby blocks")),
	},
	param = {fire = true},
	craft_item = "mcl_fire:fire_charge",
	cooldown = 5,
})

core.register_craft({
	output = "mcl_tnt_sticks:" .. CANONICAL_NAME .. " " .. tostring(craft_output),
	recipe = {
		{"mcl_mobitems:gunpowder"},
		{"group:sand"},
		{"mcl_mobitems:gunpowder"},
	},
})
