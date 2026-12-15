extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_conversation("convergence_1")

func start_conversation(timeline_name: String):
	await SceneTransition.blacked_out 
	Dialogic.start(timeline_name)

# Called every frame. 'delt a' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
