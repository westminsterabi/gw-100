extends Node2D

var debug_mode: bool


func start_conversation(timeline_name: String):
	Dialogic.VAR.debug = debug_mode
	await SceneTransition.blacked_out
	Dialogic.start(timeline_name)
