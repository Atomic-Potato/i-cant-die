class_name Entity extends Node

@export var time: float = 10

var ctxt: Context
func initialize(context: Context = null):
	self.ctxt = context
