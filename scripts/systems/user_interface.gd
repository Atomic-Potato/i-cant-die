class_name UserInterface extends Control

@export var label_player_time_seconds: Label
@export var label_player_time_mseconds: Label
@export var label_player_damage_seconds: Label
@export var label_player_damage_mseconds: Label

func _ready():
	Events.player.time_changed.connect(_update_player_time)
	Events.player.damage_changed.connect(_update_player_damage)

func _update_player_time(time: float):
	label_player_time_seconds.text = str(int(time))
	label_player_time_mseconds.text = "." + str(int((time - int(time)) * 10))

func _update_player_damage(time: float):
	label_player_damage_seconds.text = str(int(time))
	label_player_damage_mseconds.text = "." + str(int((time - int(time)) * 10))
