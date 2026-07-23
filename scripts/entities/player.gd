class_name Player extends Entity

@export var move: Move

func _process(delta):
	_process_movement()
	_process_position()

func _process_movement():
	move.direction = ctxt.global_info.get_axis_input_direction().normalized()

var _previous_position: Vector2
func _process_position()-> void:
	if move.character_body.position != _previous_position:
		_previous_position = move.character_body.position
		Events.player.position_changed.emit(move.character_body.position)
