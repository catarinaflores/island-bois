extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# first test
	#prints(IslandState.shelter_target, IslandState.fruit_cap, IslandState.fruit, IslandState.pig_cap)
	
	# second test
	#IslandState.reset(24, 6000)
	
	#IslandState.fire_size = 0.5
	#IslandState.tick(60.0)
	#IslandState.tick(60.0)
	
	#prints(IslandState.day(), IslandState.time, IslandState.fire_size, IslandState.fruit, IslandState.threat_level)
	
	# third test
	#prints(SimSettings.map_width(), SimSettings.map_height())
	#SimSettings.island_size = 10
	#prints(SimSettings.map_width(), SimSettings.map_height())
	
	# fourth test
	#for n in [7, 20, 24, 60]:
		#var plan := SimSettings.cast_plan(n)
		
		#prints(n, plan["essential"].size(), plan["named"].size(), plan["mulberry"], plan["hunters"], plan["littluns"])
	
	#print(SimSettings.cast_plan(24))
	
	# fifth test
	for n in [7, 20, 24, 60]:
		prints(n, SimSettings.build_cast(n).size())
	
	var cast := SimSettings.build_cast(24)
	
	for entry in cast:
		prints(entry["data"].id, entry["name"])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
