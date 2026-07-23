class_name Player extends Entity

@export_category("Logic")
@export var move: Move
@export_category("Components")
@export var sprite: Sprite2D

func _ready():
	health.signal_time_changed.connect(func():
		Events.player.time_changed.emit(health.time)
	)
	health.signal_time_depleted.connect(_commit_unalive)

func _process(delta):
	if not is_alive: return
	health.time -= delta
	_process_movement()
	_process_position()
	
func _process_movement():
	move.direction = ctxt.global_info.get_axis_input_direction().normalized()

var _previous_position: Vector2
func _process_position()-> void:
	if move.character_body.position != _previous_position:
		_previous_position = move.character_body.position
		Events.player.position_changed.emit(move.character_body.position)

func _commit_unalive()-> void:
	is_alive = false
	sprite.hide()
