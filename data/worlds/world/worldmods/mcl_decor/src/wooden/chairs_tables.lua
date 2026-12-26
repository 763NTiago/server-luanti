-- mcl_decor/src/wooden/chairs_tables.lua

local table_merge = table.merge or function(t, ...)
	local t2 = table.copy(t)
	return table.update(t2, ...)
end

mcl_decor.tpl_chair = {
	drawtype = "nodebox",
	node_box = {
		type = "fixed",
		fixed = {
			{-0.25, 0, 0.125, 0.25, 0.5, 0.25},
			{-0.25, -0.125, -0.25, 0.25, 0, 0.25},
			{-0.25, -0.5, 0.125, -0.125, -0.125, 0.25},
			{0.125, -0.5, -0.25, 0.25, -0.125, -0.125},
			{0.125, -0.5, 0.125, 0.25, -0.125, 0.25},
			{-0.25, -0.5, -0.25, -0.125, -0.125, -0.125},
		}
	},
	is_ground_content = false,
	paramtype = "light",
	paramtype2 = "facedir",
	sunlight_propagates = true,
	selection_box = {
		type = "fixed",
		fixed = {-0.25, -0.5, -0.25, 0.25, 0.5, 0.25},
	},
	_mcl_hardness = 1,
	_mcl_blast_resistance = 1,
	_mcl_burntime = 8,
	sounds = mcl_sounds.node_sound_wood_defaults(),
	on_rightclick = mcl_cozy.sit
}

mcl_decor.tpl_table = {
	drawtype = "nodebox",
	node_box = {
		type = "fixed",
		fixed = {
			{-0.5, 0.375, -0.5, 0.5, 0.5, 0.5},
			{-0.4375, -0.5, -0.4375, -0.3125, 0.375, -0.3125},
			{0.3125, -0.5, -0.4375, 0.4375, 0.375, -0.3125},
			{0.3125, -0.5, 0.3125, 0.4375, 0.375, 0.4375},
			{-0.4375, -0.5, 0.3125, -0.3125, 0.375, 0.4375},
		},
	},
	selection_box = {
		type = "fixed",
		fixed = {-0.5, -0.5, -0.5, 0.5, 0.5, 0.5},
	},
	is_ground_content = false,
	paramtype = "light",
	sunlight_propagates = true,
	_mcl_hardness = 2,
	_mcl_blast_resistance = 3,
	_mcl_burntime = 10,
	sounds = mcl_sounds.node_sound_wood_defaults(),
}

local tpl_groups = {
	handy = 1, axey = 1, attached_node = 1, material_wood = 1,
	deco_block = 1,
	-- fire_encouragement = 5, fire_flammability = 20
}

function mcl_decor.register_chair(name, tbl)
	local node_name = "mcl_decor:chair_" .. name
	local flammable = core.get_item_group(tbl.wood, "flammable")

	local wood_def = core.registered_nodes[tbl.wood]
	local tree_def = core.registered_nodes[tbl.tree]

	local planks_txt = wood_def.tiles[1]
	local planks_vert_txt = "(" .. planks_txt .. "^[transformR90)"
	local tree_side_txt = tree_def.tiles[3]
	if type(tree_side_txt) == "table" then
		tree_side_txt = tree_side_txt.name
		-- local anim = tree_side_txt.animation
		-- if anim then
		-- 	tree_side_txt = "(" .. tree_side_txt.name
		-- 		.. "^[sheet:1x2"
		-- 		.. ":0,0" .. ")"
		-- end
	end

	local top_txt = planks_txt
	local back_txt = planks_txt
	local legs_txt = tree_side_txt

	local back_set = core.settings:get("mcl_decor_chair_back_style")
	if back_set == "vertical" then
		back_txt = planks_vert_txt
	elseif back_set == "tree" then
		back_txt = tree_side_txt
		top_txt = tree_side_txt .. "^[lowpart:62.5:" .. planks_txt
	end

	local legs_set = core.settings:get("mcl_decor_furniture_leg_style")
	if legs_set == "classic" then
		legs_txt = planks_txt
	elseif legs_set == "vertical" then
		legs_txt = planks_vert_txt
	end

	local node_def = table_merge(mcl_decor.tpl_chair, {
		tiles = {
			top_txt,
			planks_txt,
			back_txt .. "^[lowpart:50:" .. planks_txt .. "^[lowpart:37:" .. legs_txt,
		},
		groups = table_merge(tpl_groups, {
			chair = 1,
			flammable = flammable,
			fire_encouragement = core.get_item_group(tbl.wood, "fire_encouragement"),
			fire_flammability = core.get_item_group(tbl.wood, "fire_flammability"),
		})
	}, tbl.node_def)
	if mcl_decor.burntime_in_nodedef and (not wood_def._mcl_burntime or wood_def._mcl_burntime == 0) then
		node_def._mcl_burntime = nil
	end

	core.register_node(node_name, node_def)
	core.register_craft({
		output = node_name .. " 2",
		recipe = {
			{"", "", "mcl_core:stick"},
			{tbl.wood, tbl.wood, tbl.wood},
			{"mcl_core:stick", "", "mcl_core:stick"}
		}
	})
	core.register_craft({
		output = node_name .. " 2",
		recipe = {
			{"mcl_core:stick", "", ""},
			{tbl.wood, tbl.wood, tbl.wood},
			{"mcl_core:stick", "", "mcl_core:stick"}
		}
	})
	if not mcl_decor.burntime_in_nodedef and (node_def._mcl_burntime and node_def._mcl_burntime ~= 0)
			and flammable ~= 0 then
		core.register_craft({
			type = "fuel",
			recipe = node_name,
			burntime = node_def._mcl_burntime,
		})
	end
	core.register_alias("mcl_decor:" .. name .. "_chair", node_name)
end

function mcl_decor.register_table(name, tbl)
	local node_name = "mcl_decor:table_" .. name
	local flammable = core.get_item_group(tbl.wood, "flammable")

	local wood_def = core.registered_nodes[tbl.wood]
	local tree_def = core.registered_nodes[tbl.tree]

	local planks_txt = wood_def.tiles[1]
	local planks_vert_txt = "(" .. planks_txt .. "^[transformR90)"
	local tree_side_txt = tree_def.tiles[3]
	if type(tree_side_txt) == "table" then
		tree_side_txt = tree_side_txt.name
		-- local anim = tree_side_txt.animation
		-- if anim then
		-- 	tree_side_txt = "(" .. tree_side_txt.name
		-- 		.. "^[sheet:1x2"
		-- 		.. ":0,0" .. ")"
		-- end
	end

	local legs_txt = tree_side_txt
	local legs_set = core.settings:get("mcl_decor_furniture_leg_style")
	if legs_set == "classic" then
		legs_txt = planks_txt
	elseif legs_set == "vertical" then
		legs_txt = planks_vert_txt
	end

	local node_def = table_merge(mcl_decor.tpl_table, {
		tiles = {
			planks_txt,
			planks_txt,
			planks_txt .. "^[lowpart:87.5:" .. legs_txt,
		},
		groups = table_merge(tpl_groups, {
			table = 1,
			flammable = flammable,
			fire_encouragement = core.get_item_group(tbl.wood, "fire_encouragement"),
			fire_flammability = core.get_item_group(tbl.wood, "fire_flammability"),

			-- hack to have lanterns (MCLA) and similar blocks placeable on top of tables shouldn't have
			-- any significant setbacks as top slabs aren't obtainable as regular items in-game;
			-- thus, they won't be part of any weird crafting recipes
			slab_top = 1,
		})
	}, tbl.node_def)
	if mcl_decor.burntime_in_nodedef and (not wood_def._mcl_burntime or wood_def._mcl_burntime == 0) then
		node_def._mcl_burntime = nil
	end

	core.register_node(node_name, node_def)
	core.register_craft({
		output = node_name .. " 2",
		recipe = {
			{tbl.wood, tbl.wood, tbl.wood},
			{"mcl_core:stick", "", "mcl_core:stick"},
			{"mcl_core:stick", "", "mcl_core:stick"}
		}
	})
	if not mcl_decor.burntime_in_nodedef and (node_def._mcl_burntime and node_def._mcl_burntime ~= 0)
			and flammable ~= 0 then
		core.register_craft({
			type = "fuel",
			recipe = node_name,
			burntime = node_def._mcl_burntime,
		})
	end
	-- VL-only: <https://git.minetest.land/VoxeLibre/VoxeLibre/commit/257e5f993b075ce252804eb100155d6099ce146b>
	if core.global_exists("mcl_lanterns") and mcl_lanterns.add_allowed_non_solid_nodes_floor then
		mcl_lanterns.add_allowed_non_solid_nodes_floor(node_name)
	end
	core.register_alias("mcl_decor:" .. name .. "_table", node_name)
end

function mcl_decor.register_chair_and_table(name, desc, desc2, material, tiles, flammable)
	core.log("warning",
		"mcl_decor.register_chair_and_table is deprecated, " ..
		"use mcl_decor.register_chair and mcl_decor.register_table instead"
	)

	local groups = {}
	local burntime = nil
	if flammable == false then
		groups.fire_encouragement = 0
		groups.fire_flammability = 0
		burntime = 0
	end

	mcl_decor.register_chair(name, {
		node_def = {
			description = desc,
			tiles = {tiles},
			groups = table_merge(tpl_groups, groups, {chair = 1}),
			_mcl_burntime = burntime,
		},
		wood = material,
	})

	mcl_decor.register_table(name, {
		node_def = {
			description = desc2,
			tiles = {tiles},
			groups = table_merge(tpl_groups, groups, {table = 1, slab_top = 1}),
			_mcl_burntime = burntime,
		},
		wood = material,
	})
end
