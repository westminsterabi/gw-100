extends Node2D

var self_improvement = preload("res://self_improvement.tscn")
var self_improvement_node 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_button_start_game() -> void:
	print("start game")
	Dialogic.signal_event.connect(_on_dialogic_signal)
	Dialogic.start("timeline")
	Dialogic.timeline_ended.connect(_timeline_ended)

func _on_dialogic_signal(signal_name: String):
	if signal_name == "enter_self_improvement":
		if self_improvement_node == null:
			self_improvement_node = self_improvement.instantiate()
			add_child(self_improvement_node)
		self_improvement_node.visible = true
	if signal_name == "end_self_improvement":
		self_improvement_node.visible = false
		# might have concurrent dialogs here
		Dialogic.start("reevaluate")
		

func _timeline_ended():
	print("timeline ended")
	
