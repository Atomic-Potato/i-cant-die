class_name EnemySpawner extends Node

## the greater the value, the slower the game gets harder
@export var game_speed: float = 1000
@export var attack_frequency_change_speed: float = 10
@export var spawners: Array[SpawnerProperties]

var ctxt: Context
func initialize(context: Context = null):
	self.ctxt = context
	for spawner: SpawnerProperties in spawners:
		spawner.current_spawn_time = spawner.spawn_time_range.y
		spawner.current_health = spawner.health_range.x
		spawner.current_attack_frequency = spawner.attack_frequnecy_range.y
		Events.player.position_changed.connect(func(p: Vector2): spawner.spawn_position = p)
		Events.player.rotation_changed.connect(func(a: float): spawner.spawn_rotation = a)
		Events.player.velocity_changed.connect(func(v: Vector2): spawner.spawn_position_velocity = v)
		#spawner.start_spawning(self, get_tree(), ctxt)

func _process(delta):
	for spawner: SpawnerProperties in spawners:
		spawner.current_spawn_time -= 1.0/game_speed
		spawner.current_health += 1.0/game_speed
		spawner.current_attack_frequency -= (1.0/game_speed) * (1.0/attack_frequency_change_speed)
