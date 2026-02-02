extends Area2D

func _ready():
	area_entered.connect(_on_area_entered)
	
func _on_area_entered(area):
	if global.player_dmg_cooldown == 0 and global.is_dodging == false:
		area.queue_free()
		global.player_health -= 1
		global.player_dmg_cooldown = 180
		global.player_take_dmg = true
