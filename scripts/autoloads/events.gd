#class_name Events
extends Node

var player: PlayerEvents = PlayerEvents.new()
var game: GameEvents = GameEvents.new()

class GameEvents:
	signal trigger_restart
	
class PlayerEvents:
	signal position_changed(position: Vector2)
	signal rotation_changed(rotation: float)
	signal time_changed(time: float)
	signal damage_changed(damage: float)
	signal is_alive_changed(is_alive: bool)
