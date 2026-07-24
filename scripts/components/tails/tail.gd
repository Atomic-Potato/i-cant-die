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

## NOTE: Remember to assign this externally
var health: Health:
	set(v):
		health = v
		damage.health = health
var target: Vector2:
	set(v):
		target = v
		if target != Vector2.ZERO: 
			_on_target_set()
		else:
			_on_target_removed()

func _ready():
	if start_point:
		rope.has_startpoint = true
		rope.start_point = start_point
	detection_endpoint.monitoring = false
	detection_endpoint.monitorable = false
	pass

func _process(_delta):
	if target == Vector2.ZERO: return
	move_node.direction = detection_endpoint.global_position.direction_to(target)

func _on_target_removed()-> void:
	detection_endpoint.monitoring = false
	rope.has_endpoint = false
	rope.end_point = null

func _on_target_set()-> void:
	detection_endpoint.monitoring = true
	rope.has_endpoint = true
	rope.end_point = detection_endpoint
