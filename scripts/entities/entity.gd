class_name Entity extends Node2D

@export var health: Health

var ctxt: Context
func initialize(context: Context = null):
	self.ctxt = context

signal is_alive_changed()
var is_alive: bool = true:
	set (v):
		is_alive = v
		is_alive_changed.emit()
