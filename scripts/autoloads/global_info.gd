class_name GlobalInfo extends Node

@export var initial_level_xp: int = 20
@export var xp_added_next_level: int = 10

var upgrade_points: int:
	set(v):
		upgrade_points = v
		if upgrade_points < 0: upgrade_points = 0
		Events.game_info.upgrade_points_changed.emit(upgrade_points)
var level: int:
	set(v):
		level = v
		Events.game_info.level_changed.emit(level, get_level_max_xp(level))
var experience: int:
	set(v):
		experience = v
		Events.game_info.experience_changed.emit(experience)

var current_level_xp: int:
	set(v):
		current_level_xp = v
		Events.game_info.current_level_xp_changed.emit(v)

var _current_guid: int = -1
func get_guid()-> int:
	_current_guid += 1
	return _current_guid

var main_player_entity: Entity

func _ready():
	_ready_delayed()
	Events.player.damaged_entity.connect(func(d): gain_xp())
	Events.game.give_player_xp.connect(gain_xp)
	
	Events.ui.button_player_upgrade_life_pressed.connect(func():
		if consume_upgrade_point(): Events.game_info.triggered_player_life_upgrade.emit()
	)
	Events.ui.button_player_upgrade_damage_pressed.connect(func():
		if consume_upgrade_point(): Events.game_info.triggered_player_damage_upgrade.emit()
	)
	
	
func _ready_delayed():
	await get_tree().create_timer(.1).timeout
	# NOTE: triggering the signals
	level = 0
	experience = 0
	current_level_xp = 0

## Returns axis input direction WITHOUT NORMALIZING
func get_axis_input_direction()-> Vector2:
	var direction: Vector2 = Vector2(
		Input.get_axis("left", "right"),
		Input.get_axis("up", "down")
	)
	return direction

func get_level_max_xp(level: int)-> int:
	return initial_level_xp + xp_added_next_level * level

func gain_xp(amount: int = 1)-> void:
	experience += amount
	current_level_xp += amount
	while (current_level_xp >= get_level_max_xp(level)):
		current_level_xp -= get_level_max_xp(level) # NOTE: make sure this is first
		level += 1
		upgrade_points += 1

## Returns true on success
func consume_upgrade_point()-> bool:
	if upgrade_points > 0:
		upgrade_points -= 1
		return true
	return false







#
