extends Control

var resolution_dialog: Resource = preload("res://scenes/resolution.tscn")
var resolution_scene: Node2D

signal start_resolution

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
func _handle_fixed_crisis(fixed: bool):
	if fixed: 
		print("fixed the thing")
	else:
		print("did not fix it")
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_crisis_button_button_down() -> void:
	start_resolution.emit()
