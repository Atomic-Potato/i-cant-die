class_name Damage extends Node

## This should be negative, otherwise your healthing that mf
@export var damage_range: Vector2 = Vector2(-.25, -4) 
## Time between each attack 
@export var damage_interval: float = 1
@export var has_life_steal: bool = true
@export var health: Health
@export var area: Area2D

var ctxt: Context
func initialize(context: Context = null):
	self.ctxt = context

func _process(delta):
	if not area.monitoring: return
	for body: Node2D in area.get_overlapping_bodies():
		if body is Entity:
			_attack(body)
			break

var attack_token: Funky.CancellationToken
func _attack(entity: Entity)-> void:
	if not attack_token: attack_token = Funky.CancellationToken.new()
	else: return
	_attack_helper(entity)

func _attack_helper(entity: Entity)-> void:
	#print("Damaging entit: ", entity.name, " for: ", get_damage())
	var stolen_life: float = entity.health.modify(get_damage())
	health.modify(stolen_life)
	await get_tree().create_timer(damage_interval).timeout
	attack_token = null

func get_damage()-> float:
	return remap(health.time, 0, health.max_time, damage_range.x, damage_range.y)



















#
