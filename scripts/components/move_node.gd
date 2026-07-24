class_name MoveNode extends Node

@export var speed: float = 100
@export var node: Node2D
@export var is_active: bool = true

var direction: Vector2

func _process(delta):
	if not is_active: return
	node.global_position += direction.normalized() * speed * delta
