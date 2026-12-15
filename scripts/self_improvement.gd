extends Node2D

var alert_scene = preload("res://scenes/crisis.tscn")

var DATE_TEMP: String = "Date with Mars in %s me-days!"
var INCREMENT: int = 10
var STARTING_DAYS: int = 700

var days_left: int

func _ready() -> void:
	days_left = STARTING_DAYS
	_spawn_crisis()	
	
func _process(delta: float) -> void:
	pass
	
func get_earth_position():
	return $Earth.global_position
	
func _spawn_crisis():
	var earth_pos = get_earth_position()
	var alert_node = alert_scene.instantiate()
	alert_node.global_position.x = 600
	alert_node.global_position.y = 300
	add_child(alert_node)

func _increase_bars():
	$UI/Temp.value += INCREMENT
	$UI/Pollution.value += INCREMENT
	$UI/Capitalism.value += INCREMENT

func _update_date():
	$UI/Date.text = (DATE_TEMP % days_left)
	days_left -= 1

func advance_time():
	_update_date()
	_increase_bars()

func _on_timer_timeout() -> void:
	advance_time()
	$Timer.start()
	
