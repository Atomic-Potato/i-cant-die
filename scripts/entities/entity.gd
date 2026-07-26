class_name Entity extends Node2D

@export var health: Health

## The reference to this is given by the spawner. Append self to this instead of freeing
var _spawn_pool: Array[Entity]

var ctxt: Context
func initialize(context: Context = null):
	self.ctxt = context

signal is_alive_changed()
var is_alive: bool = true:
	set (v):
		is_alive = v
		is_alive_changed.emit()

func get_body_global_position()-> Vector2:
	return global_position

func get_body_node()-> Node2D:
	return self

func set_attack_frequency(value: float)-> bool:
	return false
