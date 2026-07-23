class_name EnemyPawn extends Enemy

@export var move: Move

var target_position: Vector2

func _ready():
	Events.player.position_changed.connect(func(position: Vector2): target_position = position)

func _process(delta):
	_process_movement()

func _process_movement():
	move.direction = (target_position - move.character_body.position).normalized()
