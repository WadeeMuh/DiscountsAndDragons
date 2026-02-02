extends Area2D

var can_select

func _on_area_entered(_area: Area2D) -> void:
	can_select = true

func _on_area_exited(_area: Area2D) -> void:
	can_select = false

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed('controller_select') and can_select:
		set_process(false)  # Disable _process
		TransitionScreen.transition()
		await TransitionScreen.on_transition_finished
		if is_inside_tree():  # Ensure the node is still in the scene tree
			get_tree().change_scene_to_file("res://main_menu.tscn")
