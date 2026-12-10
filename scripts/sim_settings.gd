extends Node

const MIN_KIDS := 7
const MAX_KIDS := 60
const ESSENTIAL_SHARE := 0.3 # share of the kids that are essential
const NAMED_SHARE := 0.25 # share who are named but background
const HUNTER_SHARE := 0.4 # of the generic kids, the share who are hunters
const ESSENTIAL_ORDER := ["01", "02", "03", "04", "05"] # essentials in priority order (Ralph, Jack, Piggy, Simon, Roger)
const NAMED_ORDER := ["08", "13", "09", "14", "10", "15", "11", "12"] # named kids in priority order

@export var island_size := 5
@export var kid_count := 24
var seed_value := 0 # typed seed where 0 means "pick one at random"
var last_seed := 0 # the seed actually used in the last run

func map_width() -> int:
	return(60 + island_size * 20)

func map_height() -> int:
	return(roundi(map_width() * 1.2))

func cast_plan(n: int) -> Dictionary:
	var e := clampi(roundi(n * ESSENTIAL_SHARE), 2, 7)
	var ids := []
	
	for id in ESSENTIAL_ORDER:
		if ids.size() < e:
			ids.append(id)
	
	if (ids.size() + 2 <= e):
		ids.append("06")
		ids.append("07")
	
	var named := mini(clampi(roundi(n * NAMED_SHARE), 0, 8), n - ids.size())
	var generic := n - ids.size() - named
	# one-line "if" statement; the value before "if" is used when the condition is true
	var mulberry := 1 if (generic >= 5) else 0
	
	generic -= mulberry
	
	var hunters := roundi(generic * HUNTER_SHARE)
	
	return(
		{
			"essential": ids,
			"named": NAMED_ORDER.slice(0, named),
			"mulberry": mulberry,
			"hunters": hunters,
			"littluns": generic - hunters
		}
	)

func _entry(id: String, label: String) -> Dictionary:
	return(
		{
			"data": GameData.by_id[id],
			"name": label
		}
	)

func build_cast(n: int) -> Array:
	var plan := cast_plan(n)
	var out := []
	
	for id in plan["essential"]:
		out.append(_entry(id, GameData.by_id[id].name))
	
	for id in plan["named"]:
		out.append(_entry(id, GameData.by_id[id].name))
	
	if (plan["mulberry"] > 0):
		out.append(_entry("16", GameData.by_id["16"].name))
	
	for i in plan["hunters"]:
		out.append(_entry("17", "Hunter %d" % (i + 1)))
	
	for i in plan["littluns"]:
		out.append(_entry("18", "Littlun %d" % (i + 1)))
	
	return(out)
