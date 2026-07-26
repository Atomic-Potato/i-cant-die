#class_name Events
extends Node

var player: PlayerEvents = PlayerEvents.new()
var game: GameEvents = GameEvents.new()
var game_info: GameInfoEvents = GameInfoEvents.new()
var ui: UserInterfaceEvents = UserInterfaceEvents.new()
var enemy: EnemyEvents = EnemyEvents.new()

class GameEvents:
	signal trigger_restart
	signal give_player_xp(amount: int)

class GameInfoEvents:
	signal level_changed(level: int, max_level_xp: int)
	signal current_level_xp_changed(xp: int)
	signal experience_changed(xp: int)
	signal upgrade_points_changed(points: int)
	signal triggered_player_life_upgrade
	signal triggered_player_damage_upgrade
	
class PlayerEvents:
	signal died
	signal position_changed(position: Vector2)
	signal rotation_changed(rotation: float)
	signal velocity_changed(velocity: Vector2)
	signal time_changed(time: float)
	signal damage_changed(damage: float)
	signal is_alive_changed(is_alive: bool)
	signal damaged_entity(damage: float)
	signal taken_damage
	signal life_upgraded(total: int)
	signal damage_upgraded(total: int)
	signal footstepped

class UserInterfaceEvents:
	signal button_player_upgrade_life_pressed
	signal button_player_upgrade_damage_pressed

class EnemyEvents:
	signal died
