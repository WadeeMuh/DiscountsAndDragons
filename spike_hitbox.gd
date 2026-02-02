extends Area2D

var in_spikes = false

func _on_area_entered(_area: Area2D) -> void:
	in_spikes = true

func _on_area_exited(_area: Area2D) -> void:
	in_spikes = false

func _process(_delta: float) -> void:
	if in_spikes and global.player_dmg_cooldown == 0 and not global.is_dodging:
		global.player_health -= 1
		global.player_dmg_cooldown = 180
		global.player_take_dmg = true
