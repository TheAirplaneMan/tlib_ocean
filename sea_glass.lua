minetest.register_node("tlib_ocean:silver_sand_ocean", {
	description = ("Ocean Silver Sand"),
	tiles = {"default_silver_sand.png"},
	groups = {crumbly = 3, falling_node = 1, not_in_creative_inventory = 1, sand = 1},
	sounds = default.node_sound_sand_defaults(),
	drop = "default:silver_sand",
	_tnt_loss = 2,
})

minetest.register_node("tlib_ocean:silver_sand_with_sea_glass", {
	description = ("Silver Sand with Sea Glass"),
	light_source = 1,
	tiles = {"default_silver_sand.png^tlib_ocean_sea_glass_mineral.png"},
	groups = {crumbly = 3, falling_node = 1, sand = 1},
	sounds = default.node_sound_sand_defaults(),
	drop = "tlib_ocean:sea_glass_fragments",
	_tnt_loss = 2,
})

minetest.register_node("tlib_ocean:sea_glass", {
	description = ("Sea Glass"),
	light_source = 2,
	drawtype = "glasslike_framed_optional",
	tiles = {"tlib_ocean_sea_glass.png", "tlib_ocean_sea_glass_detail.png"},
	use_texture_alpha = "clip", -- only needed for stairs API
	paramtype = "light",
	sunlight_propagates = true,
	is_ground_content = false,
	groups = {cracky = 3, oddly_breakable_by_hand = 3},
	sounds = default.node_sound_glass_defaults(),
	_tnt_loss = 2,
})

minetest.register_node("tlib_ocean:seaware_plating", {
	description = ("Sea-Ware Plating"),
	light_source = 2,
	tiles = {"tlib_ocean_seaware_plating.png"},
	groups = {cracky = 3},
	sounds = default.node_sound_glass_defaults(),
})

minetest.register_craftitem("tlib_ocean:sea_glass_fragments", {
	description = ("Sea Glass Fragments"),
	inventory_image = "tlib_ocean_sea_glass_fragments.png",
})

minetest.register_craft({
	type = "cooking",
	output = "tlib_ocean:sea_glass",
	recipe = "tlib_ocean:sea_glass_fragments",
})

minetest.register_craft({
	output = "tlib_ocean:seaware_plating 4",
	recipe = {
		{"default:gold_ingot", "tlib_ocean:sea_glass", "default:gold_ingot"},
		{"tlib_ocean:sea_glass", "default:gold_ingot", "tlib_ocean:sea_glass"},
		{"default:gold_ingot", "tlib_ocean:sea_glass", "default:gold_ingot"},
	}
})

	minetest.register_ore({
		ore_type        = "blob",
		ore             = "tlib_ocean:silver_sand_ocean",
		wherein         = {"default:sand"},
		clust_scarcity  = 16 * 16 * 16,
		clust_size      = 5,
		y_max           = 4,
		y_min           = -256,
		noise_threshold = 0.0,
		noise_params    = {
			offset = 0.5,
			scale = 0.2,
			spread = {x = 5, y = 5, z = 5},
			seed = -317,
			octaves = 1,
			persist = 0.0
		},
	})

	minetest.register_ore({
		ore_type       = "scatter",
		ore            = "tlib_ocean:silver_sand_with_sea_glass",
		wherein        = "tlib_ocean:silver_sand_ocean",
		clust_scarcity = 8 * 8 * 8,
		clust_num_ores = 9,
		clust_size     = 3,
		y_max          = 2,
		y_min          = -256,
	})