extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_start_conversation()

func _start_conversation():
	Dialogic.start("convergence_1")

# Called every frame. 'delt a' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
