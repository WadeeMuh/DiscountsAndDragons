extends Control

var cursor

func _ready() -> void:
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
	if using_mouse:
		cursor.visible = false
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	elif using_controller:
		cursor.visible = true
		Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)

func _on_back_button_pressed() -> void:
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://main_menu.tscn")
