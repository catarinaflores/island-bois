extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Island.generate(160, 192, 1)
	print($Island.jungle_tiles)
	
	var tile = $Island.world_to_tile($Island.landmark_world("mountain"))
	
	for key in $Island.LANDMARKS:
		prints(key, $Island.is_walkable($Island.world_to_tile($Island.landmark_world(key))))
	
	print($Island.terrain[tile.y * $Island.width + tile.x])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
