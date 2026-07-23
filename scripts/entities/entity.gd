class_name Entity extends Node2D

@export var health: Health

var is_alive: bool = true

var ctxt: Context
func initialize(context: Context = null):
	self.ctxt = context
