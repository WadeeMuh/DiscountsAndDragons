extends Control

@onready var panel: Panel = $Panel

var difficulty_selection: int = 0
var cursor

func _on_quit_button_pressed() -> void:
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().quit()

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://difficulty_selection.tscn")

func _ready() -> void:
	MenuMusic.play_menu_music()  # Play music when the main menu loads

	cursor = preload("res://controller_cursor.tscn").instantiate()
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

func _process(_delta: float) -> void:
	if global.play_menu_music:
		MenuMusic.play_menu_music()  # Play music if the global flag is set
		global.play_menu_music = false

	if using_mouse:
		cursor.visible = false
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	elif using_controller:
		cursor.visible = true
		Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)

func _on_credits_button_pressed() -> void:
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://credits.tscn")
