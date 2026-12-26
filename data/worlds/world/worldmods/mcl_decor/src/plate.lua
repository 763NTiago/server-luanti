-- mcl_decor/src/plate.lua

local S = ...

local I = core.get_translator("mcl_itemframes")

mcl_itemframes.register_itemframe("plate", {
	node = {
		description = S("Plate"),
		_tt_help = I("Can hold an item"),
		_doc_items_longdesc = S("Plates are decorative blocks on which items can be placed."),
		_doc_items_usagehelp = S("Just place any item on the plate. Use the plate again to retrieve the item."),
		tiles = {"mcl_decor_plate_background.png"},
		inventory_image = "mcl_decor_plate.png",
		wield_image = "mcl_decor_plate.png",
		sounds = mcl_sounds.node_sound_glass_defaults(),
		after_place_node = function(pos)
			local node = core.get_node(pos)
			if node.param2 ~= 1 then
				-- only allow plates to be placed down on horizontal surfaces
				core.remove_node(pos)
				return true
			end
		end,
	},
})

core.register_craft({
	output = "mcl_itemframes:plate",
	recipe = {
		{"", "mcl_nether:quartz", ""},
		{"mcl_nether:quartz", "mcl_nether:quartz", "mcl_nether:quartz"},
		{"", "mcl_nether:quartz", ""},
	}
})
