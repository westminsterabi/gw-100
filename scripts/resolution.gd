extends Control

signal fixed_crisis(fixed: bool)

const DAYS_ADJUSTMENT_STR: String = "This will take %d days to complete."

# populate UI


func populate_from_dict(event_obj: WorldEvent) -> void:
	$Panel/AlignContainer/Title.text = event_obj.event_title
	$Panel/AlignContainer/Body.text = event_obj.event_body

	var countdown_adjustment: int = event_obj.countdown_adjustment
	var adjustment_notice: String = DAYS_ADJUSTMENT_STR % countdown_adjustment
	$Panel/AlignContainer/DaysAdjustmentNotice.text = adjustment_notice


# handle clicks


func _resolve(fixed: bool):
	hide()
	fixed_crisis.emit(fixed)


func _on_fix_button_down() -> void:
	_resolve(true)


func _on_leave_button_down() -> void:
	_resolve(false)
