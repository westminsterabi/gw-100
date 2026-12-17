extends Node2D

var alert_scene = preload("res://scenes/crisis.tscn")
var alert_node: Control 

var resolution_dialog: Resource = preload("res://scenes/resolution.tscn")
var resolution_scene: Control

var world_state: WorldState

var pollution_resolved: bool 

var DATE_TEMP: String = "Date with Mars in %s me-days!"
var INCREMENT: int = 10
var STARTING_DAYS: int = 780

var days_left: int

var mutex: Mutex 
var events_mutex: Mutex

var events_idx: int = 0
var events: Array
var next_event: Dictionary 

var APPEAR_DATE_KEY: String = "appear date"

func _ready() -> void:
	events = load_events()
	mutex = Mutex.new()
	events_mutex = Mutex.new()
	world_state = WorldState.new()
	world_state.days_left = STARTING_DAYS
	next_event = events[events_idx]

func gen_coords() -> Vector2: 
	var x_coord = randi_range(448, 750)
	var y_coord = randi_range(128, 400)
	return Vector2(x_coord, y_coord)
	
func _process(delta: float) -> void:
	if int(next_event[APPEAR_DATE_KEY]) >= world_state.days_left:
		_spawn_crisis(next_event, gen_coords())
	
func _init_resolution_panel():
	resolution_scene = resolution_dialog.instantiate()
	resolution_scene.hide()
	add_child(resolution_scene)

func _handle_resolution(fixed: bool, crisis: Control):
	mutex.lock()
	if fixed: 
		print("fixed crisis")
		crisis.queue_free()
	pollution_resolved = fixed
	mutex.unlock()

func _spawn_crisis(event_dict: Dictionary, coords: Vector2):
	events_mutex.lock()
	print("spawning_crisis")
	alert_node = alert_scene.instantiate()
	alert_node.setup(event_dict, world_state, coords)
	alert_node.connect("start_resolution", _open_resolution_dialogue.bind(event_dict, alert_node))
	add_child(alert_node)
	
	events_idx += 1 
	next_event = events[events_idx]
	events_mutex.unlock()

func _update_bars():
	$UI/Temp.value += INCREMENT
	$UI/Capitalism.value += INCREMENT
	if pollution_resolved: 
		$UI/Pollution.value -= INCREMENT
		mutex.lock()
		pollution_resolved = false
		mutex.unlock()
	else: 
		$UI/Pollution.value += INCREMENT
	

func _update_date():
	$UI/Date.text = (DATE_TEMP % world_state.days_left)
	world_state.days_left -= 1

func advance_time():
	_update_date()
	_update_bars()

func _on_timer_timeout() -> void:
	if world_state.days_left <= 0:
		pass
	advance_time()
	$Timer.start()
	
func _open_resolution_dialogue(event_details: Dictionary, crisis_node: Control):
	if resolution_scene == null:
		_init_resolution_panel()
	resolution_scene.populate_from_dict(event_details)
	var err = resolution_scene.connect("fixed_crisis", _handle_resolution.bind(crisis_node), CONNECT_ONE_SHOT)
	print(err)
	resolution_scene.show()
	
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
