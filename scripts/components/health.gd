class_name Health extends Node

@export var my_name: String = "Jeff"

@export var max_time: float = 30
@export var time: float = 10:
	set(v): 
		var old_time: float = time
		time = clampf(v, 0, max_time)
		if time != old_time: signal_time_changed.emit()
		if time < 0.1: signal_time_depleted.emit() 

signal signal_damaged
signal signal_healed
signal signal_time_changed
signal signal_time_depleted

## returns the difference from the last time 
func modify(amount: float)-> float:
	var prev_time: float = time
	time += amount
	#print("Modified health of: " + my_name + " " + str(amount))
	if amount < 0: signal_damaged.emit()
	else: signal_healed.emit()
	return prev_time - time
