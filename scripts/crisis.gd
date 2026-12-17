extends Control

var resolution_dialog: Resource = preload("res://scenes/resolution.tscn")
var resolution_scene: Node2D
var event_dict: Dictionary
var world_state: WorldState
var disappear_date: int
var self_improvement_node

signal start_resolution

var DISAPPEAR_DATE_KEY: String = "disappear date"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# var self_improvement_node = get_parent()
	pass

func setup(p_event_dict: Dictionary, p_world_state: WorldState, p_pos: Vector2) -> void:
	event_dict = p_event_dict
	world_state = p_world_state
	global_position = p_pos
	disappear_date = int(event_dict[DISAPPEAR_DATE_KEY])
	

func _handle_fixed_crisis(fixed: bool):
	if fixed: 
		print("fixed the thing")
	else:
		print("did not fix it")
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if world_state.days_left <= disappear_date:
		queue_free()

func _on_crisis_button_button_down() -> void:
	start_resolution.emit()
