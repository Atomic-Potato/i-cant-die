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
		Events.player.position_changed.connect(func(p: Vector2): spawner.spawn_position = p)
		Events.player.rotation_changed.connect(func(a: float): spawner.spawn_rotation = a)
		spawner.start_spawning(self, get_tree(), ctxt)

func _process(delta):
	for spawner: SpawnerProperties in spawners:
		spawner.current_spawn_time -= game_speed
		spawner.current_health += game_speed
