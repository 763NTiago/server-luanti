-- mcl_decor/src/paths.lua

local S = ...

local table_merge = table.merge or function(t, ...)
	local t2 = table.copy(t)
	return table.update(t2, ...)
end

local DIGTIME_GROUPS = {"pickaxey", "axey", "shovely", "swordy", "shearsy", "handy"}

mcl_decor.tpl_path = {
	-- description = desc,
	-- tiles = ndef.tiles,
	-- wield_image = texture,
	-- inventory_image = texture,
	drawtype = "nodebox",
	paramtype = "light",
	sunlight_propagates = true,
	buildable_to = true,
	walkable = true,
	node_box = {
		type = "fixed",
		fixed = {
			{-0.4375, -0.5, -0.4375, -0.125, -0.4375, -0.125},
			{-0.125, -0.5, -0.0625, 0.0625, -0.4375, 0.125},
			{-0.3125, -0.5, 0.1875, -0.0625, -0.4375, 0.4375},
			{0.0625, -0.5, -0.375, 0.25, -0.4375, -0.1875},
			{0.125, -0.5, 0.125, 0.375, -0.4375, 0.375},
			{0.25, -0.5, -0.125, 0.375, -0.4375, 0},
			{-0.4375, -0.5, 0, -0.3125, -0.4375, 0.125},
		}
	},
	selection_box = {
		type = "fixed",
		fixed = {
			{-0.5, -0.5, -0.5, 0.5, -0.4375, 0.5},
		}
	},
	collision_box = {
		type = "fixed",
		fixed = {
			{-0.5, -0.5, -0.5, 0.5, -0.4375, 0.5},
		}
	},
	_mcl_blast_resistance = 0.3,
	_mcl_hardness = 0.3,
	-- sounds = sounds
}

local tpl_groups = {handy = 1, attached_node = 1, dig_by_piston = 1, deco_block = 1, path = 1}

local function old_register_path(name, desc, material, tiles, sgroup, sounds)
	core.log("warning", "Deprecated usage of mcl_decor.register_path; using a legacy wrapper.")

	mcl_decor.register_path(name, {
		node_def = {
			description = desc,
			tiles = {tiles},
			groups = table_merge(tpl_groups, {[sgroup] = 1}),
			sounds = sounds,
		},
		material = material,
	})
end

-- API
function mcl_decor.register_path(name, tbl_or_desc, _material, _tiles, _sgroup, _sounds)
	if type(tbl_or_desc) == "string" or _material then -- old API usage
		return old_register_path(name, tbl_or_desc, _material, _tiles, _sgroup, _sounds)
	end
	local tbl = tbl_or_desc

	local node_name = "mcl_decor:path_" .. name

	local material_def = core.registered_nodes[tbl.material]
	local texture = material_def.tiles[1]
	if type(texture) == "table" then
		texture = texture.name
	end
	local inventory_image = "mcl_decor_path_alpha.png^" .. texture .. "^" ..
				"mcl_decor_path_alpha.png^[makealpha:255,126,126"
	local dig_groups = {}
	for _, dig_group in ipairs(DIGTIME_GROUPS) do
		local rating = material_def.groups[dig_group]
		if rating and rating ~= 0 then
			dig_groups[dig_group] = rating
			break
		end
	end

	local node_def = table_merge(mcl_decor.tpl_path, {
		groups = table_merge(tpl_groups, dig_groups),
		tiles = material_def.tiles,
		inventory_image = inventory_image,
		wield_image = inventory_image,
		sounds = material_def.sounds,
	}, tbl.node_def)

	core.register_node(node_name, node_def)

	core.register_craft({
		output = node_name .. " 16",
		recipe = {
			{tbl.material, "", tbl.material},
			{"", tbl.material, ""},
			{tbl.material, "", tbl.material}
		}
	})

	core.register_alias("mcl_decor:" .. name .. "_path", node_name)
end

-- REGISTER
mcl_decor.register_path("gravel", {
	node_def = {
		description = S("Gravel Path"),
	},
	material = "mcl_core:gravel",
})

mcl_decor.register_path("cobble", {
	node_def = {
		description = S("Cobblestone Path"),
	},
	material = "mcl_core:cobble",
})

mcl_decor.register_path("stone", {
	node_def = {
		description = S("Stone Path"),
	},
	material = "mcl_core:stone",
})

mcl_decor.register_path("granite", {
	node_def = {
		description = S("Granite Path"),
	},
	material = "mcl_core:granite",
})

mcl_decor.register_path("andesite", {
	node_def = {
		description = S("Andesite Path"),
	},
	material = "mcl_core:andesite",
})

mcl_decor.register_path("diorite", {
	node_def = {
		description = S("Diorite Path"),
	},
	material = "mcl_core:diorite",
})

mcl_decor.register_path("netherrack", {
	node_def = {
		description = S("Netherrack Path"),
	},
	material = "mcl_nether:netherrack",
})

mcl_decor.register_path("deepslate", {
	node_def = {
		description = S("Deepslate Path"),
	},
	material = "mcl_deepslate:deepslate",
})

mcl_decor.register_path("deepslate_cobbled", {
	node_def = {
		description = S("Cobbled Deepslate Path"),
	},
	material = "mcl_deepslate:deepslate_cobbled",
})

mcl_decor.register_path("tuff", {
	node_def = {
		description = S("Tuff Path"),
	},
	material = "mcl_deepslate:tuff",
})
