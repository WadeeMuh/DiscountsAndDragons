extends Node

var difficulty: int = 1
# shopper (easy), knight (medium), dragon (hard)

var health_display_var = null

var money = 0
var money_chance

func _process(_delta: float) -> void:
	if difficulty == 1:
		money_chance = 0.6
	elif difficulty == 2:
		money_chance = 0.5
	elif difficulty == 3:
		money_chance = 0.4

var shop_is_open = false

var player_health = 6
var player_dmg_cooldown = 0
var player_damage: float = 1.0

var idle_var = null

var can_move: bool = true
var is_dodging: bool = false
var death_animation_played: bool = false

var room_animation_playing: bool = false

var enemy_transform: bool = true

var enemies_killed: int = 0

var start_dragon = true
var dragon_transform = false
var dragon_has_transformed = null
var dragon_has_died = false

var dragon_can_continue = false

var remove_darkness = false

var can_select = false

var paused = false

var restart = false

var player_take_dmg = false
var can_shoot = true

var can_change_dif = true

var play_menu_music = false

var finish_list = false

var finish_game = false

var menu_busy = false
