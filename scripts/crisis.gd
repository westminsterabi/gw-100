extends Node2D

var resolution_dialog: Resource = preload("res://scenes/resolution.tscn")
var resolution_scene: Node2D

var event_obj: WorldEvent
var world_state: WorldState
var in_active_resolution: bool

signal start_resolution


func _ready() -> void:
	$BetterEventAlert.clicked_alert.connect(_start_resolution)


func setup(p_event_obj: WorldEvent, p_world_state: WorldState, p_pos: Vector2) -> void:
	event_obj = p_event_obj
	world_state = p_world_state
	global_position = p_pos


func _handle_fixed_crisis(fixed: bool):
	in_active_resolution = false
	if not fixed:
		return
	var climate_adjustment: int = event_obj.climate_adjustment
	var capitalism_adjustment: int = event_obj.capitalism_adjustment
	var pollution_adjustment: int = event_obj.pollution_adjustment
	world_state.update_levels(capitalism_adjustment, pollution_adjustment, climate_adjustment)

	var countdown_adjustment: int = event_obj.countdown_adjustment
	world_state.decrement_days(countdown_adjustment)


func _process(_delta: float) -> void:
	if world_state.days_left <= event_obj.disappear_date:
		if not in_active_resolution:
			queue_free()


func _start_resolution():
	in_active_resolution = true
	start_resolution.emit()
