-- mcl_decor/src/wooden/slab_tables.lua

local table_merge = table.merge or function(t, ...)
	local t2 = table.copy(t)
	return table.update(t2, ...)
end

mcl_decor.tpl_slab_table = {
	drawtype = "nodebox",
	node_box = {
		type = "fixed",
		fixed = {
			{-0.125, -0.5, -0.125, 0.125, 0, 0.125},
			{-0.5, 0, -0.5, 0.5, 0.5, 0.5},
		},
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
	deco_block = 1, slab_table = 1
}

local function old_register_slab_table(name, desc, material, tiles, flammable)
	core.log("warning", "Deprecated usage of mcl_decor.register_slab_table; using a legacy wrapper.")

	local group
	if flammable == nil then
		group = {handy=1, axey=1, attached_node=1, material_wood=1, deco_block=1, slab_table=1, flammable=-1}
	else
		group = {handy=1, axey=1, attached_node=1, material_wood=1, deco_block=1, slab_table=1}
	end

	mcl_decor.register_slab_table(name, {
		node_def = {
			description = desc,
			tiles = {tiles},
			groups = group,
		},
		wood = material,
	})
end

function mcl_decor.register_slab_table(name, tbl_or_desc, _material, _tiles, _flammable)
	if type(tbl_or_desc) == "string" or _material then -- old API usage
		return old_register_slab_table(name, tbl_or_desc, _material, _tiles, _flammable)
	end
	local tbl = tbl_or_desc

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

	local node_name = "mcl_decor:slab_table_" .. name
	local flammable = core.get_item_group(tbl.wood, "flammable")
	local node_def = table_merge(mcl_decor.tpl_slab_table, {
		tiles = {
			planks_txt,
			planks_txt,
			planks_txt .. "^[lowpart:50:" .. legs_txt,
		},
		groups = table_merge(tpl_groups, {
			flammable = flammable,
			fire_encouragement = core.get_item_group(tbl.wood, "fire_encouragement"),
			fire_flammability = core.get_item_group(tbl.wood, "fire_flammability"),
			slab_top = 1, -- for obv reasons, also see chairs_tables.lua
		})
	}, tbl.node_def)
	if mcl_decor.burntime_in_nodedef and (not wood_def._mcl_burntime or wood_def._mcl_burntime == 0) then
		node_def._mcl_burntime = nil
	end

	core.register_node(node_name, node_def)
	core.register_craft({
		output = node_name .. " 3",
		recipe = {
			{tbl.wood, tbl.wood, tbl.wood},
			{"", "mcl_core:stick", ""}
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
	core.register_alias("mcl_decor:" .. name .. "_stable", node_name)
end
