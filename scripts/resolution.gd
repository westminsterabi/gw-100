extends Control


var TITLE_KEY: String = "event"
var BODY_KEY: String = "Description"

# make this an enum
signal fixed_crisis(fixed: bool)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass 

func _process(delta: float) -> void:
	pass
	
func _resolve(fixed: bool):
	hide()
	fixed_crisis.emit(fixed)

func populate_from_dict(dict: Dictionary) -> void:
	$Panel/Title.text = dict[TITLE_KEY]
	$Panel/Body.text = dict[BODY_KEY]

func _on_fix_button_down() -> void:
	_resolve(true)

func _on_leave_button_down() -> void:
	_resolve(false)
