extends Control

# an event parsing library would be nice
const TITLE_KEY: String = "event"
const BODY_KEY: String = "Description"
const COUNTDOWN_ADJUSTMENT_KEY: String = "countdown adjustment"

# make this an enum
signal fixed_crisis(fixed: bool)

const DAYS_ADJUSTMENT_STR: String = "This will take %d days to complete."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass 

func _process(delta: float) -> void:
	pass
	
func _resolve(fixed: bool):
	hide()
	fixed_crisis.emit(fixed)

func populate_from_dict(dict: Dictionary) -> void:
	print("populated from dict")
	$Panel/AlignContainer/Title.text = dict[TITLE_KEY]
	$Panel/AlignContainer/Body.text = dict[BODY_KEY]
	var countdown_adjustment: int = int(dict[COUNTDOWN_ADJUSTMENT_KEY])
	var adjustment_notice: String = (DAYS_ADJUSTMENT_STR % countdown_adjustment)
	print(adjustment_notice)
	$Panel/AlignContainer/DaysAdjustmentNotice.text = (DAYS_ADJUSTMENT_STR % countdown_adjustment)

func _on_fix_button_down() -> void:
	_resolve(true)

func _on_leave_button_down() -> void:
	_resolve(false)
