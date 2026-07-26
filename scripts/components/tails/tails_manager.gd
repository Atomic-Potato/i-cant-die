class_name TailsManager extends Node2D

@export var _initial_tails_count: int = 1
@export var _start_points_parent: Node
@export var _area_of_attack: Area2D
@export var health: Health
@export var tail_scene: PackedScene
@export var has_signular_target: bool

var is_active: bool = true:
	set(v):
		is_active = v
		_area_of_attack.monitoring = v
		if not is_active: 
			_relax_tails()

signal damaged_entity(damage: float)

## indicates the index of the next valid starting point
var _next_start_point: int = -1
var _start_points: Array[Marker2D]
var _tails: Array[Tail]

var _attacked_entities: Array[Entity]
## Used when has_signular_target = true
var _attacked_entity: Entity

var is_initialized: bool
var ctxt: Context
func initialize(context: Context = null):
	if is_initialized: return
	is_initialized = true
	self.ctxt = context
	is_active = true
	_area_of_attack.monitorable = false
	_initialize_tails()

func _process(delta):
	if not _area_of_attack.monitoring: 
		if not _attacked_entities.is_empty(): _clear_all_attacks()
		return
	
	if not has_signular_target:
		# Detecting entities
		var detected_entities: Array[Entity]
		for body: Node2D in _area_of_attack.get_overlapping_bodies():
			body = body.get_parent()
			if body is Entity:
				if body.is_alive:
					detected_entities.append(body)
		
		# Removing attacked entities that are not detected and not aive
		var new_attacked: Array[Entity] = _attacked_entities.duplicate()
		for attacked: Entity in _attacked_entities:
			if not attacked.is_alive: 
				new_attacked.remove_at(new_attacked.find(attacked))
				continue
			if detected_entities.find(attacked) == -1:
				new_attacked.remove_at(new_attacked.find(attacked))
				_relax_tails_on_entity(attacked)
		_attacked_entities = new_attacked
		
		
		# remove attacked entities from the detected entities
		for attacked: Entity in _attacked_entities: 
			detected_entities.remove_at(detected_entities.find(attacked))
		
		# attack the newly detected entities
		if not detected_entities.is_empty():
			var tail: Tail = _get_available_tail()
			if tail:
				detected_entities.sort_custom(_get_closest_to_aoe)
			while(tail and not detected_entities.is_empty()):
				tail.target = detected_entities[0]
				_attacked_entities.append(detected_entities[0])
				detected_entities.remove_at(0)
				tail = _get_available_tail()
		
		#print("attacked_entities: ", str(_attacked_entities.size()))
		# if there is any tail that remains, assign them randomly
		if not _attacked_entities.is_empty():
			var tail: Tail = _get_available_tail()
			while(tail):
				tail.target = _attacked_entities[randi_range(0, _attacked_entities.size()-1)]
				tail = _get_available_tail()
	else:
		var bodies: Array[Node2D] = _area_of_attack.get_overlapping_bodies()
		if not bodies.is_empty():
			var body: Node2D = bodies[0].get_parent()
			if body is Entity and body.is_alive:
				# assign all tails
				var tail: Tail = _get_available_tail()
				while(tail):
					tail.target = body
					tail = _get_available_tail()
			else:
				_relax_tails()
		else:
			_relax_tails()
func _find_all_markers(node: Node)-> void:
	for n in node.get_children(true):
		_find_all_markers(n)
	if node is Marker2D:
		_start_points.append(node)

func _initialize_tails()-> void:
	_find_all_markers(_start_points_parent)
	_start_points.shuffle()
	if not _start_points.is_empty(): _next_start_point += 1
	else: push_error("No start point markers found!")
	
	for i in range(_initial_tails_count): add_tail()

func add_tail()-> void:
	var tail: Tail = tail_scene.instantiate()
	tail.health = health
	tail.start_point = _start_points[_next_start_point]
	_next_start_point = (_next_start_point + 1) % _start_points.size()
	self.add_child(tail)
	_tails.append(tail)
	
	tail.damaged_entity.connect(func(d): damaged_entity.emit(d))

func _get_available_tail()-> Tail:
	for tail: Tail in _tails:
		if tail.state == Tail.State.RELAXED: return tail
	return null

func _relax_tails_on_entity(entity: Entity)-> void:
	for tail: Tail in _tails:
		if tail.target == entity: tail.target = null
	pass

func _relax_tails()-> void:
	for tail: Tail in _tails:
		tail.target = null
	pass

func _get_closest_to_aoe(a, b) -> bool:
	if a.position.distance_squared_to(_area_of_attack.global_position) \
		< b.position.distance_squared_to(_area_of_attack.global_position):
		return true
	return false

## returns total damage per second
func get_total_damage()-> float:
	var total: float
	if not _tails.is_empty(): 
		total = (_tails[0].damage.get_damage() / _tails[0].damage.damage_interval) * _tails.size()
	return total

func modify_attack_frequency(amount_added: float)-> void:
	for tail: Tail in _tails:
		tail.damage.damage_interval += amount_added

func set_attack_frequency(value: float)-> void:
	for tail: Tail in _tails:
		tail.damage.damage_interval = value

func _clear_all_attacks()-> void:
	for attacked: Entity in _attacked_entities:
		_relax_tails_on_entity(attacked)
	_attacked_entities.clear()


#
