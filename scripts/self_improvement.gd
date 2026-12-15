extends Node2D

var alert_scene = preload("res://scenes/crisis.tscn")
var alert_node: Control 

var resolution_dialog: Resource = preload("res://scenes/resolution.tscn")
var resolution_scene: Control

var pollution_resolved: bool 

var DATE_TEMP: String = "Date with Mars in %s me-days!"
var INCREMENT: int = 10
var STARTING_DAYS: int = 700

var days_left: int

var mutex: Mutex 

# make these JSON files
var event_details: Dictionary = {
	"title": "The Oceans are Polluted!",
	"body": "Lorem impsum dolor sit amet",
	"choices": {
		"resolve": "Clean the oceans",
	},
}

func _ready() -> void:
	mutex = Mutex.new()
	days_left = STARTING_DAYS
	_spawn_crisis()
	
func _process(delta: float) -> void:
	pass
	
func _init_resolution_panel():
	resolution_scene = resolution_dialog.instantiate()
	resolution_scene.hide()
	resolution_scene.connect("fixed_crisis", _handle_resolution)
	add_child(resolution_scene)

func _handle_resolution(fixed: bool):
	mutex.lock()
	pollution_resolved = fixed
	mutex.unlock()

func _spawn_crisis():
	alert_node = alert_scene.instantiate()
	alert_node.global_position.x = 600
	alert_node.global_position.y = 300
	alert_node.connect("start_resolution", _open_resolution_dialogue)
	add_child(alert_node)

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
	$UI/Date.text = (DATE_TEMP % days_left)
	days_left -= 1

func advance_time():
	_update_date()
	_update_bars()

func _on_timer_timeout() -> void:
	if days_left <= 0:
		pass
	advance_time()
	$Timer.start()
	
func _open_resolution_dialogue():
	if resolution_scene == null:
		_init_resolution_panel()
	resolution_scene.populate_from_dict(event_details)
	resolution_scene.show()
	
