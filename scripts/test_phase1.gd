extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	IslandState.reset(24, 6000)
	
	# first test
	#prints(IslandState.shelter_target, IslandState.fruit_cap, IslandState.fruit, IslandState.pig_cap)
	
	IslandState.fire_size = 0.5
	IslandState.tick(60.0)
	IslandState.tick(60.0)
	
	prints(IslandState.day(), IslandState.time, IslandState.fire_size, IslandState.fruit, IslandState.threat_level)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
