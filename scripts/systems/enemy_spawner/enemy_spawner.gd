class_name EnemySpawner extends Node

## the greater the fraction, the faster the game gets harder
@export var game_speed: float = 0.0001
@export var spawners: Array[SpawnerProperties]

var ctxt: Context
func initialize(context: Context = null):
	self.ctxt = context
	for spawner: SpawnerProperties in spawners:
		spawner.current_spawn_time = spawner.spawn_time_range.y
		spawner.current_health = spawner.health_range.x
		spawner.start_spawning(self, get_tree(), ctxt.global_info.main_player_entity, ctxt)

func _process(delta):
	for spawner: SpawnerProperties in spawners:
		spawner.current_spawn_time -= game_speed
		spawner.current_health += game_speed
