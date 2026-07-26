class_name Tester extends Node

@export var _debugging_label: Label

var ctxt: Context
func initialize(context: Context = null):
	self.ctxt = context
	
	if OS.has_feature("web"):
		write('WARNING! Playing on browser can cause crashes!\nUse the windows version :)')
	
	if not (Engine.is_editor_hint() or OS.is_debug_build()): return
	DirAccess.make_dir_absolute("user://Screenshots")
	_debugging_label.text = ""
	#write('Press H for list of hax')
	
func _process(_delta):
	
	if not (Engine.is_editor_hint() or OS.is_debug_build()): return
	if Input.is_action_just_pressed("dev_screenshot"): 
		write('Capture: ' + screenshot())
	
	if Input.is_action_just_pressed('dev_hax'):
		write(_get_all_inputs())
	
	if Input.is_action_just_pressed("dev_reload_current_scene"):
		get_tree().reload_current_scene()
	
	if Input.is_action_pressed("dev_modifier"): 
		pass
	else:
		if Input.is_action_pressed("dev_give_xp"):
			Events.game.give_player_xp.emit(10)
		pass

## Returns path
func screenshot()-> String:
	var i: int = 0
	while true:
		var file_name: String = ProjectSettings.globalize_path(
			"user://Screenshots/TheAfterLight_" + str(i) + ".png")
		if FileAccess.file_exists(file_name):
			i += 1
			continue
		get_viewport().get_texture().get_image().save_png(file_name)
		print("Screenshot captured. " + file_name)
		return file_name
	return 'failed'

var _token: Funky.CancellationToken
func write(txt: String)-> void:
	if _token:  _token.is_canceled = true
	_token = Funky.CancellationToken.new()
	_write_helper(txt, _token)
	
func _write_helper(txt: String, token: Funky.CancellationToken)-> void:
	if not (Engine.is_editor_hint() or OS.is_debug_build()): return
	_debugging_label.show()
	_debugging_label.text = txt
	_debugging_label.modulate.a = 1
	await get_tree().create_timer(5).timeout
	if token.is_canceled: return
	while _debugging_label.modulate.a > 0:
		if token.is_canceled: 
			_debugging_label.modulate.a = 1
			return
		_debugging_label.modulate.a = clamp(
			_debugging_label.modulate.a - 0.01, 0, 1)
		await get_tree().physics_frame
	_debugging_label.hide()

func _get_all_inputs()-> String:
	var out: String = ""
	for action: String in InputMap.get_actions():
		if action.begins_with('ui'): continue
		out += action + ': '
		for event: InputEvent in InputMap.action_get_events(action):
			out += event.as_text() + ' '
		out += '\n'
	return out
	
