extends Area2D

@onready var player: CharacterBody2D = $".."

func _on_area_entered(_area: Area2D) -> void:
	if not global.death_animation_played:
		player.position.x -= 80
		if global.player_dmg_cooldown == 0:
			global.player_health -= 1
			global.player_dmg_cooldown = 180
			global.player_take_dmg = true
