class_name TailsManager extends Node

@export var _initial_tails_count: int = 1
@export var _start_points_parent: Node
@export var tail_scene: PackedScene
@export var health: Health

## indicates the index of the next valid starting point
var _next_start_point: int = -1
var _start_points: Array[Marker2D]
var _tails: Array[Tail]

func _ready():
	_initialize_tails()

func _initialize_tails()-> void:
	for marker: Marker2D in _start_points_parent.get_children():
		_start_points.append(marker)
	
	if not _start_points.is_empty(): _next_start_point += 1
	else: push_error("No start point markers found!")
	
	for i in range(_initial_tails_count): add_tail()

func add_tail()-> void:
	var tail: Tail = tail_scene.instantiate()
	tail.health = health
	tail.start_point = _start_points[_next_start_point]
	_next_start_point = (_next_start_point + 1) % _start_points.size()
	self.add_child(tail)









#
