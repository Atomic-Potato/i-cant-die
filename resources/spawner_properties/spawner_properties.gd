class_name SpawnerProperties extends Resource

@export var entity_scene: PackedScene
@export var maximum_entities: int = 100
@export var distance_from_spawn_node: float = 225
@export var spawn_time_range: Vector2 = Vector2(1,1)
@export var health_range: Vector2 = Vector2(10,10)
@export var attack_frequnecy_range: Vector2 = Vector2(0.01,1)
@export_range(-180, 180)
var spawn_angle_range: float = 15

var current_spawn_time: float = spawn_time_range.y:
	set(v):
		current_spawn_time = clamp(v, spawn_time_range.x, spawn_time_range.y)
var current_health: float = health_range.x:
	set(v):
		current_health = clamp(v, health_range.x, health_range.y)
var current_attack_frequency: float = attack_frequnecy_range.y:
	set(v):
		current_attack_frequency = clamp(v, attack_frequnecy_range.x, attack_frequnecy_range.y)

## entities that die are added to this pool and used to be spawned again
var _spawn_pool: Array[Entity]

var spawned_entities: Array[Entity]
var _spawning_token: Funky.CancellationToken

## NOTE: this is a float so it can gradually increase with the system i have made
var spawned_count: float = 1.0

var spawn_position: Vector2
var spawn_rotation: float
## the velocity of the spawn_position (e.g. player is the spawn position, this would their velocity)
var spawn_position_velocity: Vector2

func instantiate_entity(parent: Node, ctxt: Context)-> void:
	# freeing any deleted entities from the array
	var alive_entities: Array[Entity]
	for i in range(spawned_entities.size()):
		if is_instance_valid(spawned_entities[i]): 
			alive_entities.append(spawned_entities[i])
	spawned_entities = alive_entities
	
	if spawned_entities.size() >= maximum_entities: return
	var entity: Entity = _get_instantiated_entity()
	entity.initialize(ctxt)
	entity._spawn_pool = _spawn_pool
	entity.is_alive = true
	entity.health.max_time = current_health
	entity.health.time = current_health
	entity.set_attack_frequency(current_attack_frequency)
	# NOTE: the direction is intentionally biased to be in front of the player
	var angle_range: float = deg_to_rad(
		180 if spawn_position_velocity.length() <= 0.1 else  spawn_angle_range)
	var direction: Vector2 = Vector2.from_angle(
		spawn_rotation + randf_range(-angle_range, angle_range))
	entity.get_body_node().global_position = spawn_position + direction * distance_from_spawn_node
	spawned_entities.append(entity)
	if entity.get_parent() == null:
		parent.add_child(entity)

func _get_instantiated_entity()-> Entity:
	print("In spawn pool: ", _spawn_pool.size())
	if not _spawn_pool.is_empty():
		print("... from pool")
		var entity: Entity = _spawn_pool[0]
		_spawn_pool.remove_at(0)
		return entity
	else:
		print("+++ fresh")
		return entity_scene.instantiate()

func start_spawning(parent: Node, scene_tree: SceneTree, ctxt: Context)-> void:
	if _spawning_token: return
	_spawning_token = Funky.CancellationToken.new()
	parent.add_child.call_deferred(_spawning_token)
	spawn_loop(parent, scene_tree, ctxt)

func spawn_loop(parent: Node, scene_tree: SceneTree, ctxt: Context)-> void:
	while(_spawning_token and not _spawning_token.is_canceled):
		if not parent: 
			push_warning("NO PARENT FOUND FOR THE SPANWER!!!")
			return
		for i in range(int(spawned_count)):
			instantiate_entity(parent, ctxt)
		#var spawn_time: float = randf_range(current_spawn_time - .5, current_spawn_time + .5)
		#spawn_time = clamp(spawn_time, 0, current_spawn_time + .5)
		#print(current_spawn_time)
		await scene_tree.create_timer(current_spawn_time).timeout
	if _spawning_token:
		_spawning_token.queue_free()
		_spawning_token = null

func stop_spawning()-> void:
	_spawning_token.is_canceled = true











#
