extends Control

var resolution_dialog: Resource = preload("res://scenes/resolution.tscn")
var resolution_scene: Node2D
var event_dict: Dictionary
var world_state: WorldState
var disappear_date: int
var self_improvement_node

signal start_resolution

const DISAPPEAR_DATE_KEY: String = "disappear date"
const CLIMATE_ADJUSTMENT_KEY: String = "climate adjustment"
const POLLUTION_ADJUSTMENT_KEY: String = "pollution adjustment"
const CAPITALISM_ADJUSTMENT_KEY: String = "capitalism adjustment"
const COUNTDOWN_ADJUSTMENT_KEY: String = "countdown adjustment"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# var self_improvement_node = get_parent()
	$BetterEventAlert.clicked_alert.connect(_start_resolution)

func setup(p_event_dict: Dictionary, p_world_state: WorldState, p_pos: Vector2) -> void:
	event_dict = p_event_dict
	world_state = p_world_state
	global_position = p_pos
	disappear_date = int(event_dict[DISAPPEAR_DATE_KEY])
	
func _handle_fixed_crisis(fixed: bool):
	if fixed: 
		var climate_adjustment: int = int(event_dict[CLIMATE_ADJUSTMENT_KEY])
		var capitalism_adjustment: int = int(event_dict[CAPITALISM_ADJUSTMENT_KEY])
		var pollution_adjustment: int = int(event_dict[POLLUTION_ADJUSTMENT_KEY])
		world_state.update_levels(capitalism_adjustment, pollution_adjustment, climate_adjustment)
		var countdown_adjustment: int = int(event_dict[COUNTDOWN_ADJUSTMENT_KEY])
		world_state.decrement_days(countdown_adjustment)
	
func _process(_delta: float) -> void:
	if world_state.days_left <= disappear_date:
		queue_free()

func _start_resolution(): 
	start_resolution.emit()
	
func _on_crisis_button_button_down() -> void:
	# start_resolution.emit()
	pass
