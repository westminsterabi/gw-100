extends Node2D

var self_improvement: PackedScene = preload("res://scenes/self_improvement.tscn")
var self_improvement_node: Node 
var conversation: PackedScene = preload("res://scenes/conversation.tscn")
var conversation_node: Node



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_button_start_game() -> void:
	Dialogic.signal_event.connect(_on_dialogic_signal)
	_enter_conversation()

func _enter_conversation() -> void: 
	if conversation_node == null: 
		conversation_node = conversation.instantiate()
		conversation_node.visible = false
		add_child(conversation_node)
	SceneTransition.change_mode(conversation_node, self_improvement_node, 1.0)
	
func _enter_self_improvement():
	if self_improvement_node == null:
		self_improvement_node = self_improvement.instantiate()
		self_improvement_node.visible = false
		add_child(self_improvement_node)
	SceneTransition.change_mode(self_improvement_node, conversation_node, 1.0)
	
func _exit_self_improvement():
	if self_improvement_node == null: 
		push_error("self improvement node not initialized")
	self_improvement_node.visible = true
	

func _on_dialogic_signal(signal_name: String):
	if signal_name == "enter_self_improvement":
		_enter_self_improvement()
	if signal_name == "end_self_improvement":
		_enter_conversation()
		conversation_node.start_conversation("reevaluate")
	
