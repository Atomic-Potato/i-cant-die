class_name UserInterface extends Control

const ANIM_GAME_START: StringName = "game_start"
const ANIM_GAME_END: StringName = "game_end"

@export var animator: AnimationPlayer
@export var label_player_time_seconds: Label
@export var label_player_time_mseconds: Label
@export var label_player_damage_seconds: Label
@export var label_player_damage_mseconds: Label

func _ready():
	Events.player.time_changed.connect(_update_player_time)
	Events.player.damage_changed.connect(_update_player_damage)
	
	# animations
	animator.play(ANIM_GAME_START)
	Events.player.is_alive_changed.connect(func(v: bool): if not v: animator.play(ANIM_GAME_END))

func _update_player_time(time: float):
	label_player_time_seconds.text = str(int(time))
	label_player_time_mseconds.text = "." + str(int((time - int(time)) * 10))

func _update_player_damage(time: float):
	label_player_damage_seconds.text = str(int(time))
	label_player_damage_mseconds.text = "." + str(int((time - int(time)) * 10))

func _trigger_game_restart()-> void:
	Events.game.trigger_restart.emit()














#
