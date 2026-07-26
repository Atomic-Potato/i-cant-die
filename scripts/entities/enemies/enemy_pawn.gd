class_name EnemyPawn extends Enemy

const ANIM_DAMAGED: StringName = "damaged"

@export var rotation_speed: float = 10
@export_category("Logic")
@export var move: Move

@export_category("Components")
@export var sprite: Sprite2D
@export var collider: CollisionShape2D
@export var label_time: Label
@export var animator: AnimationPlayer
@export var tails_manager: TailsManager

var target_position: Vector2



func initialize(context: Context = null):
	super.initialize(context)
	tails_manager.initialize(context)

func _ready():
	Events.player.position_changed.connect(func(position: Vector2): target_position = position)
	Events.player.is_alive_changed.connect(func(v: bool): if not v: target_position = Vector2.ZERO)
	health.signal_time_changed.connect(_update_time_label)
	health.signal_time_depleted.connect(_commit_unalive)
	
	is_alive_changed.connect(_on_revived)
	
	# animations
	health.signal_damaged.connect(func():
		animator.stop()
		animator.play(ANIM_DAMAGED))
	health.signal_time_depleted.connect(func(): Events.enemy.died.emit())

func _process(delta):
	if not is_alive: return
	health.time -= delta
	_process_movement()
	_process_rotation(delta)
	
func _process_movement():
	move.direction = (target_position - move.character_body.position).normalized()

func _update_time_label():
	if not is_alive: return
	label_time.text = str(int(health.time)) + "." + str(int((health.time - int(health.time)) * 10))

func _process_rotation(delta: float)-> void:
	sprite.rotation = ctxt.funky.lerp_angle(
		sprite.rotation, sprite.global_position, target_position, rotation_speed, delta)

func _commit_unalive()-> void:
	if not is_alive: return
	
	is_alive = false
	tails_manager.is_active = false
	collider.disabled = true
	hide()
	_spawn_pool.append(self)

func _on_revived()-> void:
	if not is_alive: return
	tails_manager.is_active = true
	collider.disabled = false
	await get_tree().create_timer(.5).timeout
	show()

func get_body_global_position()-> Vector2:
	return move.character_body.global_position

func get_body_node()-> Node2D:
	return move.character_body

func set_attack_frequency(value: float)-> bool:
	tails_manager.set_attack_frequency(value)
	return true




















#
