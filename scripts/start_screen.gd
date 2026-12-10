extends Control

@onready var size_label: Label = $Center/Box/SizeLabel
@onready var size_slider: HSlider = $Center/Box/SizeSlider
@onready var kids_label: Label = $Center/Box/KidsLabel
@onready var kids_slider: HSlider = $Center/Box/KidsSlider
@onready var seed_edit: LineEdit = $Center/Box/SeedEdit
@onready var preview_label: Label = $Center/Box/PreviewLabel
@onready var start_button: Button = $Center/Box/StartButton

func _ready() -> void:
	size_slider.value = SimSettings.island_size
	kids_slider.min_value = SimSettings.MIN_KIDS
	kids_slider.max_value = SimSettings.MAX_KIDS
	kids_slider.value = SimSettings.kid_count
	
	size_slider.value_changed.connect(_on_slider_changed)
	kids_slider.value_changed.connect(_on_slider_changed)
	start_button.pressed.connect(_on_start_pressed)
	
	_refresh()

func _on_slider_changed(_value: float) -> void:
	_refresh()

func _refresh() -> void:
	SimSettings.island_size = int(size_slider.value)
	SimSettings.kid_count = int(kids_slider.value)
	
	size_label.text = "Island size: %d (%d x %d tiles)" % [SimSettings.island_size, SimSettings.map_width(), SimSettings.map_height()]
	kids_label.text = "Number of kids: %d" % SimSettings.kid_count
	
	var plan := SimSettings.cast_plan(SimSettings.kid_count)
	var named_total: int = plan["named"].size() + plan["mulberry"]
	var generic_total: int = plan["hunters"] + plan["littluns"]
	
	preview_label.text = "Cast: %d essential, %d named, %d generic (%d hunters, %d littluns)" % [plan["essential"].size(), named_total, generic_total, plan["hunters"], plan["littluns"]]

func _on_start_pressed() -> void:
	if (seed_edit.text.is_valid_int() == true):
		SimSettings.seed_value = seed_edit.text.to_int()
	else:
		SimSettings.seed_value = 0
	
	prints("Start:", SimSettings.island_size, SimSettings.kid_count, SimSettings.seed_value)
	
	# will implement scene switch later
