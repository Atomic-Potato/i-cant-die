class_name PlayerAnimator extends Node

@export var max_arm_distance_from_end_point: float = 27
@export_category("Components")
@export var target_left_arm: Marker2D
@export var target_right_arm: Marker2D
@export var target_move_left: MoveNode
@export var target_move_right: MoveNode
@export var target_upper_body: Marker2D
@export var endpoint_left_arm: Marker2D
@export var endpoint_right_arm: Marker2D

@export var debug_texture: Texture2D

var _left_global_node: Sprite2D = Sprite2D.new()
var _right_global_node: Sprite2D = Sprite2D.new()
var _test: Sprite2D = Sprite2D.new()

var _state_left: State
var _state_right: State
enum State{
	REACHING, PULLING
}

var player_velocity: Vector2

func _ready():
	_left_global_node.scale = Vector2(.1, .1)
	_right_global_node.scale = Vector2(.1, .1)
	#_left_global_node.texture = debug_texture
	#_right_global_node.texture = debug_texture
	_test.scale = Vector2(.025, .025)
	#_test.texture = debug_texture
	get_tree().root.add_child.call_deferred(_test)
	get_tree().root.add_child.call_deferred(_left_global_node)
	get_tree().root.add_child.call_deferred(_right_global_node)
	Events.player.velocity_changed.connect(func(v: Vector2): player_velocity = v)
	_animate()

func _animate():
	while true:
		#if player_velocity == Vector2.ZERO: 
			#await get_tree().process_frame
			#continue
		
		if _state_left == State.PULLING:
			if target_left_arm.position.distance_squared_to(endpoint_left_arm.position) \
				> pow(max_arm_distance_from_end_point, 2):
					_state_left = State.REACHING
			else:
				target_left_arm.global_position = _left_global_node.global_position
		elif _state_left == State.REACHING:
			if target_left_arm.global_position.distance_squared_to(endpoint_left_arm.global_position) < 6:
				_state_left = State.PULLING
				_left_global_node.global_position = endpoint_left_arm.global_position
				target_move_left.direction = Vector2.ZERO
				Events.player.footstepped.emit()
			else:
				target_move_left.direction = target_left_arm.global_position.direction_to(endpoint_left_arm.global_position)
		
		if _state_right == State.PULLING:
			if target_right_arm.position.distance_squared_to(endpoint_right_arm.position) \
				> pow(max_arm_distance_from_end_point, 2):
					_state_right = State.REACHING
			else:
				target_right_arm.global_position = _right_global_node.global_position
		elif _state_right == State.REACHING:
			if target_right_arm.position.distance_squared_to(endpoint_right_arm.position) < 6:
				_state_right = State.PULLING
				_right_global_node.global_position = endpoint_right_arm.global_position
				target_move_right.direction = Vector2.ZERO
				Events.player.footstepped.emit()
			else:
				target_move_right.direction = target_right_arm.global_position.direction_to(endpoint_right_arm.global_position)
		
		await get_tree().process_frame
		
	










#
