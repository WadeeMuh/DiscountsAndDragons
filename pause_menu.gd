extends Control

@onready var pause_menu: Control = $"."
var cursor

func _ready():
	# Ensure the pause menu is always processed, even when the game is paused
	pause_menu.process_mode = Node.PROCESS_MODE_ALWAYS
	
	# Instantiate the cursor and set its process mode to always
	cursor = preload("res://controller_cursor.tscn").instantiate()
	cursor.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(cursor)
	cursor.position = Vector2(576, 324)

var using_mouse = false
var using_controller = false

func _input(event: InputEvent) -> void:
	# Check for mouse movement or mouse button press
	if event is InputEventMouseMotion or event is InputEventMouseButton:
		using_mouse = true
		using_controller = false

	# Check for joystick motion or controller button press
	if event is InputEventJoypadMotion or event is InputEventJoypadButton:
		using_controller = true
		using_mouse = false

func _process(_delta):
	if Input.is_action_just_pressed('pause') and not global.menu_busy:
		pause_func()
		if not global.paused and not global.room_animation_playing:
			global.can_move = true
		
	if global.paused:
		global.can_move = false
		
	# Print the current input method (for debugging)
	if using_mouse:
		cursor.visible = false
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	elif using_controller:
		cursor.visible = true
		Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
		update_cursor_position()
	
	if global.restart == true:
		if global.paused:
			global.paused = false
			pause_menu.hide()
			restart_current_scene()
			global.restart = false

func update_cursor_position():
	# Get the joystick input for cursor movement
	var joy_motion = Vector2(
		Input.get_joy_axis(0, JoyAxis.JOY_AXIS_LEFT_X),  # Left stick horizontal
		Input.get_joy_axis(0, JoyAxis.JOY_AXIS_LEFT_Y)   # Left stick vertical
	)
	
	# Apply a deadzone to prevent drifting
	if joy_motion.length() < 0.2:
		joy_motion = Vector2.ZERO
	
	# Update the cursor position based on joystick input
	cursor.position += joy_motion * 2  # Adjust the multiplier for sensitivity

func pause_func():
	if global.paused:
		resume_game()
	else:
		pause_game()
	global.paused = !global.paused

func pause_game():
	pause_menu.show()
	Engine.time_scale = 0  # Pause physics and animations

func resume_game():
	pause_menu.hide()
	Engine.time_scale = 1  # Resume physics and animations

func _on_resume_button_pressed() -> void:
	if global.paused:
		global.paused = false
		resume_game()

func _on_restart_button_pressed() -> void:
	if global.paused:
		global.paused = false
		pause_menu.hide()
		restart_current_scene()

func _on_quit_button_pressed() -> void:
	if global.paused and not global.menu_busy:
		global.paused = false
		pause_menu.hide()
		quit_to_main_menu()

func restart_current_scene():
	Engine.time_scale = 1
	global.menu_busy = true
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().reload_current_scene()

func quit_to_main_menu():
	Engine.time_scale = 1
	global.menu_busy = true
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://main_menu.tscn")
	MenuMusic.play_menu_music()
