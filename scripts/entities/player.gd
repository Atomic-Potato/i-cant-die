class_name Player extends Entity

const ANIM_DAMAGED: StringName = "damaged"

@export var rotation_speed: float = 10

@export_category("Upgrades")
@export var health_added_upgrade: float = 2.5
@export var damage_frequency_reduction_upgrade: float = -.025
## Each how many levels for the player to gain a new tail
@export var tail_frequency_by_level: int = 2
@export_category("Logic")
@export var move: Move
@export var tails_manager: TailsManager
@export_category("Components")
@export var sprite: Sprite2D
@export var animator: AnimationPlayer

## idk man, but i use to count up to tail_frequency_by_level before adding a tail
var _current_tail_add_level: int = 0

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
	
	health.signal_damaged.connect(func(): Events.player.taken_damage.emit())
	health.signal_time_depleted.connect(_commit_unalive)
	is_alive_changed.connect(func(): Events.player.is_alive_changed.emit(is_alive))
	
	tails_manager.damaged_entity.connect(func(d): Events.player.damaged_entity.emit(d))
	Events.game_info.level_changed.connect(func(lvl, max_xp): 
		if lvl > 0:
			_current_tail_add_level += 1
			if _current_tail_add_level >= tail_frequency_by_level:
				tails_manager.add_tail()
				_current_tail_add_level = 0
	)
	
	# upgrades
	Events.game_info.triggered_player_life_upgrade.connect(_upgrade_life)
	Events.game_info.triggered_player_damage_upgrade.connect(_upgrade_damage)
	
	# animations
	health.signal_damaged.connect(func(): 
		animator.stop()
		animator.play(ANIM_DAMAGED))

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
	Events.player.velocity_changed.emit(move.character_body.velocity)

var _previous_position: Vector2
func _process_position()-> void:
	Events.player.position_changed.emit(get_body_global_position())

func _process_rotation(delta: float)-> void:
	if move.direction != Vector2.ZERO:
		sprite.rotation = ctxt.funky.lerp_angle(
			sprite.rotation, sprite.global_position, sprite.global_position + move.direction, rotation_speed, delta)
		#sprite.rotation = ctxt.funky.shortest_distance_angle_lerp(
			#sprite.global_transform.x, move.direction, delta).angle()
	Events.player.rotation_changed.emit(sprite.global_rotation)
		

func _commit_unalive()-> void:
	is_alive = false
	hide()
	Events.player.died.emit()

func get_body_global_position()-> Vector2:
	return move.character_body.global_position

func get_body_node()-> Node2D:
	return move.character_body

func _upgrade_life()-> void:
	health_upgrades += 1
	health.max_time += health_added_upgrade

func _upgrade_damage()-> void:
	damage_upgrades += 1
	tails_manager.modify_attack_frequency(damage_frequency_reduction_upgrade)

















#
