-- mcl_decor/src/colored/init.lua

local S, include = ...

local colors = {
	white = {
		wooltile = "wool_white",
		armchair_desc = S("White Armchair"),
		curtains_desc = S("White Curtains"),
		planks_desc = S("White Planks"),
		fence_desc = S("White Fence"),
		fence_gate_desc = S("White Fence Gate"),
		dye = "white",
		colorgroup = "unicolor_white",
		hexcolor = "#fafafa",
	},
	grey = {
		wooltile = "wool_dark_grey",
		armchair_desc = S("Grey Armchair"),
		curtains_desc = S("Grey Curtains"),
		planks_desc = S("Grey Planks"),
		fence_desc = S("Grey Fence"),
		fence_gate_desc = S("Grey Fence Gate"),
		dye = "dark_grey",
		colorgroup = "unicolor_darkgrey",
		hexcolor = "#504943"
	},
	silver = {
		wooltile = "wool_grey",
		armchair_desc = S("Light Grey Armchair"),
		curtains_desc = S("Light Grey Curtains"),
		planks_desc = S("Light Grey Planks"),
		fence_desc = S("Light Grey Fence"),
		fence_gate_desc = S("Light Grey Fence Gate"),
		dye = "grey",
		colorgroup = "unicolor_grey",
		hexcolor = "#8c88a2"
	},
	black = {
		wooltile = "wool_black",
		armchair_desc = S("Black Armchair"),
		curtains_desc = S("Black Curtains"),
		planks_desc = S("Black Planks"),
		fence_desc = S("Black Fence"),
		fence_gate_desc = S("Black Fence Gate"),
		dye = "black",
		colorgroup = "unicolor_black",
		hexcolor = "#3c3d31"
	},
	red = {
		wooltile = "wool_red",
		armchair_desc = S("Red Armchair"),
		curtains_desc = S("Red Curtains"),
		planks_desc = S("Red Planks"),
		fence_desc = S("Red Fence"),
		fence_gate_desc = S("Red Fence Gate"),
		dye = "red",
		colorgroup = "unicolor_red",
		hexcolor = "#a43c2d"
	},
	yellow = {
		wooltile = "wool_yellow",
		armchair_desc = S("Yellow Armchair"),
		curtains_desc = S("Yellow Curtains"),
		planks_desc = S("Yellow Planks"),
		fence_desc = S("Yellow Fence"),
		fence_gate_desc = S("Yellow Fence Gate"),
		dye = "yellow",
		colorgroup = "unicolor_yellow",
		hexcolor = "#efc53d"
	},
	green = {
		wooltile = "wool_dark_green",
		armchair_desc = S("Green Armchair"),
		curtains_desc = S("Green Curtains"),
		planks_desc = S("Green Planks"),
		fence_desc = S("Green Fence"),
		fence_gate_desc = S("Green Fence Gate"),
		dye = "dark_green",
		colorgroup = "unicolor_dark_green",
		hexcolor = "#49691f"
	},
	cyan = {
		wooltile = "wool_cyan",
		armchair_desc = S("Cyan Armchair"),
		curtains_desc = S("Cyan Curtains"),
		planks_desc = S("Cyan Planks"),
		fence_desc = S("Cyan Fence"),
		fence_gate_desc = S("Cyan Fence Gate"),
		dye = "cyan",
		colorgroup = "unicolor_cyan",
		hexcolor = "#217986"
	},
	blue = {
		wooltile = "wool_blue",
		armchair_desc = S("Blue Armchair"),
		curtains_desc = S("Blue Curtains"),
		planks_desc = S("Blue Planks"),
		fence_desc = S("Blue Fence"),
		fence_gate_desc = S("Blue Fence Gate"),
		dye = "blue",
		colorgroup = "unicolor_blue",
		hexcolor = "#4e4a92"
	},
	magenta = {
		wooltile = "wool_magenta",
		armchair_desc = S("Magenta Armchair"),
		curtains_desc = S("Magenta Curtains"),
		planks_desc = S("Magenta Planks"),
		fence_desc = S("Magenta Fence"),
		fence_gate_desc = S("Magenta Fence Gate"),
		dye = "magenta",
		colorgroup = "unicolor_red_violet",
		hexcolor = "#b2589f"
	},
	orange = {
		wooltile = "wool_orange",
		armchair_desc = S("Orange Armchair"),
		curtains_desc = S("Orange Curtains"),
		planks_desc = S("Orange Planks"),
		fence_desc = S("Orange Fence"),
		fence_gate_desc = S("Orange Fence Gate"),
		dye = "orange",
		colorgroup = "unicolor_orange",
		hexcolor = "#e77c25"
	},
	purple = {
		wooltile = "wool_violet",
		armchair_desc = S("Purple Armchair"),
		curtains_desc = S("Purple Curtains"),
		planks_desc = S("Purple Planks"),
		fence_desc = S("Purple Fence"),
		fence_gate_desc = S("Purple Fence Gate"),
		dye = "violet",
		colorgroup = "unicolor_violet",
		hexcolor = "#8b419f"
	},
	brown = {
		wooltile = "wool_brown",
		armchair_desc = S("Brown Armchair"),
		curtains_desc = S("Brown Curtains"),
		planks_desc = S("Brown Planks"),
		fence_desc = S("Brown Fence"),
		fence_gate_desc = S("Brown Fence Gate"),
		dye = "brown",
		colorgroup = "unicolor_dark_orange",
		hexcolor = "#6f583c"
	},
	pink = {
		wooltile = "wool_pink",
		armchair_desc = S("Pink Armchair"),
		curtains_desc = S("Pink Curtains"),
		planks_desc = S("Pink Planks"),
		fence_desc = S("Pink Fence"),
		fence_gate_desc = S("Pink Fence Gate"),
		dye = "pink",
		colorgroup = "unicolor_light_red",
		hexcolor = "#e88c9b"
	},
	lime = {
		wooltile = "mcl_wool_lime",
		armchair_desc = S("Lime Armchair"),
		curtains_desc = S("Lime Curtains"),
		planks_desc = S("Lime Planks"),
		fence_desc = S("Lime Fence"),
		fence_gate_desc = S("Lime Fence Gate"),
		dye = "green",
		colorgroup = "unicolor_green",
		hexcolor = "#67ae2e"
	},
	light_blue = {
		wooltile = "mcl_wool_light_blue",
		armchair_desc =  S("Light Blue Armchair"),
		curtains_desc =  S("Light Blue Curtains"),
		planks_desc =  S("Light Blue Planks"),
		fence_desc = S("Light Blue Fence"),
		fence_gate_desc = S("Light Blue Fence Gate"),
		dye =  "lightblue",
		colorgroup = "unicolor_light_blue",
		hexcolor = "#4495c6",
	},
}

local files = {
	"armchairs",
	"curtains",
	"dyed_wood",
}

for color, tbl in pairs(colors) do
	include(files, {"src", "colored"}, color, tbl, S)
end
