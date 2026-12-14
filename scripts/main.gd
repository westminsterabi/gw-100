extends Node2D

var self_improvement = preload("res://scenes/self_improvement.tscn")
var self_improvement_node 
var conversation = preload("res://scenes/conversation.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("skip_to_self_improvement"):
		_enter_self_improvement()

func _on_button_start_game() -> void:
	print("start game")
	# Dialogic.signal_event.connect(_on_dialogic_signal)
	_enter_conversation()

func _enter_conversation() -> void: 
	var conversation_node = conversation.instantiate()
	add_child(conversation_node)

func _enter_self_improvement():
	if self_improvement_node == null:
		self_improvement_node = self_improvement.instantiate()
		add_child(self_improvement_node)
		self_improvement_node.visible = true

func _on_dialogic_signal(signal_name: String):
	if signal_name == "enter_self_improvement":
		_enter_self_improvement()
	if signal_name == "end_self_improvement":
		self_improvement_node.visible = false
		# might have concurrent dialogs here
		Dialogic.start("reevaluate")
		
	
