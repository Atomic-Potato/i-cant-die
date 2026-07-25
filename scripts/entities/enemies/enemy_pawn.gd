class_name EnemyPawn extends Enemy

const ANIM_DAMAGED: StringName = "damaged"

@export var rotation_speed: float = 10
@export_category("Logic")
@export var move: Move

@export_category("Components")
@export var sprite: Sprite2D
@export var label_time: Label
@export var animator: AnimationPlayer

var target_position: Vector2

func _ready():
	Events.player.position_changed.connect(func(position: Vector2): target_position = position)
	Events.player.is_alive_changed.connect(func(v: bool): if not v: target_position = Vector2.ZERO)
	health.signal_time_changed.connect(_update_time_label)
	health.signal_time_depleted.connect(_commit_unalive)
	
	# animations
	health.signal_damaged.connect(func(): 
		animator.stop()
		animator.play(ANIM_DAMAGED))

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
	sprite.rotation = ctxt.funky.lerp_angle(
		sprite.rotation, sprite.global_position, target_position, rotation_speed, delta)

func _commit_unalive()-> void:
	is_alive = false
	hide()
	await get_tree().create_timer(.1).timeout
	queue_free()

func get_body_global_position()-> Vector2:
	return move.character_body.global_position

func get_body_node()-> Node2D:
	return move.character_body


#
