class_name Tail extends Node

@export var start_point: Marker2D:
	set(v):
		start_point = v
		rope.has_startpoint = true
		rope.start_point = start_point
@export var detection_endpoint: Area2D
@export var rope: RopeRenderer
@export var damage: Damage
@export var move_node: MoveNode

signal damaged_entity(damage: float)

## NOTE: Remember to assign this externally
var health: Health:
	set(v):
		health = v
		damage.health = health

## Set this to null to relax the tail
var target: Entity:
	set(v):
		target = v
		if target and target.is_alive: 
			_on_target_set()
			target.is_alive_changed.connect(
				func(): if target and not target.is_alive: _on_target_removed())
		else:
			_on_target_removed()

signal state_changed
var state: State = State.RELAXED:
	set(v):
		state = v
		state_changed.emit()

enum State{
	RELAXED, ATTACKING
}

var _offset: Vector2 

func _ready():
	if start_point:
		rope.has_startpoint = true
		rope.start_point = start_point
	detection_endpoint.monitoring = false
	detection_endpoint.monitorable = false
	_offset = Vector2(randf_range(-5, 5), randf_range(-5, 5))
	damage.damaged_entity.connect(func(d): damaged_entity.emit(d))

func _process(_delta):
	if not target or not target.is_alive: return
	move_node.direction = detection_endpoint.global_position.direction_to(
		target.get_body_global_position() + _offset)

func _on_target_removed()-> void:
	detection_endpoint.monitoring = false
	rope.has_endpoint = false
	rope.end_point = null
	state = State.RELAXED

	move_node.is_active = false
	move_node.node.position= Vector2.ZERO

func _on_target_set()-> void:
	detection_endpoint.monitoring = true
	rope.has_endpoint = true
	rope.end_point = detection_endpoint
	detection_endpoint.global_position = rope.get_end_point_position()
	state = State.ATTACKING

	move_node.is_active = true
	
