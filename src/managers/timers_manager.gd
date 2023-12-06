class_name TimersManager extends Node

var timers: Dictionary 

func insert_timer_by_name(key: String, value: Timer) -> void:
	timers[key] = value

func get_timer_by_name(key: String) -> Timer:
	return timers.get(key)

func _ready():
	for child in get_children():
		var timer: Timer = child as Timer
		assert(timer)
		insert_timer_by_name(child.name, timer)
