class_name GlobalInfo extends Node

func _ready():
	_ready_delayed()
	
func _ready_delayed():
	await get_tree().create_timer(1).timeout

var _current_guid: int = -1
func get_guid()-> int:
	_current_guid += 1
	return _current_guid

var main_player_entity: Entity

## Returns axis input direction WITHOUT NORMALIZING
func get_axis_input_direction()-> Vector2:
	var direction: Vector2 = Vector2(
		Input.get_axis("left", "right"),
		Input.get_axis("up", "down")
	)
	return direction
