class_name GameManager extends Node

var ctxt: Context
func initialize(context: Context = null)-> void:
	self.ctxt = context
	pass

func instantiate(scene: PackedScene)-> Node:
	var node: Node = scene.instantiate()
	if node.has_method("initialize"):
		node.initialize(ctxt)
	return node
