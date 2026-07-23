class_name EnemyPawn extends Enemy

@export var rotation_speed: float = 10
@export_category("Logic")
@export var move: Move

@export_category("Components")
@export var sprite: Sprite2D
@export var label_time: Label

var target_position: Vector2

func _ready():
	Events.player.position_changed.connect(func(position: Vector2): target_position = position)
	health.signal_time_changed.connect(_update_time_label)

func _process(delta):
	if not is_alive: return
	health.time -= delta
	_process_movement()
	_process_rotation(delta)
	
func _process_movement():
	move.direction = (target_position - move.character_body.position).normalized()

func _update_time_label():
	label_time.text = str(int(health.time)) + "." + str(int((health.time - int(health.time)) * 10))

func _process_rotation(delta: float)-> void:
	var target_rotation = (target_position - sprite.global_position).angle()
	var weight: float = 1 - exp(-rotation_speed * delta)
	sprite.rotation = lerpf(sprite.rotation, target_rotation, weight)








#
