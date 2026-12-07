extends Node

const DATA_PATH := "res://data/characters.txt"

var characters: Array[CharacterData] = []
var by_id: Dictionary = {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_load_characters()

func _load_characters() -> void:
	characters.clear()
	by_id.clear()
	
	var file := FileAccess.open(DATA_PATH, FileAccess.READ)
	if file == null:
		push_error("GameData: Failed to open %s (Error %d)" % [DATA_PATH, FileAccess.get_open_error()])
		return
		
	var headers: PackedStringArray = file.get_csv_line()
	if headers.is_empty():
		push_error("GameData: Header row is empty in %s" % DATA_PATH)
		return
		
	for i in range(headers.size()):
		headers[i] = headers[i].strip_edges().lstrip("\ufeff")
		
	while not file.eof_reached():
		var line: PackedStringArray = file.get_csv_line()
		if line.size() < headers.size():
			continue
			
		var row: Dictionary = {}
		for i in range(headers.size()):
			row[headers[i]] = line[i].strip_edges()
			
		var entry := CharacterData.new()
		entry.id = _get_str(row, "character_id")
		entry.name = _get_str(row, "name")
		entry.classification = _get_str(row, "classification")
		entry.faction = _get_str(row, "faction")
		entry.composite_group_id = _get_str(row, "composite_group_id")
		entry.paired_character_id = _get_str(row, "paired_character_id")
		entry.archetype = _get_str(row, "archetype")
		entry.thematic_role = _get_str(row, "thematic_role")
		entry.primary_motivation = _get_str(row, "primary_motivation")
		entry.decision_logic = _get_str(row, "decision_logic")
		entry.default_action_loop = _get_str(row, "default_action_loop")
		entry.stress_response = _get_str(row, "stress_response")
		entry.social_compliance = _get_str(row, "social_compliance")
		entry.pivotal_points = _get_str(row, "pivotal_points")
		entry.status_at_end = _get_str(row, "status_at_end")
		
		var sync_str: String = _get_str(row, "behavioral_sync")
		entry.behavioral_sync = sync_str.to_float() if sync_str != "" else 0.0
		
		var speed_str: String = _get_str(row, "move_speed")
		var parsed_speed: float = speed_str.to_float() if speed_str != "" else 1.0
		entry.move_speed = parsed_speed if parsed_speed > 0.0 else 1.0
		
		characters.append(entry)
		by_id[entry.id] = entry
		
	# Temporary verification print (remove once confirmed)
	#print("Loaded characters: ", characters.size())
	#if by_id.has("06"):
		#var sam: CharacterData = by_id["06"]
		#var partner: CharacterData = by_id.get(sam.paired_character_id)
		#print("Sam's partner: ", partner.name if partner else "NOT FOUND")
		
func _get_str(row: Dictionary, col: String) -> String:
	if row.has(col) and row[col] != null:
		return str(row[col])
	return ""
