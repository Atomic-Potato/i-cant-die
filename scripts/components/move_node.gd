class_name MoveNode extends Node

@export var speed: float = 100
@export var node: Node2D
# moves the node locally
@export var is_local: bool = false
@export var is_active: bool = true

var direction: Vector2

func _process(delta):
	if not is_active: return
	if not is_local:
		node.global_position += direction.normalized() * speed * delta
	else:
		node.position += direction.normalized() * speed * delta
