extends Node2D

# scene imports
var alert_scene = preload("res://scenes/crisis.tscn")
var alert_node: Node2D

var mini_tutorial = preload("res://scenes/mini_tutorial.tscn")
var mini_tutorial_node: CanvasLayer

var resolution_dialog: Resource = preload("res://scenes/resolution.tscn")
var resolution_scene: Control

var world_state: WorldState

var date_string_template: String = "Meetup with Mars in %s me-days!"
var INCREMENT: int = 1

var mutex: Mutex
var events_mutex: Mutex

var events_idx: int = 0
var num_events: int
var events: Array
var next_event: WorldEvent
var tutorial_active: bool = true
var ended: bool

var debug: bool

# configurable settings

@export var STARTING_DAYS: int = 780
@export var pollution_threshold: int
@export var warming_threshold: int
@export var capitalism_threshold: int

var progress_bars: Node

# bounding box for generating events
const X_BOUND_LOWER: int = 448
const X_BOUND_UPPER: int = 725
const Y_BOUND_LOWER: int = 128
const Y_BOUND_UPPER: int = 375

const X_EVENT_MARGIN: int = 128
const Y_EVENT_MARGIN: int = 64

signal end_self_improvement


func _ready() -> void:
	if debug:
		STARTING_DAYS = 50
	events = load_events()
	num_events = len(events)

	mutex = Mutex.new()
	events_mutex = Mutex.new()
	_set_up_world_state_and_events()
	# in debug mode, run 10x faster
	if debug:
		_configure_debug_timer()
		$Timer.start()
		return
	SceneTransition.connect("blacked_out", _reveal_tutorial_node, CONNECT_ONE_SHOT)
	_start_mini_tutorial()


func _process(_delta: float) -> void:
	if world_state.days_left <= 0:
		if not ended:
			_finish_self_improvement()
		return
	_update_ui()
	_maybe_advance_events()


func _configure_debug_timer():
	$Timer.wait_time = 0.1


func _set_up_world_state_and_events():
	world_state = WorldState.new()
	world_state.days_left = STARTING_DAYS
	events_idx = 0
	next_event = WorldEvent.new()
	next_event.setup_from_dict(events[events_idx])
	_maybe_advance_events()


func reset():
	ended = false
	_set_up_world_state_and_events()


func _start_mini_tutorial():
	tutorial_active = true
	mini_tutorial_node = mini_tutorial.instantiate()
	$UI.add_child(mini_tutorial_node)

	# quietly create the resolutions panel so we can connect the signal
	_init_resolution_panel()
	resolution_scene.connect("fixed_crisis", _end_tutorial, CONNECT_ONE_SHOT)

	# when the player triggers a resolution dialog, delete the tutorial node
	_maybe_advance_events()
	alert_node.connect("start_resolution", mini_tutorial_node.queue_free, CONNECT_ONE_SHOT)

	# position the panel
	var alert_node_pos = alert_node.global_position
	var tutorial_pos = alert_node_pos - Vector2(50, 75)
	var panel = mini_tutorial_node.get_node("Panel")
	panel.global_position = tutorial_pos


func _reveal_tutorial_node():
	mini_tutorial_node.show()


func _end_tutorial(_fixed_crisis: bool):
	tutorial_active = false
	$Timer.start()


func check_coords(generated_coords: Vector2) -> bool:
	# before spawning a new alert, make sure it's not on top of another one
	var active_alerts = $Alerts.get_children()
	for child in active_alerts:
		var x_in_margin: bool = false
		var y_in_margin: bool = false
		var global_pos: Vector2 = child.global_position

		var x_lower_bound = global_pos.x - X_EVENT_MARGIN
		var x_upper_bound = global_pos.x + X_EVENT_MARGIN
		var y_lower_bound = global_pos.y - Y_EVENT_MARGIN
		var y_upper_bound = global_pos.y + Y_EVENT_MARGIN

		if generated_coords.x > x_lower_bound and generated_coords.x < x_upper_bound:
			x_in_margin = true
		if generated_coords.y > y_lower_bound and generated_coords.y < y_upper_bound:
			y_in_margin = true
		if x_in_margin and y_in_margin:
			return false
	return true


func gen_random_coords() -> Vector2:
	var x_coord = randi_range(X_BOUND_LOWER, X_BOUND_UPPER)
	var y_coord = randi_range(Y_BOUND_LOWER, X_BOUND_UPPER)
	return Vector2(x_coord, y_coord)


# Ending
func _evaluate_progress():
	var pollution_level = world_state.get_pollution_level()
	var capitalism_level = world_state.get_capitalism_level()
	var warming_level = world_state.get_warming_level()

	var met_pollution_thresh = pollution_level < pollution_threshold
	var met_capitalism_thresh = capitalism_level < capitalism_threshold
	var met_warming_thresh = warming_level < warming_threshold

	if met_capitalism_thresh and met_pollution_thresh and met_warming_thresh:
		Dialogic.VAR.improved_self = true
		return

	var max_level = max(pollution_level, capitalism_level, warming_level)
	if max_level == pollution_level:
		Dialogic.VAR.failed_pollution_highest = true
		return
	if max_level == capitalism_level:
		Dialogic.VAR.failed_capitalism_highest = true
		return
	if max_level == warming_level:
		Dialogic.VAR.failed_climate_highest = true
		return


func _finish_self_improvement():
	ended = true
	_evaluate_progress()
	end_self_improvement.emit()
	$Timer.stop()


# Event State Management


func _maybe_advance_events():
	# if we're out of events, just return
	if next_event == null:
		return
	var next_event_appear_date: int = next_event.appear_date
	var next_event_disappear_date: int = next_event.disappear_date
	# if the next event is on or before today, spawn it
	if next_event_appear_date >= world_state.days_left:
		# if the event has passed, just skip it
		if next_event_disappear_date <= world_state.days_left:
			var proposed_coords
			var coords_are_good = false
			while not coords_are_good:
				proposed_coords = gen_random_coords()
				coords_are_good = check_coords(proposed_coords)
			_spawn_crisis(next_event, proposed_coords)
		_stage_next_event()


func _stage_next_event():
	events_mutex.lock()
	events_idx += 1
	if events_idx < num_events:
		next_event = WorldEvent.new()
		next_event.setup_from_dict(events[events_idx])
	else:
		next_event = null
	events_mutex.unlock()


func _spawn_crisis(event_dict: WorldEvent, coords: Vector2):
	alert_node = alert_scene.instantiate()
	alert_node.setup(event_dict, world_state, coords)
	alert_node.connect("start_resolution", _open_resolution_dialogue.bind(event_dict, alert_node))
	$Alerts.add_child(alert_node)


func _update_bars():
	progress_bars = $UI/ProgressBars
	progress_bars.get_node("Temp").value = world_state.get_warming_level()
	progress_bars.get_node("Capitalism").value = world_state.get_capitalism_level()
	progress_bars.get_node("Pollution").value = world_state.get_warming_level()


func _update_ui_date():
	$UI/Date.text = (date_string_template % world_state.days_left)


func _update_ui():
	_update_bars()
	_update_ui_date()


# Time Management


func advance_time():
	_update_world_state()


func _update_world_state():
	world_state.decrement_days()
	world_state.advance_levels_one_day(INCREMENT)


func _on_timer_timeout() -> void:
	if world_state.days_left >= 0:
		advance_time()
		$Timer.start()


# Resolution Dialog Handlers


func _open_resolution_dialogue(event_details: WorldEvent, crisis_node: Node2D):
	if resolution_scene == null:
		_init_resolution_panel()
	resolution_scene.populate_from_dict(event_details)
	resolution_scene.connect("fixed_crisis", _handle_resolution.bind(crisis_node), CONNECT_ONE_SHOT)
	resolution_scene.show()
	resolution_scene.move_to_front()


func _init_resolution_panel():
	resolution_scene = resolution_dialog.instantiate()
	resolution_scene.hide()
	$UI.add_child(resolution_scene)
	resolution_scene.move_to_front()


func _handle_resolution(fixed: bool, crisis: Node2D):
	mutex.lock()
	if fixed:
		crisis._handle_fixed_crisis(true)
		crisis.queue_free()
	mutex.unlock()


# event loading code
func load_events(file_name: String = "res://events.json") -> Array:
	if not FileAccess.file_exists(file_name):
		push_error("Events file not found.")
		return []

	var json_text := FileAccess.get_file_as_string(file_name)
	var parsed_events = JSON.parse_string(json_text)

	if parsed_events is Array:
		return parsed_events
	else:
		push_error("Failed to load events file.")
		return []
