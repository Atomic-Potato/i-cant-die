class_name Move extends Node

@export var speed: float = 100
@export var character_body: CharacterBody2D
@export var is_active: bool = true

var direction: Vector2

func _process(delta):
	if not is_active: return
	character_body.velocity = direction.normalized() * speed
	character_body.move_and_slide()
