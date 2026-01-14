mobs:register_mob("tlib_ocean:flying_urchin", {
	type = "monster",
	passive = false,
	attack_type = "dogfight",
	pathfinding = true,
	reach = 2,
	damage = 5,
	hp_min = 18,
	hp_max = 25,
	armor = 85,
	collisionbox = {-0.3750, -0.3750, -0.3750, 0.3750, 0.3750, 0.3750},
	visual = "mesh",
	mesh = "terralibmt_flying_ball.obj",
	textures = {{"tlib_ocean_flying_urchin.png"}},
	blood_texture = "tlib_ocean_blood.png",
	visual_size = {x=10, y=10},
	makes_footstep_sound = true,
--	sounds = {random = "mobs_oerkki"},
	fly = true,
	fly_in = ("air"),
	walk_velocity = 4,
	run_velocity = 5,
	view_range = 18,
	jump = false,
--	drops = {
--		{name = "default:lava_source", chance = 3, min = 0, max = 2}
--	},
	lava_damage = 2,
})

-- where to spawn

mobs:spawn({
	name = "tlib_ocean:flying_urchin",
	nodes = {"default:water_source"},
	neighbors = {"group:sand"}, -- Can spawn anywhere sand is nearby, making for rare encounters in caverns where you can find silver sand.
	active_object_count = 1,
        chance = 6000
})

-- spawn egg

mobs:register_egg("tlib_ocean:flying_urchin", ("Flying Urchin"), "default_obsidian.png", 1)