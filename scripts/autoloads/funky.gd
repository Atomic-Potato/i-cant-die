class_name Funky extends Node

func is_mouse_over(node: Control) -> bool:
	var local_mouse := node.get_local_mouse_position()
	return Rect2(Vector2.ZERO, node.size).has_point(local_mouse) 

var dummy_signal: Signal ## NOTE: i made this so i wouldnt create a signal each call
func write_cascading_text(label: Label, text: String,
delay: float = 0.025, cancel_token: CancellationToken = null, 
signal_on_char: Signal = dummy_signal, force_write: bool = false,
erase_delay: float = -1)-> void:
	if text == label.text and not force_write: return
	if not text.is_empty(): label.text = ''
	var index: int = 0
	
	# Writing
	while true:
		if cancel_token and cancel_token.is_canceled: return
		if text:
			label.text += text[index]
			index+=1
			if signal_on_char: signal_on_char.emit()
			if index == text.length():
				break
		else:
			if not label.text:
				break
			label.text = label.text.erase(label.text.length()-1)
			if signal_on_char: signal_on_char.emit()
		await get_tree().create_timer(delay).timeout
	
	## Erasing
	if erase_delay >= 0:
		await get_tree().create_timer(erase_delay).timeout
		if cancel_token and cancel_token.is_canceled: return
		write_cascading_text(label, '', delay, cancel_token, signal_on_char, force_write, -1)
	
	if cancel_token: cancel_token.is_job_done = true

## Returns the distance of current from target between 0 and 1
## (Do not flip the range btw)
func get_distance_from_target(current: float, target: float, range_start: float, range_end:float)-> float:
	var distance: float
	if current < target:
		distance = remap(current, range_start, target, 0, 1)
	else:
		distance = remap(current, target, range_end, 1, 0)
	return distance

## Returns angle in radians. To be used with with _process. 
func lerp_angle(current_angle: float, current_position: Vector2, target_position: Vector2, rotation_speed: float, delta: float)-> float:
	var target_rotation = (target_position - current_position).angle()
	var weight: float = 1 - exp(-rotation_speed * delta)
	return lerpf(current_angle, target_rotation, weight)

func shortest_distance_angle(start: Vector2, end: Vector2)-> float:
	return acos(deg_to_rad(start.dot(end)))

func shortest_distance_angle_lerp(start: Vector2, end: Vector2, t: float)-> Vector2:
	var angle: float = acos(deg_to_rad(start.dot(end)))

	# Interpolate between the two points using the angle
	var interpolated_point: Vector2 = Vector2(
		start[0] * cos((1 - t) * angle) + end[0] * cos(t * angle),
		start[1] * sin((1 - t) * angle) + end[1] * sin(t * angle)
	)

	return interpolated_point

func get_ticks_sec()-> float: return Time.get_ticks_msec() * 0.001



## Used to cancel coroutines
class CancellationToken extends Node:
	var is_canceled: bool = false
	var is_job_done: bool = false
	
	func CancellationToken():
		pass






#
