extends CanvasLayer

signal reset_game 

var debug: bool

func _ready() -> void: 
	if debug: 
		$CreditsTimer.wait_time = 5
	$CreditsTimer.start()

func _on_credits_timer_timeout() -> void:
	reset_game.emit()
