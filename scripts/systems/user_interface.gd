class_name UserInterface extends Control

const ANIM_GAME_START: StringName = "game_start"
const ANIM_GAME_END: StringName = "game_end"

@export var animator: AnimationPlayer
@export var label_player_time_seconds: Label
@export var label_player_time_mseconds: Label
@export var label_player_damage_seconds: Label
@export var label_player_damage_mseconds: Label
@export var label_level: Label
@export var label_xp: Label
@export var level_bar: VSlider
@export var label_upgrade_points: Label
@export var button_life_upgrade: Button
@export var button_damage_upgrade: Button
@export var life_upgrade_icons_parent: Control
@export var damage_upgrade_icons_parent: Control
@export var upgrade_icon_scene: PackedScene

func _ready():
	Events.player.time_changed.connect(_update_player_time)
	Events.player.damage_changed.connect(_update_player_damage)
	
	Events.game_info.current_level_xp_changed.connect(_update_player_level_xp)
	Events.game_info.level_changed.connect(_update_player_level)
	Events.game_info.experience_changed.connect(_update_player_xp)
	
	# upgrades
	button_damage_upgrade.disabled = true
	button_life_upgrade.disabled = true
	Events.game_info.upgrade_points_changed.connect(_update_upgrade_buttons)
	button_damage_upgrade.pressed.connect(func(): Events.ui.button_player_upgrade_damage_pressed.emit())
	button_life_upgrade.pressed.connect(func(): Events.ui.button_player_upgrade_life_pressed.emit())
	Events.player.life_upgraded.connect(
		func(total: int): _add_upgrade_point_icon(life_upgrade_icons_parent, total))
	Events.player.damage_upgraded.connect(
		func(total: int): _add_upgrade_point_icon(damage_upgrade_icons_parent, total))
	
	# animations
	animator.play(ANIM_GAME_START)
	Events.player.is_alive_changed.connect(func(v: bool): if not v: animator.play(ANIM_GAME_END))

func _update_player_time(time: float):
	label_player_time_seconds.text = str(int(time))
	label_player_time_mseconds.text = "." + str(int((time - int(time)) * 10))

func _update_player_damage(time: float):
	label_player_damage_seconds.text = str(int(time))
	label_player_damage_mseconds.text = "." + str(int((time - int(time)) * 10))

func _update_player_level(level: int, max_xp: int)-> void:
	label_level.text = str(level)
	level_bar.max_value = max_xp

func _update_player_level_xp(xp: int)-> void:
	level_bar.value = xp

func _update_player_xp(xp: int)-> void:
	label_xp.text = str(xp)

func _trigger_game_restart()-> void:
	Events.game.trigger_restart.emit()

func _update_upgrade_buttons(points: int)-> void:
	if points == 0:
		label_upgrade_points.text = ''
		button_damage_upgrade.disabled = true
		button_life_upgrade.disabled = true
	else:
		label_upgrade_points.text = str(points)
		button_damage_upgrade.disabled = false
		button_life_upgrade.disabled = false

func _add_upgrade_point_icon(parent: Control, total: int)-> void:
	for child: Node in parent.get_children():
		child.queue_free()
	for i in range(total):
		parent.add_child(upgrade_icon_scene.instantiate())










#
