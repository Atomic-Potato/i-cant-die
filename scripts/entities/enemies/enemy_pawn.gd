class_name EnemyPawn extends Enemy

@export_category("Logic")
@export var move: Move

@export_category("Components")
@export var label_time: Label

var target_position: Vector2

func _ready():
	Events.player.position_changed.connect(func(position: Vector2): target_position = position)
	health.signal_time_changed.connect(_update_time_label)

func _process(delta):
	health.time -= delta
	_process_movement()
	
func _process_movement():
	move.direction = (target_position - move.character_body.position).normalized()

func _update_time_label():
	label_time.text = str(int(health.time)) + "." + str(int((health.time - int(health.time)) * 10))
