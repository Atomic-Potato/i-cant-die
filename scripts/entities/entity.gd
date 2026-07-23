class_name Entity extends Node

@export var health: Health

var ctxt: Context
func initialize(context: Context = null):
	self.ctxt = context
