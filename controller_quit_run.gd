extends Area2D

var can_select
@onready var pause_menu: Control = $".."

func _on_area_entered(_area: Area2D) -> void:
	can_select = true

func _on_area_exited(_area: Area2D) -> void:
	can_select = false

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed('controller_select') and can_select:
		if global.paused and not global.menu_busy:
			global.paused = false
			pause_menu.hide()
			Engine.time_scale = 1
			TransitionScreen.transition()
			await TransitionScreen.on_transition_finished
			get_tree().change_scene_to_file("res://main_menu.tscn")
			MenuMusic.play_menu_music()
