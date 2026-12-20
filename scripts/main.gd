extends Node2D

var self_improvement: PackedScene = preload("res://scenes/self_improvement.tscn")
var self_improvement_node: Node 

var conversation: PackedScene = preload("res://scenes/conversation.tscn")
var conversation_node: Node

var credits: PackedScene = preload("res://scenes/credits.tscn")
var credits_node: Node 

var first_time_playing: bool = true

@export var debug_mode: bool 

func _on_button_start_game() -> void:
	if not Dialogic.signal_event.is_connected(_on_dialogic_signal):
		Dialogic.signal_event.connect(_on_dialogic_signal)
	_enter_conversation()
	conversation_node.start_conversation("convergence_1")

func _enter_conversation() -> void: 
	if conversation_node == null: 
		conversation_node = conversation.instantiate()
		conversation_node.debug_mode = debug_mode
		conversation_node.visible = false
		add_child(conversation_node)
	SceneTransition.change_node(conversation_node, self_improvement_node, 1.0)
	
func _enter_self_improvement():
	if self_improvement_node == null:
		self_improvement_node = self_improvement.instantiate()
		self_improvement_node.visible = false
		self_improvement_node.debug = debug_mode
		add_child(self_improvement_node)
	self_improvement_node.end_self_improvement.connect(
			_on_end_self_improvement, CONNECT_ONE_SHOT
		)
	await SceneTransition.change_node(self_improvement_node, conversation_node, 1.0)
	if not first_time_playing: 
		self_improvement_node.start_timer()
	

func _on_end_self_improvement(): 
	_enter_conversation()
	var convo_name: String
	if Dialogic.VAR.improved_self: 
		convo_name = "reevaluate"
	else: 
		convo_name = "bad_ending"
	conversation_node.start_conversation(convo_name)

func _init_credits_scene():
	credits_node = credits.instantiate()
	
func _reset_game():
	await SceneTransition.change_node($StartButton, credits_node)
	credits_node.queue_free()
	self_improvement_node.reset()
	first_time_playing = false 
	# self_improvement_node = self_improvement.instantiate()
	
func end_game():
	self_improvement_node.hide()
	_init_credits_scene()
	credits_node.hide()
	credits_node.debug = debug_mode
	add_child(credits_node)
	credits_node.connect("reset_game", _reset_game)
	SceneTransition.change_node(credits_node, conversation_node, 1.0)

func _on_dialogic_signal(signal_name: String):
	if signal_name == "enter_self_improvement":
		_enter_self_improvement()
	if signal_name == "end_self_improvement":
		_enter_conversation()
		conversation_node.start_conversation("convergence_2_good")
	if signal_name == "end_game":
		end_game()
