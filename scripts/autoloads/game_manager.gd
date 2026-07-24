class_name GameManager extends Node

func _ready():
	Events.game.trigger_restart.connect(restart_game)

var ctxt: Context
func initialize(context: Context = null)-> void:
	self.ctxt = context
	pass

func instantiate(scene: PackedScene)-> Node:
	var node: Node = scene.instantiate()
	if node.has_method("initialize"):
		node.initialize(ctxt)
	return node

func restart_game():
	get_tree().reload_current_scene()
