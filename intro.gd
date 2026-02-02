extends Control

var intro = 0

func _process(_delta: float) -> void:
	intro += 1
	if intro == 500:
		TransitionScreen.transition()
		await TransitionScreen.on_transition_finished
		get_tree().change_scene_to_file("res://main_menu.tscn")
