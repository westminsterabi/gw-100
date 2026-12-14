extends Node2D

var alert_scene = preload("res://scenes/crisis.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_spawn_crisis()	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _spawn_crisis():
	var alert_node = alert_scene.instantiate()
	alert_node.global_position.x = 500
	alert_node.global_position.y = 300
	add_child(alert_node)
