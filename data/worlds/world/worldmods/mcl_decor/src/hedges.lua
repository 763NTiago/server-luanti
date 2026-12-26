-- mcl_decor/src/hedges.lua

local S = ...

local table_merge = table.merge or function(t, ...)
	local t2 = table.copy(t)
	return table.update(t2, ...)
end

mcl_decor.tpl_hedge = {
	use_texture_alpha = "clip",
	drawtype = "nodebox",
	paramtype = "light",
	is_ground_content = false,
	sunlight_propagates = true,
	connects_to = {"group:hedge", "group:leaves"},
	node_box = {
		type = "connected",
		fixed = {-4/16, -8/16, -4/16, 4/16, 8/16, 4/16},
		connect_front = {-3/16, -8/16, -8/16, 3/16, 8/16, -4/16},
		connect_back = {-3/16, -8/16, 4/16, 3/16, 8/16, 8/16},
		connect_right = {4/16, -8/16, -3/16, 8/16, 8/16, 3/16},
		connect_left = {-8/16, -8/16, -3/16, -4/16, 8/16, 3/16},
	},
	collision_box = {
		type = "fixed",
		fixed = {-4/16, -8/16, -4/16, 4/16, 16/16, 4/16}
	},
	sounds = mcl_sounds.node_sound_leaves_defaults(),
	_mcl_blast_resistance = 1,
	_mcl_hardness = 1,
}

if mcl_core.get_foliage_block_type then -- VoxeLibre
	mcl_decor.tpl_hedge.on_construct = function(pos)
		local node = core.get_node(pos)
		local new_node = mcl_core.get_foliage_block_type(pos)
		if new_node.param2 ~= node.param2 then
			core.swap_node(pos, new_node)
		end
	end
elseif mcl_util.get_pos_p2 then -- Mineclonia
	-- <https://codeberg.org/mineclonia/mineclonia/src/commit/c3e52fb02338bf2c7132dc6bfa57a1f2ff1bc4f7/mods/ITEMS/mcl_trees/api.lua#L148-L159>
	mcl_decor.tpl_hedge.after_place_node = function(pos)
		local node = core.get_node(pos)
		local palette_index = 0
		if core.get_item_group(node.name, "biomecolor") ~= 0 then
			palette_index = mcl_util.get_pos_p2(pos, true)
		end

		node.param2 = 32 + palette_index
		core.swap_node(pos, node)
	end
end

local tpl_groups = {handy = 1, axey = 1, hedge = 1, deco_block = 1, foliage_palette = 1}

local function old_register_hedge(name, desc, material, tiles, color, paramtype2, palette, foliage_palette)
	core.log("warning", "Deprecated usage of mcl_decor.register_hedge; using a legacy wrapper.")

	local node_def = {
		description = desc,
		tiles = {tiles},
		color = color,
		paramtype2 = paramtype2,
		palette = palette,
		groups = table_merge(tpl_groups, {foliage_palette = foliage_palette})
	}
	mcl_decor.register_hedge(name, {
		node_def = node_def,
		leaves = material,
	})
end

-- API
function mcl_decor.register_hedge(name, tbl_or_desc, _material, _tiles, _color, _paramtype2, _palette, _foliage_palette)
	if type(tbl_or_desc) == "string" or _material then -- old API usage
		return old_register_hedge(
			name, tbl_or_desc, _material, _tiles, _color,
			_paramtype2, _palette, _foliage_palette
		)
	end
	local tbl = tbl_or_desc
	local node_name = "mcl_decor:hedge_" .. name
	local leaves_def = core.registered_nodes[tbl.leaves]

	local flammable = leaves_def.groups.foliage_palette
	local burntime
	if flammable and flammable ~= 0 then
		burntime = 5
	end

	local node_def = table_merge(mcl_decor.tpl_hedge, {
		tiles = leaves_def.tiles,
		color = leaves_def.color,
		paramtype2 = leaves_def.paramtype2,
		palette = leaves_def.palette,
		groups = table_merge(tpl_groups, {
			flammable = flammable,
			biomecolor = leaves_def.groups.biomecolor,
			foliage_palette = leaves_def.groups.foliage_palette,
			fire_encouragement = leaves_def.groups.fire_encouragement,
			fire_flammability = leaves_def.groups.fire_flammability,
		}),
		_mcl_burntime = burntime,
	}, tbl.node_def)
	core.register_node(node_name, node_def)

	core.register_craft({
		output = node_name .. " 6",
		recipe = {
			{tbl.leaves, "mcl_core:stick", tbl.leaves},
			{tbl.leaves, "mcl_core:stick", tbl.leaves},
		}
	})
	if not mcl_decor.burntime_in_nodedef and node_def._mcl_burntime and node_def._mcl_burntime ~= 0 then
		core.register_craft({
			type = "fuel",
			recipe = node_name,
			burntime = 5,
		})
	end
	core.register_alias("mcl_decor:" .. name .. "_hedge", node_name)
end

local function readable_name(str)
	str = str:gsub("_", " ")
	return (str:gsub("^%l", string.upper))
end

local leaves = {
	["oak"] = {
		desc = S("Oak Hedge"),
		material = "mcl_core:leaves",
	},
	["dark"] = {
		desc = S("Dark Oak Hedge"),
		material = "mcl_core:darkleaves",
	},
	["jungle"] = {
		desc = S("Jungle Hedge"),
		material = "mcl_core:jungleleaves",
	},
	["acacia"] = {
		desc = S("Acacia Hedge"),
		material = "mcl_core:acacialeaves",
	},
	["spruce"] = {
		desc = S("Spruce Hedge"),
		material = "mcl_core:spruceleaves",
	},
	["birch"] = {
		desc = S("Birch Hedge"),
		material = "mcl_core:birchleaves",
	},
	["mangrove"] = {
		desc = S("Mangrove Hedge"),
		material = "mcl_mangrove:mangroveleaves",
	},
	["cherry"] = {
		desc = S("Cherry Hedge"),
		material = "mcl_cherry_blossom:cherryleaves",
	},
}

local leaves_lush_caves = {
	["azalea"] = {
		desc = S("Azalea Hedge"),
		material = "mcl_lush_caves:azalea_leaves",
	},
	["azalea_flowering"] = {
		desc = S("Flowering Azalea Hedge"),
		material = "mcl_lush_caves:azalea_leaves_flowering",
	},
}

local function register_bulk(tables)
	for name, tbl in pairs(tables) do
		mcl_decor.register_hedge(name, {
			node_def = {
				description = tbl.desc,
			},
			leaves = tbl.material
		})
	end
end

if core.get_modpath("mcl_trees") then
	-- mineclonia, use mcl_trees api
	for name, tbl in pairs(mcl_trees.woods) do
		local rname = tbl.readable_name or readable_name(name)
		local material = "mcl_trees:leaves_"..name
		local ldef = core.registered_nodes[material]
		if ldef then
			mcl_decor.register_hedge(name, {
				node_def = {
					description = S(rname.." Hedge"),
				},
				leaves = material,
			})
		end
	end
	-- For automated scripts:
	-- S("Pale Oak Hedge")
else
	register_bulk(leaves)
end

if core.get_modpath("mcl_lush_caves") then -- lush caves support
	register_bulk(leaves_lush_caves)
end
