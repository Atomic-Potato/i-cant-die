class_name EnemySpawner extends Node

## the greater the value, the slower the game gets harder
@export var game_speed: float = 1000
## lower -> faster spawn time decrease
@export var spawn_time_multiplier: float = 10
## lower -> faster health increase
@export var health_speed_multiplier: float = 10
## lower -> faster attack_f decrease
@export var attack_frequency_change_speed: float = 10
## lower -> faster health increase
@export var spawned_count_multiplier: float = 1
## Conatins the spawner properties resources
@export var spawners_resources: Array[SpawnerProperties]

var spawners: Array[SpawnerProperties]

var ctxt: Context
func initialize(context: Context = null):
	self.ctxt = context
	
	for spawner_res: SpawnerProperties in spawners_resources:
		var spawner: SpawnerProperties = spawner_res.duplicate()
		spawners.append(spawner)
		
		spawner.current_spawn_time = spawner.spawn_time_range.y
		spawner.current_health = spawner.health_range.x
		spawner.current_attack_frequency = spawner.attack_frequnecy_range.y
		Events.player.position_changed.connect(func(p: Vector2): spawner.spawn_position = p)
		Events.player.rotation_changed.connect(func(a: float): spawner.spawn_rotation = a)
		Events.player.velocity_changed.connect(func(v: Vector2): spawner.spawn_position_velocity = v)
		spawner.start_spawning(self, get_tree(), ctxt)

func _physics_process(delta):
	for spawner: SpawnerProperties in spawners:
		spawner.current_spawn_time -= 1.0/game_speed * (1.0 / spawn_time_multiplier)
		spawner.current_health += 1.0/game_speed * (1.0 / health_speed_multiplier)
		spawner.current_attack_frequency -= (1.0/game_speed) * (1.0/attack_frequency_change_speed)
		spawner.spawned_count += 1.0/game_speed * (1.0 / spawned_count_multiplier)
		#print("Spawn: ", spawner.current_spawn_time,
			#" | Health: ", spawner.current_health,
			#" | attack_f: ", spawner.current_attack_frequency)
