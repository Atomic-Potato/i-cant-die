class_name Health extends Node

@export var max_time: float = 30
@export var time: float = 10:
	set(v): 
		var old_time: float = time
		time = clampf(v, 0, max_time)
		if time != old_time: signal_time_changed.emit()

signal signal_time_changed
