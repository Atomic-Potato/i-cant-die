class_name Damage extends Node

@export var damage: float = -.5
## Time between each attack 
@export var damage_interval: float = 1
@export var has_life_steal: bool = true
@export var health: Health
@export var area: Area2D

var ctxt: Context
func initialize(context: Context = null):
	self.ctxt = context

func _process(delta):
	for body: Node2D in area.get_overlapping_bodies():
		if body is Entity:
			attack(body)
			break

var attack_token: Funky.CancellationToken
func attack(entity: Entity)-> void:
	if not attack_token: attack_token = Funky.CancellationToken.new()
	else: return
	attack_helper(entity)

func attack_helper(entity: Entity)-> void:
	var stolen_life: float = entity.health.modify(damage)
	health.modify(stolen_life)
	await get_tree().create_timer(damage_interval).timeout
	attack_token = null
