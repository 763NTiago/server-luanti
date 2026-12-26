# `mcl_tnt_sticks` API

This document describes the API of `mcl_tnt_sticks`.

## Tables

* `mcl_tnt_sticks.registered_sticks`: TNT stick definitions, indexed by name
  without the modname.
* `mcl_tnt_sticks.tpl_item_def`: Item definition template for a TNT stick.
* `mcl_tnt_sticks.tpl_entity_def`: Entity definition template for a TNT stick.


## Functions

* `mcl_tnt_sticks.register_stick(name, def)`: Registers a new TNT stick,
  including an item, an entity, and a crafting recipe. `name` should not contain
  the modname; `def` is a TNT stick definition table.
* `mcl_tnt_sticks.get_on_step_function(def)`: Generates an `on_step` callback to
  be included in a TNT stick entity definition. `def` is a TNT stick definition
  table. Used automatically in `mcl_tnt_sticks.register_stick`; can be overriden
  by providing your own `on_step` callback in `def.entity_def`.
* `mcl_tnt_sticks.get_throw_function(name, [cooldown])`: Generates an `on_place`
  / `on_secondary_use` callback to be included in a TNT stick item definition.
  `name` should not contain the modname; `cooldown` refers to `def.cooldown`
  (see below).
* `mcl_tnt_sticks.generate_tt_help(help_string, [range])`: Returns a newly
  concatenated tooltip string to be included in a TNT stick definition table as
  `def.item_def._tt_help`. `help_string` should be a note explaining what this
  TNT stick does; `range` refers to `def.range` (see below).


## TNT stick definition table

Every field is technically optional. See `init.lua` for examples.

```lua
{
	item_name = "...", -- defaults to `"mcl_tnt_sticks:" .. name`
	entity_name = "...", -- defaults to `def.item_name .. "_entity"`
	item_def = {
		description = "My TNT Stick",
		-- ... any other Luanti item definition table fields
		-- NOTES:
		-- * applied on top of `mcl_tnt_sticks.tpl_item_def`
		-- * `inventory_image` defaults to `"mcl_tnt_sticks_" .. name .. ".png"`
		-- * `on_place` and `on_secondary_use` both default to
		--   `mcl_throwing.get_player_throw_function(def.entity_name)`
	},
	entity_def = {
		on_step = function(self, dtime) end,
		-- ... any other Luanti entity definition table fields
		-- NOTES:
		-- * applied on top of `mcl_tnt_sticks.tpl_entity_def`
		-- * `textures` defaults to `{"mcl_tnt_sticks_" .. name .. ".png"}`
		-- * `on_step` defaults to `mcl_tnt_sticks.get_on_step_function(def)`
	},

	param = {
		fire = true
		-- ... any other explosion parameters to be passed as `param` table to
		-- `mcl_explosions.explode(pos, range, param, obj)`
	},

	range = 5,
	-- defaults to 3. the explosion `range` parameter to be passed to
	-- `mcl_explosions.explode(pos, range, param, obj)`

	сraft_item = "...",
	-- itemstring of the item that will be used to craft the new TNT stick in
	-- combination with "mcl_tnt_sticks:tnt_stick" (shapeless recipe).
	-- no recipe is generated if nil

	timed = false,
	-- defaults to `false`. dictates whether the new TNT stick will stick to
	-- surfaces and explode after 4 seconds. ignored if `def.entity_def.on_step`
	-- is provided; otherwise, used by `mcl_tnt_sticks.get_on_step_function`.

	velocity = 22,
	-- defaults to 24. the `velocity` parameter to be passed to
	-- `mcl_throwing.register_throwable_object(item, entity, velocity)`

	cooldown = 5,
	-- defaults to 3. cooldown timer duration in seconds before a player can throw
	-- the TNT stick again
}
```
