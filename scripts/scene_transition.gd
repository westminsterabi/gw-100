extends CanvasLayer

@onready var fade: ColorRect = $Fade
signal blacked_out

func _ready() -> void:
	# Keep running even if the game is paused
	process_mode = Node.PROCESS_MODE_ALWAYS
	# Start fully transparent and let clicks pass through
	fade.modulate.a = 0.0
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	
	
func change_mode(new_node: Node2D, old_node: Node2D, duration: float = 0.3) -> void:
	# Fade to black
	fade.mouse_filter = Control.MOUSE_FILTER_STOP
	var tween := create_tween()
	tween.tween_property(fade, "modulate:a", 1.0, duration)
	await tween.finished
	blacked_out.emit()
	
	# Swap the scene while the screen is black
	if new_node != null:
		new_node.visible = true
	if old_node != null:
		old_node.visible = false 
	# Fade back in
	tween = create_tween()
	tween.tween_property(fade, "modulate:a", 0.0, duration)
	await tween.finished
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
