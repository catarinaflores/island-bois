class_name Island
extends Node2D

const DEEP := 0
const SHALLOW := 1
const SAND := 2
const JUNGLE := 3
const ROCK := 4

const COLORS: Array = [
	Color("#028fa0"), # from sweet-10
	Color("#32d5ff"), # from sweet-10
	Color("#ffc783"), # from shido-10
	Color("#025224"), # from infection-10
	Color("#babad9") # from infection-10
]

const LANDMARKS: Dictionary = {
	"mountain": Vector2(0.55, 0.27),
	"crash_site": Vector2(0.57, 0.46),
	"pig_run": Vector2(0.40, 0.52),
	"huts": Vector2(0.58, 0.62),
	"platform": Vector2(0.66, 0.70),
	"beach": Vector2(0.60, 0.80),
	"fruit_grove": Vector2(0.42, 0.78),
	"glade": Vector2(0.36, 0.36),
	"castle_rock": Vector2(0.11, 0.65)
}

var tile_px := 8 # each tile is 8 x 8 pixels on screen
var width := 0
var height := 0
var terrain := PackedByteArray() # one terrain code per tile
var jungle_tiles := 0
var landmarks := {}
var ocean_rect := Rect2()
var astar: AStarGrid2D

func tile_to_world(t: Vector2i) -> Vector2:
	# where, in pixels, is the middle of this tile - finds the center pixel of a tile
	return((Vector2(t) + Vector2(0.5, 0.5)) * tile_px)

func world_to_tile(p: Vector2) -> Vector2i:
	# "p" for "point"
	# what terrain is this kid standing on - convert pixel position to tile
	return(
		Vector2i(
			clampi(int(p.x / tile_px), 0, width -1),
			clampi(int(p.y / tile_px), 0, height - 1)
		)
	)

func is_walkable(t: Vector2i) -> bool:
	# "t" for "tile"
	if (t.x < 0) or (t.y < 0) or (t.x >= width) or (t.y >= height):
		return(false)
	
	return(terrain[t.y * width + t.x] >= SAND)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
