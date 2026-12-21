class_name WorldState

enum Quality { POLLUTION, CAPITALISM, WARMING }

var days_left: int
var day_interval_counter: int = 0
var level_advance_interval: int = 10

var world_state_mutex: Mutex

var levels_map: Dictionary = {
	Quality.POLLUTION: 60,
	Quality.CAPITALISM: 60,
	Quality.WARMING: 60,
}


func _init() -> void:
	world_state_mutex = Mutex.new()


func decrement_days(num_days: int = 1):
	world_state_mutex.lock()
	days_left -= num_days
	world_state_mutex.unlock()


func get_pollution_level() -> int:
	return get_level(Quality.POLLUTION)


func get_capitalism_level() -> int:
	return get_level(Quality.CAPITALISM)


func get_warming_level() -> int:
	return get_level(Quality.WARMING)


func get_level(quality: Quality) -> int:
	return levels_map[quality]


func advance_levels_one_day(increment: int):
	if day_interval_counter >= level_advance_interval:
		update_levels(increment, increment, increment)
		day_interval_counter = 0
	day_interval_counter += 1


func update_level(quality: Quality, amount: int):
	var new_level = levels_map[quality] + amount
	if new_level > 100:
		new_level = 100
	if new_level < 0:
		new_level = 0
	levels_map[quality] = new_level


func update_levels(
	capitalism_adjust: int = 0, pollution_adjustment: int = 0, climate_adjustment: int = 0
):
	world_state_mutex.lock()
	update_level(Quality.CAPITALISM, capitalism_adjust)
	update_level(Quality.POLLUTION, pollution_adjustment)
	update_level(Quality.WARMING, climate_adjustment)
	world_state_mutex.unlock()


func _process(_delta: float) -> void:
	pass
