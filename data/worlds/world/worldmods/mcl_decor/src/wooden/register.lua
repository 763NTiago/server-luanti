-- mcl_decor/src/wooden/register.lua

local S = ...

local woods = {}

if core.get_modpath("mcl_trees") then -- Mineclonia
	local function readable_name(str)
		str = str:gsub("_", " ")
		return (str:gsub("^%l", string.upper))
	end
	for name, def in pairs(mcl_trees.woods) do
		local rname = def.readable_name or readable_name(name)
		local wood = "mcl_trees:wood_"..name
		local tree = "mcl_trees:tree_"..name
		if core.registered_nodes[wood] and core.registered_nodes[tree] then
			woods[name] = {
				desc_chair = S(rname .. " Chair"),
				desc_table = S(rname .. " Table"),
				desc_slab_table = S(rname .. " Slab Table"),
				wood = wood,
				tree = tree,
			}
		end
	end
else -- VoxeLibre
	woods["wooden"] = {
		desc_chair = S("Oak Chair"),
		desc_table = S("Oak Table"),
		desc_slab_table = S("Oak Slab Table"),
		wood = "mcl_core:wood",
		tree = "mcl_core:tree"
	}
	woods["dark_oak"] = {
		desc_chair = S("Dark Oak Chair"),
		desc_table = S("Dark Oak Table"),
		desc_slab_table = S("Dark Oak Slab Table"),
		wood = "mcl_core:darkwood",
		tree = "mcl_core:darktree",
	}
	woods["jungle"] = {
		desc_chair = S("Jungle Chair"),
		desc_table = S("Jungle Table"),
		desc_slab_table = S("Jungle Slab Table"),
		wood = "mcl_core:junglewood",
		tree = "mcl_core:jungletree",
	}
	woods["spruce"] = {
		desc_chair = S("Spruce Chair"),
		desc_table = S("Spruce Table"),
		desc_slab_table = S("Spruce Slab Table"),
		wood = "mcl_core:sprucewood",
		tree = "mcl_core:sprucetree",
	}
	woods["acacia"] = {
		desc_chair = S("Acacia Chair"),
		desc_table = S("Acacia Table"),
		desc_slab_table = S("Acacia Slab Table"),
		wood = "mcl_core:acaciawood",
		tree = "mcl_core:acaciatree",
	}
	woods["birch"] = {
		desc_chair = S("Birch Chair"),
		desc_table = S("Birch Table"),
		desc_slab_table = S("Birch Slab Table"),
		wood = "mcl_core:birchwood",
		tree = "mcl_core:birchtree",
	}
	woods["mangrove"] = {
		desc_chair = S("Mangrove Chair"),
		desc_table = S("Mangrove Table"),
		desc_slab_table = S("Mangrove Slab Table"),
		wood = "mcl_mangrove:mangrove_wood",
		tree = "mcl_mangrove:mangrove_tree"
	}
	woods["cherry"] = {
		desc_chair = S("Cherry Chair"),
		desc_table = S("Cherry Table"),
		desc_slab_table = S("Cherry Slab Table"),
		wood = "mcl_cherry_blossom:cherrywood",
		tree = "mcl_cherry_blossom:cherrytree",
	}
	woods["bamboo"] = {
		desc_chair = S("Bamboo Chair"),
		desc_table = S("Bamboo Table"),
		desc_slab_table = S("Bamboo Slab Table"),
		wood = "mcl_bamboo:bamboo_plank",
		tree = "mcl_bamboo:bamboo_block",
	}
	woods["crimson"] = {
		desc_chair = S("Crimson Chair"),
		desc_table = S("Crimson Table"),
		desc_slab_table = S("Crimson Slab Table"),
		wood = "mcl_crimson:crimson_hyphae_wood",
		tree = "mcl_crimson:crimson_hyphae",
	}
	woods["warped"] = {
		desc_chair = S("Warped Chair"),
		desc_table = S("Warped Table"),
		desc_slab_table = S("Warped Slab Table"),
		wood = "mcl_crimson:warped_hyphae_wood",
		tree = "mcl_crimson:warped_hyphae"
	}
end
-- For automated scripts (Mineclonia):
-- S("Pale Oak Chair"), S("Pale Oak Table"), S("Pale Oak Slab Table")

for name, tbl in pairs(woods) do
	for _, kind in ipairs{"chair", "table", "slab_table"} do
		mcl_decor["register_" .. kind](name, {
			node_def = {
				description = tbl["desc_" .. kind],
			},
			wood = tbl.wood,
			tree = tbl.tree,
		})
	end
end
