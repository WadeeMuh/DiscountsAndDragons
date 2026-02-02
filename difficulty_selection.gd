extends Control

@onready var shopper_label: Label = $shopper_label
@onready var knight_label: Label = $knight_label
@onready var dragon_label: Label = $dragon_label
var cursor

func _process(_delta: float) -> void:
	if global.play_menu_music:
		MenuMusic.play_menu_music()
		global.play_menu_music = false
	
	if global.difficulty == 1:
		shopper_label.visible = true
		knight_label.visible = false
		dragon_label.visible = false
	elif global.difficulty == 2:
		shopper_label.visible = false
		knight_label.visible = true
		dragon_label.visible = false
	elif global.difficulty == 3:
		shopper_label.visible = false
		knight_label.visible = false
		dragon_label.visible = true
		
	if global.difficulty == 4:
		global.difficulty = 1
	elif global.difficulty == 0:
		global.difficulty = 3
		
	if using_mouse:
		cursor.visible = false
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	elif using_controller:
		cursor.visible = true
		Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
		
	if Input.is_action_just_pressed('next_dif'):
		if global.can_change_dif == true:
			global.difficulty += 1
	elif Input.is_action_just_pressed('prev_dif'):
		if global.can_change_dif == true:
			global.difficulty -= 1

func _on_next_button_pressed() -> void:
	if global.can_change_dif == true:
		global.difficulty += 1

func _on_prev_button_pressed() -> void:
	if global.can_change_dif == true:
		global.difficulty -= 1

func _on_start_button_pressed() -> void:
	global.can_change_dif = false
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://game.tscn")

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")
	
func _ready() -> void:
	cursor = preload("res://controller_cursor.tscn").instantiate()
	add_child(cursor)
	cursor.position = Vector2(576, 324)
	
	global.can_change_dif = true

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
