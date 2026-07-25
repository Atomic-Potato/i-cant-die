class_name Player extends Entity

const ANIM_DAMAGED: StringName = "damaged"

@export var rotation_speed: float = 10
@export_category("Logic")
@export var move: Move
@export var tails_manager: TailsManager
@export_category("Components")
@export var sprite: Sprite2D
@export var animator: AnimationPlayer

var health_upgrades: int = 0:
	set(v):
		health_upgrades = v
		Events.player.life_upgraded.emit(v)
var damage_upgrades: int = 0:
	set(v):
		damage_upgrades = v
		Events.player.damage_upgraded.emit(v)

func initialize(context: Context = null):
	super.initialize(context)
	ctxt.global_info.main_player_entity = self

func _ready():
	health.signal_time_changed.connect(func():
		Events.player.time_changed.emit(health.time)
		Events.player.damage_changed.emit(tails_manager.get_total_damage() * -1)
	)
	
	health.signal_time_depleted.connect(_commit_unalive)
	is_alive_changed.connect(func(): Events.player.is_alive_changed.emit(is_alive))
	
	tails_manager.damaged_entity.connect(func(d): Events.player.damaged_entity.emit(d))
	Events.game_info.level_changed.connect(func(lvl, max_xp): 
		if lvl > 0: tails_manager.add_tail())
	
	# upgrades
	Events.game_info.triggered_player_life_upgrade.connect(_upgrade_life)
	Events.game_info.triggered_player_damage_upgrade.connect(_upgrade_damage)
	
	# animations
	health.signal_damaged.connect(func(): animator.play(ANIM_DAMAGED))

func _process(delta):
	if not is_alive: return
	health.time -= delta
	_process_movement()
	_process_position()
	_process_rotation(delta)
	
	#if Input.is_action_pressed("attack"):
		#tails_manager.is_active = true
	#else:
		#tails_manager.is_active = false
		
	
func _process_movement():
	move.direction = ctxt.global_info.get_axis_input_direction().normalized()

var _previous_position: Vector2
func _process_position()-> void:
	Events.player.position_changed.emit(get_body_global_position())

func _process_rotation(delta: float)-> void:
	sprite.rotation = ctxt.funky.lerp_angle(
		sprite.rotation, sprite.global_position, sprite.global_position + move.direction, rotation_speed, delta)
	Events.player.rotation_changed.emit(sprite.global_rotation)
		

func _commit_unalive()-> void:
	is_alive = false
	hide()

func get_body_global_position()-> Vector2:
	return move.character_body.global_position

func get_body_node()-> Node2D:
	return move.character_body

func _upgrade_life()-> void:
	# TODO: health upgrade logic 
	health_upgrades += 1

func _upgrade_damage()-> void:
	# TODO: damage upgrade logic 
	damage_upgrades += 1

















#
