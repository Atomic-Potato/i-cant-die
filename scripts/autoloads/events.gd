#class_name Events
extends Node

var player: PlayerEvents = PlayerEvents.new()
var game: GameEvents = GameEvents.new()
var game_info: GameInfoEvents = GameInfoEvents.new()

class GameEvents:
	signal trigger_restart

class GameInfoEvents:
	signal level_changed(level: int, max_level_xp: int)
	signal current_level_xp_changed(xp: int)
	signal experience_changed(xp: int)
	
class PlayerEvents:
	signal position_changed(position: Vector2)
	signal rotation_changed(rotation: float)
	signal time_changed(time: float)
	signal damage_changed(damage: float)
	signal is_alive_changed(is_alive: bool)
	signal damaged_entity(damage: float)
