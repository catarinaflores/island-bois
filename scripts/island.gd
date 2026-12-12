class_name Island
extends Node2D

@export var noise_r := 0.5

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

func _draw() -> void:
	draw_rect(ocean_rect, COLORS[DEEP])

func generate(w: int, h: int, seed_value: int) -> void:
	width = w
	height = h
	
	var world_w := float(w * tile_px)
	var world_h := float(h * tile_px)
	
	var margin := 0.35 * world_w
	
	ocean_rect = Rect2(- margin, - margin, world_w + 2.0 * margin, world_h + 2.0 * margin)
	queue_redraw()
	
	var noise := FastNoiseLite.new()
	noise.seed = seed_value
	noise.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	noise.frequency = 1.0
	noise.fractal_octaves = 3
	
	terrain.resize(w * h)
	
	var img := Image.create_empty(w, h, false, Image.FORMAT_RGB8)
	var mountain := Vector2(LANDMARKS["mountain"])
	
	jungle_tiles = 0
	
	for y in h:
		for x in w:
			# tile's position as a fraction of the map
			var fx := float(x) / float(w)
			var fy := float(y) / float(h)
			
			var n := noise.get_noise_2d(fx * 4.0, fy * 5.0)
			# edge distance from the main island's center
			var d := sqrt(pow((fx - 0.52) / 0.30, 2.0) + pow((fy - 0.52) / 0.44, 2.0))
			var v := 1.0 - d + n * 0.35
			
			# for Castle Rock
			var dc := sqrt(pow((fx - 0.11) / 0.09, 2.0) + pow((fy -0.65) / 0.07, 2.0))
			var vc := 1.0 - dc + n * 0.3
			
			var dy := absf(float(y) - 0.655 * float(h))
			
			var in_bridge := true if (fx > 0.17) and (fx < 0.28) and (dy <= 1.5) else false
			var near_bridge := true if (fx > 0.17) and (fx < 0.28) and (dy <= 3.5) else false
			
			# distance in tiles from the mountain
			var md := Vector2((fx - mountain.x) * w, (fy - mountain.y) * h).length()
			
			var t := DEEP
			if (vc > 0.1):
				t = ROCK
			elif (v > 0.12):
				if (v < 0.22):
					t = SAND
				else:
					t = JUNGLE
				if (md < 0.07 * w * (1.0 + n * noise_r)):
					t = ROCK
			elif (in_bridge == true):
				t = SAND
			elif (v  > -0.04) or (vc  > -0.1) or (near_bridge == true):
				t = SHALLOW
			
			if (t == JUNGLE):
				jungle_tiles += 1
			
			terrain[y * w + x] = t
			img.set_pixel(x, y, COLORS[t])
	
	var spr := Sprite2D.new()
	spr.texture = ImageTexture.create_from_image(img)
	spr.centered = false
	spr.scale = Vector2(tile_px, tile_px)
	spr.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	
	add_child(spr)
	move_child(spr, 0)
	
	_place_landmarks()

func _snap(t: Vector2i) -> Vector2i:
	for r in range(0, 39 + 1):
		for dx in range(-r, r + 1):
			for dy in range(-r, r + 1):
				if (maxi(absi(dx), absi(dy)) != r):
					continue
				if (is_walkable(t + Vector2i(dx, dy)) == true):
					return(t + Vector2i(dx, dy))
	return(t)

func _place_landmarks() -> void:
	for k in LANDMARKS:
		var f := Vector2(LANDMARKS[k])
		var t := Vector2i(int(f.x * width), int(f.y * height))
		var snapped_tile = _snap(t)
		landmarks[k] = tile_to_world(snapped_tile)

func landmark_world(key: String) -> Vector2:
	return(Vector2(landmarks[key]))
