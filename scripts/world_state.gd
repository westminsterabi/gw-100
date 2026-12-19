class_name WorldState

var days_left: int
#var pollution_level: int = 0 
#var capitalism_level: int = 0 
#var warming_level: int = 0

var day_counter: int = 0

var world_state_mutex: Mutex 

enum qualities {POLLUTION, CAPITALISM, WARMING} 

var levels_map: Dictionary = {
	qualities.POLLUTION: 0, 
	qualities.CAPITALISM: 0, 
	qualities.WARMING: 0,
}

func _init() -> void:
	world_state_mutex = Mutex.new()
	
func decrement_days(num_days: int = 1):
	world_state_mutex.lock()
	days_left -= num_days
	world_state_mutex.unlock()

func advance_levels_one_day(increment: int):
	if day_counter >= 10: 
		update_levels(increment, increment, increment)
		day_counter = 0
	day_counter += 1

func update_level(quality: qualities, amount: int): 
	var new_level = levels_map[quality] + amount
	if new_level > 100:
		new_level = 100
	if new_level < 0: 
		new_level = 0

	levels_map[quality] = new_level
	

func update_levels(capitalism_adjust: int = 0, pollution_adjustment: int = 0, climate_adjustment: int = 0):
	world_state_mutex.lock()
	update_level(qualities.CAPITALISM, capitalism_adjust)
	update_level(qualities.POLLUTION, pollution_adjustment)
	update_level(qualities.WARMING, climate_adjustment)
	world_state_mutex.unlock()
	
func _process(_delta: float) -> void:
	pass
