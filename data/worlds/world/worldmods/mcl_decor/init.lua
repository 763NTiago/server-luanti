-- mcl_decor/init.lua

mcl_decor = {}

local S = core.get_translator("mcl_decor")
local modpath = core.get_modpath("mcl_decor")

-- detect if MCLA's `def._mcl_burntime` is available (i.e. detected by _mcl_autogroup)
mcl_decor.burntime_in_nodedef = false
do
	-- normally, this would just be smth like checking for "mcl_burntime" as a modname.
	-- unfortunately, it wasn't separated into its own module...
	local path = core.get_modpath("_mcl_autogroup")
	local f = assert(io.open(path .. DIR_DELIM .. "init.lua", "r"))
	local code = f:read("*a")
	if code:find("_mcl_burntime") then
		mcl_decor.burntime_in_nodedef = true
	end
end

-- improvized module loading system
-- * `files` = sequence of filenames without the .lua extension
-- * `basedir` = directories between modpath and the filenames, in sequence
-- * `...` = variables to share with the modules
local function include(files, basedir, ...)
	for _, basename in ipairs(files) do
		loadfile(table.concat({
			modpath,
			table.concat(basedir, DIR_DELIM),
			basename .. ".lua"
		}, DIR_DELIM))(...)
	end
end

local modules = {
	"wooden" .. DIR_DELIM .. "init",
	"colored" .. DIR_DELIM .. "init",
	"paths",
	"hedges",
	"oven",
	"checkerboard",
	"table_lamp",
	"counter",
	"doorbell",
	"fridge",
	"plate",
	"compat",
}

include(modules, {"src"}, S, include)
