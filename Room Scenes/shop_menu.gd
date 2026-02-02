extends StaticBody2D

@onready var controller_shop_x_input: Sprite2D = $controller_shop_X_input
@onready var controller_shop_o_input: Sprite2D = $controller_shop_O_input

@onready var buy_sfx: AudioStreamPlayer2D = $SFX/buy_sfx

func _on_attack_buy_button_pressed() -> void:
	if global.money >= 5:
		global.player_damage += 0.5
		global.money -= 5
		buy_sfx.play()

func _on_health_buy_button_pressed() -> void:
	if global.money >= 5 and global.player_health < 6:
		global.player_health += 2
		global.money -= 5
		buy_sfx.play()
		if global.player_health >= 6 and global.player_dmg_cooldown == 0:
			global.health_display_var = 0
			global.player_health = 6
		elif global.player_health == 5 and global.player_dmg_cooldown == 0:
			global.health_display_var = 1
		elif global.player_health == 4 and global.player_dmg_cooldown == 0:
			global.health_display_var = 2
		elif global.player_health == 3 and global.player_dmg_cooldown == 0:
			global.health_display_var = 3
		elif global.player_health == 2 and global.player_dmg_cooldown == 0:
			global.health_display_var = 4

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed('buy_dmg') and global.shop_is_open == true:
		if global.money >= 5:
			global.player_damage += 0.5
			global.money -= 5
			buy_sfx.play()
	elif Input.is_action_just_pressed('buy_health') and global.shop_is_open == true:
		if global.money >= 5 and global.player_health < 6:
			global.player_health += 2
			global.money -= 5
			buy_sfx.play()
			if global.player_health >= 6 and global.player_dmg_cooldown == 0:
				global.health_display_var = 0
				global.player_health = 6
			elif global.player_health == 5 and global.player_dmg_cooldown == 0:
				global.health_display_var = 1
			elif global.player_health == 4 and global.player_dmg_cooldown == 0:
				global.health_display_var = 2
			elif global.player_health == 3 and global.player_dmg_cooldown == 0:
				global.health_display_var = 3
			elif global.player_health == 2 and global.player_dmg_cooldown == 0:
				global.health_display_var = 4
