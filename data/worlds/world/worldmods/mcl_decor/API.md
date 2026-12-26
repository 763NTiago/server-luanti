# `mcl_decor` API

This document describes the APIs exposed by the Mineclonia Furniture &
Decorations mod under the namespace of `mcl_decor`.

Certain basic knowledge of [the Luanti modding API](https://api.luanti.org/) is
assumed. If you're new to modding Mineclonia or VoxeLibre, you should check out
their respective API references ([link for Mineclonia](https://codeberg.org/mineclonia/mineclonia/src/branch/main/API.md),
[link for VoxeLibre](https://git.minetest.land/VoxeLibre/VoxeLibre/src/branch/master/API.md)).

If you're looking to utilize the sitting/laying down capabilities, those are
added by `mcl_cozy` (built into VoxeLibre, and distributed separately as
[Mineclonia Get Comfortable](https://codeberg.org/rudzik8/mcl_cozy) for
Mineclonia); see its APIs for details.


## Furniture

**Source code:** [`src/wooden`](https://codeberg.org/rudzik8/mcl_decor/src/branch/master/src/wooden)

Wood-carved furniture is registered automatically in Mineclonia if your wood
kind has been registered with `mcl_trees`, or at least it should, which
means you don't have to use these.

**Functions:**

* `mcl_decor.register_chair(name, furniture_def)`\
  Registers a new chair as `"mcl_decor:chair_" .. name`. See below subsection
  for the Furniture Definition (`furniture_def`) syntax.
* `mcl_decor.register_table(name, furniture_def)`\
  Registers a new regular table as `"mcl_decor:table_" .. name`.
* `mcl_decor.register_slab_table(name, furniture_def)`\
  Registers a new slab table as `"mcl_decor:slab_table_" .. name`.
* `mcl_decor.register_chair_and_table(name, desc, desc2, material, tiles, [is_flammable])`\
  **DEPRECATED:** Registered a new chair & regular table pair. Use the new
  separate `register_chair` and `register_table` functions instead.
  * `desc` stood for the chair's readable name, `desc2` stood for table's one.
* `mcl_decor.register_slab_table(name, desc, material, tiles, [is_flammable])`\
  **DEPRECATED:** Registered a new slab table. Use the new syntax instead.

**Tables:**

* `mcl_decor.tpl_chair`\
  Template Node Definition table for chairs. Use as a base when the available
  registration helpers are insufficient.
* `mcl_decor.tpl_table`\
  Template Node Definition table for regular tables.
* `mcl_decor.tpl_slab_table`\
  Template Node Definition table for slab tables.

### Furniture Definition

```lua
{
	-- Node Definition overrides for the registered furniture
	node_def = {
		description = S("Larch Chair"), -- or Table, or Slab Table
		-- ... every other field is supported too, obviously
	},

	-- Itemstring of the node representing the wood planks out of the
	-- material (wood kind) that the registration is made for. Used for
	-- flammability, burntime and texture extraction, as well as the
	-- crafting recipe.
	wood = "mcl_larch:wood_larch",

	-- Same as above for `wood`, but with the tree log node. Used purely for
	-- texture extraction.
	tree = "mcl_larch:tree_larch",
}
```


## Hedges

**Source code:** [`src/hedges.lua`](https://codeberg.org/rudzik8/mcl_decor/src/branch/master/src/hedges.lua)

Same as with wood-carved furniture, an `mcl_trees`-based hook will register the
hedges automatically in Mineclonia.

**Functions:**

* `mcl_decor.register_hedge(name, hedge_def)`\
  Registers a new hedge as `"mcl_decor:hedge_" .. name`. See below subsection
  for the Hedge Definition (`hedge_def`).
* `mcl_decor.register_hedge(name, desc, material, tiles, color, paramtype2, palette, foliage_palette)`\
  **DEPRECATED:** Registered a new hedge. Use the new syntax instead.

**Tables:**

* `mcl_decor.tpl_hedge`\
  Template Node Definition table for hedges. Use as a base when the available
  registration helpers are insufficient.

### Hedge Definition

```lua
{
	-- Node Definition overrides for the new hedge
	node_def = {
		description = S("Larch Hedge"),
		-- ... every other field is supported too, obviously
	},

	-- Itemstring of the node representing the leaves of the material
	-- (wood kind) that the registration is made for. Used for basic
	-- property and texture extraction, as well as the crafting recipe.
	leaves = "mcl_larch:leaves_larch",
}
```


## Paths

**Source code:** [`src/paths.lua`](https://codeberg.org/rudzik8/mcl_decor/src/branch/master/src/paths.lua)

**Functions:**

* `mcl_decor.register_path(name, path_def)`\
  Registers a new path as `"mcl_decor:path_" .. name`. See below subsection for
  the Path Definition (`path_def`).
* `mcl_decor.register_path(name, desc, material, tiles, sgroup, sounds)`\
  **DEPRECATED:** Registered a new path. Use the new syntax instead.
  * `sgroup` stood for the name of the digtime group associated with the
    material registered for (i.e. `"pickaxey"`).

**Tables:**

* `mcl_decor.tpl_path`\
  Template Node Definition table for paths. Use as a base when the available
  registration helpers are insufficient.

### Path Definition

```lua
{
	-- Node Definition overrides for the new path
	node_def = {
		description = S("Limestone Path"),
		-- ... every other field is supported too, obviously
	},

	-- Itemstring of the node representing the material that the new path
	-- will be made out of. Used for basic property and texture extraction,
	-- as well as the crafting recipe.
	material = "mcl_limestone:limestone",
}
```
