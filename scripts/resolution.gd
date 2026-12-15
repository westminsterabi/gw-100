extends Node2D

var TITLE_KEY: String = "title"
var BODY_KEY: String = "body"

# make this an enum
signal fixed_crisis(fixed: bool)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass 

func _process(delta: float) -> void:
	pass

func populate_from_dict(dict: Dictionary) -> void:
	$CanvasLayer/Panel/Title.text = dict[TITLE_KEY]
	$CanvasLayer/Panel/Body.text = dict[BODY_KEY]

func _on_fix_button_down() -> void:
	$CanvasLayer/Panel.hide()
	fixed_crisis.emit(true)

func _on_leave_button_down() -> void:
	$CanvasLayer/Panel.hide()
	fixed_crisis.emit(false)
