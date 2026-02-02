extends Node2D

# lists full of room scene variables
var room_list = []

var room1_animation_list = []
var room2_animation_list = []

var dragon_arena_animation_list = []

# variables that track the room animations
var room1_counter = 0
var room2_counter = 0
var room3_counter = 0

var room4_counter = 0
var room5_counter = 0
var room6_counter = 0

var room7_counter = 0
var room8_counter = 0
var room9_counter = 0

var dragon_arena_counter = 0

var dragon_music_has_played = false

# variables that check if the room animations have played yet
var room1_animation_check = false
var room2_animation_check = false
var room3_animation_check = false

var room4_animation_check = false
var room5_animation_check = false
var room6_animation_check = false

var room7_animation_check = false
var room8_animation_check = false
var room9_animation_check = false

var dragon_arena_animation_check = false

# list full of enemy scene variables
var enemy_list = []

# declaring the enemies so that they can be used in multiple functions
var enemy1 = null
var enemy2 = null
var enemy3 = null
var enemy4 = null

var enemy5 = null
var enemy6 = null
var enemy7 = null
var enemy8 = null

var enemy9 = null
var enemy10 = null
var enemy11 = null
var enemy12 = null

var enemy13 = null
var enemy14 = null
var enemy15 = null
var enemy16 = null

var enemy17 = null
var enemy18 = null
var enemy19 = null
var enemy20 = null

var enemy21 = null
var enemy22 = null
var enemy23 = null
var enemy24 = null

var enemy25 = null
var enemy26 = null
var enemy27 = null
var enemy28 = null

var enemy29 = null
var enemy30 = null
var enemy31 = null
var enemy32 = null

var enemy33 = null
var enemy34 = null
var enemy35 = null
var enemy36 = null

var dragon = null

var enemy1_random_number = int(randf_range(0, 3))
var enemy2_random_number = int(randf_range(0, 3))
var enemy3_random_number = int(randf_range(0, 3))
var enemy4_random_number = int(randf_range(0, 3))

var enemy5_random_number = int(randf_range(0, 3))
var enemy6_random_number = int(randf_range(0, 3))
var enemy7_random_number = int(randf_range(0, 3))
var enemy8_random_number = int(randf_range(0, 3))

var enemy9_random_number = int(randf_range(0, 3))
var enemy10_random_number = int(randf_range(0, 3))
var enemy11_random_number = int(randf_range(0, 3))
var enemy12_random_number = int(randf_range(0, 3))

var enemy13_random_number = int(randf_range(0, 3))
var enemy14_random_number = int(randf_range(0, 3))
var enemy15_random_number = int(randf_range(0, 3))
var enemy16_random_number = int(randf_range(0, 3))

var enemy17_random_number = int(randf_range(0, 3))
var enemy18_random_number = int(randf_range(0, 3))
var enemy19_random_number = int(randf_range(0, 3))
var enemy20_random_number = int(randf_range(0, 3))

var enemy21_random_number = int(randf_range(0, 3))
var enemy22_random_number = int(randf_range(0, 3))
var enemy23_random_number = int(randf_range(0, 3))
var enemy24_random_number = int(randf_range(0, 3))

var enemy25_random_number = int(randf_range(0, 3))
var enemy26_random_number = int(randf_range(0, 3))
var enemy27_random_number = int(randf_range(0, 3))
var enemy28_random_number = int(randf_range(0, 3))

var enemy29_random_number = int(randf_range(0, 3))
var enemy30_random_number = int(randf_range(0, 3))
var enemy31_random_number = int(randf_range(0, 3))
var enemy32_random_number = int(randf_range(0, 3))

var enemy33_random_number = int(randf_range(0, 3))
var enemy34_random_number = int(randf_range(0, 3))
var enemy35_random_number = int(randf_range(0, 3))
var enemy36_random_number = int(randf_range(0, 3))

# variables that represent the main room scenes
var room1 = null
var room1_2 = null
var room1_3 = null
var room1_4 = null
var room1_5 = null
var room1_6 = null
var room1_7 = null

var room2 = null
var room2_2 = null
var room2_3 = null
var room2_4 = null
var room2_5 = null
var room2_6 = null
var room2_7 = null

var room3 = null

var room4 = null

var room5 = null

var room6 = null

var room7 = null

var room8 = null

var room9 = null

var shop = null
var shop2 = null
var shop3 = null

var dragon_arena = null
var dragon_arena2 = null
var dragon_arena3 = null
var dragon_arena4 = null
var dragon_arena5 = null
var dragon_arena6 = null
var dragon_arena7 = null

var battle_finished = false

# random variables that choose the rooms from the list
var room1_random_number = int(randf_range(0, 2))
var room2_random_number = int(randf_range(0, 2))
var room3_random_number = int(randf_range(0, 2))

var room4_random_number = int(randf_range(0, 2))
var room5_random_number = int(randf_range(0, 2))
var room6_random_number = int(randf_range(0, 2))

var room7_random_number = int(randf_range(0, 2))
var room8_random_number = int(randf_range(0, 2))
var room9_random_number = int(randf_range(0, 2))

# variables for barrier movement
var barrier_set = false
var barrier_moves: int = 0

var previous_enemies_killed: int = 0

var dragon_start_animation_counter = 0
var dragon_start_animation_is_playing = false

var dragon_moved = false
var dragon_spawned = false
var camera_follow_dragon = false
var dragon_pos_attained = false

var game_complete = false

# variable for the player
@onready var player: CharacterBody2D = $Player

# timers for the rooms
@onready var room1_timer: Timer = $room_timers/room1_timer
@onready var room2_timer: Timer = $room_timers/room2_timer
@onready var room3_timer: Timer = $room_timers/room3_timer

@onready var room4_timer: Timer = $room_timers/room4_timer
@onready var room5_timer: Timer = $room_timers/room5_timer
@onready var room6_timer: Timer = $room_timers/room6_timer

@onready var room7_timer: Timer = $room_timers/room7_timer
@onready var room8_timer: Timer = $room_timers/room8_timer
@onready var room9_timer: Timer = $room_timers/room9_timer

@onready var dragon_arena_timer: Timer = $room_timers/dragon_arena_timer

# variable for the invisible barrier
@onready var room_barrier: TileMapLayer = $room_barrier

# variable for the camera
@onready var camera: Camera2D = $CanvasLayer/Camera2D

# variable for the money label
@onready var money_label: Label = $CanvasLayer/Camera2D/money_label

@onready var music: AudioStreamPlayer2D = $Player/music

@onready var transform_sfx: AudioStreamPlayer2D = $Player/transform_sfx

@onready var room_animation_boundary: StaticBody2D = $room_animation_boundary

@onready var shopping_list: AnimatedSprite2D = $CanvasLayer/Camera2D/shopping_list

# variables for the room scenes
@export var room1_scene: PackedScene
@export var room1_2scene: PackedScene
@export var room1_3scene: PackedScene
@export var room1_4scene: PackedScene
@export var room1_5scene: PackedScene
@export var room1_6scene: PackedScene
@export var room1_7scene: PackedScene

@export var room2_scene: PackedScene
@export var room2_2scene: PackedScene
@export var room2_3scene: PackedScene
@export var room2_4scene: PackedScene
@export var room2_5scene: PackedScene
@export var room2_6scene: PackedScene
@export var room2_7scene: PackedScene

@export var room3_scene: PackedScene

@export var shop_scene: PackedScene
@export var shop2_scene: PackedScene
@export var shop3_scene: PackedScene

@export var dragon_arena_scene: PackedScene
@export var dragon_arena2_scene: PackedScene
@export var dragon_arena3_scene: PackedScene
@export var dragon_arena4_scene: PackedScene
@export var dragon_arena5_scene: PackedScene
@export var dragon_arena6_scene: PackedScene
@export var dragon_arena7_scene: PackedScene

# variables for the enemy scenes
@export var knight_scene: PackedScene
@export var assassin_scene: PackedScene
@export var witch_scene: PackedScene

@export var dragon_scene: PackedScene

func _ready():
	MenuMusic.stop_menu_music()
	
	# adding each main room scene to the list to be randomly selected
	room_list.append(room1_scene)
	room_list.append(room2_scene)
	room_list.append(room3_scene)
	
	room1_animation_list.append(room1_2scene)
	room1_animation_list.append(room1_3scene)
	room1_animation_list.append(room1_4scene)
	room1_animation_list.append(room1_5scene)
	room1_animation_list.append(room1_6scene)
	room1_animation_list.append(room1_7scene)
	
	room2_animation_list.append(room2_2scene)
	room2_animation_list.append(room2_3scene)
	room2_animation_list.append(room2_4scene)
	room2_animation_list.append(room2_5scene)
	room2_animation_list.append(room2_6scene)
	room2_animation_list.append(room2_7scene)
	
	dragon_arena_animation_list.append(dragon_arena2_scene)
	dragon_arena_animation_list.append(dragon_arena3_scene)
	dragon_arena_animation_list.append(dragon_arena4_scene)
	dragon_arena_animation_list.append(dragon_arena5_scene)
	dragon_arena_animation_list.append(dragon_arena6_scene)
	dragon_arena_animation_list.append(dragon_arena7_scene)
	
	# adding each enemy scene to the list to be randomly selected
	enemy_list.append(knight_scene)
	enemy_list.append(assassin_scene)
	enemy_list.append(witch_scene)
	set_rooms()
	set_enemies()

	room1_timer.start()
	room2_timer.start()
	room3_timer.start()
	
	room4_timer.start()
	room5_timer.start()
	room6_timer.start()
	
	room7_timer.start()
	room8_timer.start()
	room9_timer.start()
	
	dragon_arena_timer.start()
	
	dragon_arena_continued = preload("res://Room Scenes/dragon_arena_continued.tscn").instantiate()
	
	# setting variable values for restarting
	global.money = 0
	global.enemies_killed = 0
	global.player_health = 6
	global.idle_var = 'd'
	global.health_display_var = null
	global.paused = false
	global.shop_is_open = false
	global.player_dmg_cooldown = 0
	global.player_damage = 1.0
	global.can_move = true
	global.is_dodging = false
	global.death_animation_played = false
	global.enemy_transform = true
	global.start_dragon = true
	global.dragon_transform = false
	global.dragon_has_transformed = null
	global.dragon_has_died = false
	global.dragon_can_continue = false
	global.remove_darkness = false
	global.can_select = false
	global.paused = false
	global.restart = false
	global.player_take_dmg = false
	global.can_shoot = true
	global.finish_list = false
	global.menu_busy = false
	
# function that sets up the rooms randomly
func set_rooms() -> void:
	# instantiating each room scene
	room1 = room_list[room1_random_number].instantiate()
	room2 = room_list[room2_random_number].instantiate()
	room3 = room_list[room3_random_number].instantiate()
	
	shop = shop_scene.instantiate()
	
	room4 = room_list[room4_random_number].instantiate()
	room5 = room_list[room5_random_number].instantiate()
	room6 = room_list[room6_random_number].instantiate()
	
	shop2 = shop2_scene.instantiate()
	
	room7 = room_list[room7_random_number].instantiate()
	room8 = room_list[room8_random_number].instantiate()
	room9 = room_list[room9_random_number].instantiate()
	
	shop3 = shop3_scene.instantiate()
	
	dragon_arena = dragon_arena_scene.instantiate()
	
	add_child(room1)
	add_child(room2)
	add_child(room3)
	
	add_child(shop)
	
	add_child(room4)
	add_child(room5)
	add_child(room6)
	
	add_child(shop2)
	
	add_child(room7)
	add_child(room8)
	add_child(room9)
	
	add_child(shop3)
	
	add_child(dragon_arena)
	
	room1.position = Vector2(0, 0)
	room2.position = Vector2(384, 0)
	room3.position = Vector2(768, 0)
	
	shop.position = Vector2(1152, 0)
	
	room4.position = Vector2(1536, 0)
	room5.position = Vector2(1920, 0)
	room6.position = Vector2(2304, 0)
	
	shop2.position = Vector2(2688, 0)
	
	room7.position = Vector2(3072, 0)
	room8.position = Vector2(3456, 0)
	room9.position = Vector2(3840, 0)
	
	shop3.position = Vector2(4224, 0)
	
	dragon_arena.position = Vector2(1744, -480)

func set_enemies() -> void:
	enemy1 = enemy_list[enemy1_random_number].instantiate()
	enemy2 = enemy_list[enemy2_random_number].instantiate()
	enemy3 = enemy_list[enemy3_random_number].instantiate()
	enemy4 = enemy_list[enemy4_random_number].instantiate()
	
	enemy5 = enemy_list[enemy5_random_number].instantiate()
	enemy6 = enemy_list[enemy6_random_number].instantiate()
	enemy7 = enemy_list[enemy7_random_number].instantiate()
	enemy8 = enemy_list[enemy8_random_number].instantiate()
	
	enemy9 = enemy_list[enemy9_random_number].instantiate()
	enemy10 = enemy_list[enemy10_random_number].instantiate()
	enemy11 = enemy_list[enemy11_random_number].instantiate()
	enemy12 = enemy_list[enemy12_random_number].instantiate()
	
	enemy13 = enemy_list[enemy13_random_number].instantiate()
	enemy14 = enemy_list[enemy14_random_number].instantiate()
	enemy15 = enemy_list[enemy15_random_number].instantiate()
	enemy16 = enemy_list[enemy16_random_number].instantiate()
	
	enemy17 = enemy_list[enemy17_random_number].instantiate()
	enemy18 = enemy_list[enemy18_random_number].instantiate()
	enemy19 = enemy_list[enemy19_random_number].instantiate()
	enemy20 = enemy_list[enemy20_random_number].instantiate()
	
	enemy21 = enemy_list[enemy21_random_number].instantiate()
	enemy22 = enemy_list[enemy22_random_number].instantiate()
	enemy23 = enemy_list[enemy23_random_number].instantiate()
	enemy24 = enemy_list[enemy24_random_number].instantiate()
	
	enemy25 = enemy_list[enemy25_random_number].instantiate()
	enemy26 = enemy_list[enemy26_random_number].instantiate()
	enemy27 = enemy_list[enemy27_random_number].instantiate()
	enemy28 = enemy_list[enemy28_random_number].instantiate()
	
	enemy29 = enemy_list[enemy29_random_number].instantiate()
	enemy30 = enemy_list[enemy30_random_number].instantiate()
	enemy31 = enemy_list[enemy31_random_number].instantiate()
	enemy32 = enemy_list[enemy32_random_number].instantiate()
	
	enemy33 = enemy_list[enemy33_random_number].instantiate()
	enemy34 = enemy_list[enemy34_random_number].instantiate()
	enemy35 = enemy_list[enemy35_random_number].instantiate()
	enemy36 = enemy_list[enemy36_random_number].instantiate()
	
	dragon = dragon_scene.instantiate()
	
	add_child(enemy1)
	add_child(enemy2)
	add_child(enemy3)
	add_child(enemy4)
	
	add_child(enemy5)
	add_child(enemy6)
	add_child(enemy7)
	add_child(enemy8)
	
	add_child(enemy9)
	add_child(enemy10)
	add_child(enemy11)
	add_child(enemy12)
	
	add_child(enemy13)
	add_child(enemy14)
	add_child(enemy15)
	add_child(enemy16)
	
	add_child(enemy17)
	add_child(enemy18)
	add_child(enemy19)
	add_child(enemy20)
	
	add_child(enemy21)
	add_child(enemy22)
	add_child(enemy23)
	add_child(enemy24)
	
	add_child(enemy25)
	add_child(enemy26)
	add_child(enemy27)
	add_child(enemy28)
	
	add_child(enemy29)
	add_child(enemy30)
	add_child(enemy31)
	add_child(enemy32)
	
	add_child(enemy33)
	add_child(enemy34)
	add_child(enemy35)
	add_child(enemy36)
	
	enemy1.position = Vector2(56, -16)
	enemy2.position = Vector2(152, -16)
	enemy3.position = Vector2(56, 16)
	enemy4.position = Vector2(152, 16)
	
	enemy5.position = Vector2(440, -16)
	enemy6.position = Vector2(536, -16)
	enemy7.position = Vector2(440, 16)
	enemy8.position = Vector2(536, 16)
	
	enemy9.position = Vector2(824, -16)
	enemy10.position = Vector2(920, -16)
	enemy11.position = Vector2(824, 16)
	enemy12.position = Vector2(920, 16)
	
	#shop
	
	enemy13.position = Vector2(1592, -16)
	enemy14.position = Vector2(1688, -16)
	enemy15.position = Vector2(1592, 16)
	enemy16.position = Vector2(1688, 16)
	
	enemy17.position = Vector2(1976, -16)
	enemy18.position = Vector2(2072, -16)
	enemy19.position = Vector2(1976, 16)
	enemy20.position = Vector2(2072, 16)
	
	enemy21.position = Vector2(2360, -16)
	enemy22.position = Vector2(2456, -16)
	enemy23.position = Vector2(2360, 16)
	enemy24.position = Vector2(2456, 16)
	
	#shop
	
	enemy25.position = Vector2(3128, -16)
	enemy26.position = Vector2(3224, -16)
	enemy27.position = Vector2(3128, 16)
	enemy28.position = Vector2(3224, 16)
	
	enemy29.position = Vector2(3512, -16)
	enemy30.position = Vector2(3608, -16)
	enemy31.position = Vector2(3512, 16)
	enemy32.position = Vector2(3608, 16)
	
	enemy33.position = Vector2(3896, -16)
	enemy34.position = Vector2(3992, -16)
	enemy35.position = Vector2(3896, 16)
	enemy36.position = Vector2(3992, 16)
	
var milk_room_camera
var dragon_arena_camera = false
	
func in_hub_area():
	if player.position.x < -240 and player.position.y > -144 or milk_room_camera:
		camera.position.x = player.position.x
		camera.position.y = player.position.y
	
func in_dragon_arena():
	if dragon_arena_camera == true:
		camera.position.x = player.position.x
	
func dragon_camera():
	if camera_follow_dragon == true:
		camera.position.x = dragon.position.x
	
func start_dragon_battle():
	if player.position.y < -200 and global.start_dragon and player.position.x < 1600:
		var dragon_pos = int(player.position.x) + 14
		global.room_animation_playing = true
		global.can_move = false
		if not dragon_spawned:
			add_child(dragon)
			dragon.position = Vector2(1700, -435)
			dragon_spawned = true
		if dragon.position.x > dragon_pos and not global.paused:
			dragon.position.x -= .3
		else:
			global.dragon_transform = true
			global.idle_var = 'd'
	if global.dragon_has_transformed and not global.dragon_has_died:
		dragon_arena_camera = false
		camera_follow_dragon = true
		if not dragon_music_has_played:
			music.play()
			dragon_music_has_played = true
		if not global.paused:
			dragon.position.x -= .4

func next_room():
	if global.enemies_killed == 4 and barrier_moves == 0 or \
	global.enemies_killed == 8 and barrier_moves == 1 or \
	global.enemies_killed == 12 and barrier_moves == 2 or \
	global.enemies_killed == 12 and barrier_moves == 3 or \
	global.enemies_killed == 16 and barrier_moves == 4 or \
	global.enemies_killed == 20 and barrier_moves == 5 or \
	global.enemies_killed == 24 and barrier_moves == 6 or \
	global.enemies_killed == 24 and barrier_moves == 7 or \
	global.enemies_killed == 28 and barrier_moves == 8 or \
	global.enemies_killed == 32 and barrier_moves == 9 or \
	global.enemies_killed == 36 and barrier_moves == 10 or \
	global.enemies_killed == 36 and barrier_moves == 11:
		room_barrier.position.x += 384
		barrier_moves += 1
		
	if player.position.y > -144:
		
		if player.position.x >= -240 and player.position.x <= -230: #1
			player.position.x = 6
			camera.position.x = 96
			camera.position.y = -15
			
		elif player.position.x >= 192 and player.position.x <= 202 and global.enemies_killed == 4: #2
			global.remove_darkness = true
			player.position.x = 390
			camera.position.x += 384
			
		elif player.position.x >= 576 and player.position.x <= 586 and global.enemies_killed == 8: #3
			global.remove_darkness = true
			player.position.x = 774
			camera.position.x += 384
			
		elif player.position.x >= 960 and player.position.x <= 970 and global.enemies_killed == 12:
			global.remove_darkness = true
			player.position.x = 1158
			camera.position.x += 384
			camera.position.y -= 32
			camera.zoom = Vector2(2.9, 2.9)
			
		elif player.position.x >= 1344 and player.position.x <= 1354 and global.enemies_killed == 12: #4
			player.position.x = 1542
			camera.position.x += 384
			camera.position.y += 32
			camera.zoom = Vector2(4, 4)
			
		elif player.position.x >= 1728 and player.position.x <= 1738 and global.enemies_killed == 16: #5
			global.remove_darkness = true
			player.position.x = 1926
			camera.position.x += 384
			
		elif player.position.x >= 2112 and player.position.x <= 2122 and global.enemies_killed == 20: #6
			global.remove_darkness = true
			player.position.x = 2310
			camera.position.x += 384
			
		elif player.position.x >= 2496 and player.position.x <= 2506 and global.enemies_killed == 24:
			global.remove_darkness = true
			player.position.x = 2694
			camera.position.x += 384
			camera.position.y -= 32
			camera.zoom = Vector2(2.9, 2.9)
			
		elif player.position.x >= 2880 and player.position.x <= 2890 and global.enemies_killed == 24: #7
			player.position.x = 3078
			camera.position.x += 384
			camera.position.y += 32
			camera.zoom = Vector2(4, 4)
			
		elif player.position.x >= 3264 and player.position.x <= 3274 and global.enemies_killed == 28: #8
			global.remove_darkness = true
			player.position.x = 3462
			camera.position.x += 384
			
		elif player.position.x >= 3648 and player.position.x <= 3658 and global.enemies_killed == 32: #9
			global.remove_darkness = true
			player.position.x = 3846
			camera.position.x += 384
			
		elif player.position.x >= 4032 and player.position.x <= 4042 and global.enemies_killed == 36:
			global.remove_darkness = true
			player.position.x = 4230
			camera.position.x += 384
			camera.position.y -= 32
			camera.zoom = Vector2(2.9, 2.9)
			
		# entering the milk room
		elif player.position.x >= 4416 and player.position.x <= 4426 and global.enemies_killed == 36:
			player.position = Vector2(2377, -416)
			camera.position = Vector2(2377, -416)
			music.stop()
			camera.zoom = Vector2(4, 4)
			milk_room_camera = true
			
	# entering the dragon arena
	if player.position.x <= 2368 and player.position.x >= 2358 and milk_room_camera:
		player.position = Vector2(2214, -480)
		camera.position.y = player.position.y - 20
		camera.zoom = Vector2(4, 4)
		milk_room_camera = false
		dragon_arena_camera = true

var dragon_arena_continued = null

func reset_scene():
	if dragon_arena_continued:
		dragon_arena_continued.queue_free()
	dragon_arena_continued = preload("res://Room Scenes/dragon_arena_continued.tscn").instantiate()
	add_child(dragon_arena_continued)
	dragon_arena_continued.position = Vector2(1408, -480)

func repeat_arena():
	if dragon.position.x <= -1728 and not global.dragon_has_died:
		dragon.position.x += 3136
		player.position.x += 3136
		reset_scene()

func _process(_delta: float) -> void:
	if global.finish_list:
		shopping_list.play('finished_list')
		global.finish_list = false
	if global.dragon_has_died and not battle_finished:
		dragon.position.x = -2640
		player.position.x = -2690
		battle_finished = true
		transform_sfx.play()
		music.stop()
		camera.position.y = -490
		dragon_arena_camera = false
		game_complete = true
		milk_room_camera = true
	if player.position.x <= -2872 and battle_finished and game_complete:
		TransitionScreen.transition()
		await TransitionScreen.on_transition_finished
		global.finish_game = true
		game_complete = false

	if global.player_health == 0:
		music.stop()

	if global.remove_darkness:
		global.remove_darkness = false
	repeat_arena()
	start_dragon_battle()
	dragon_camera()
	# dropping money when enemies are killed
	if global.enemies_killed != previous_enemies_killed:
		previous_enemies_killed = global.enemies_killed
		var chance: float = randf()
		if chance < global.money_chance:
			global.money += 1
			
	# updating the money label
	money_label.text = '$' + str(global.money)
	
	# keeping the camera and ui attatched to the player
	in_hub_area()
	# adjusting the camera for the dragon battle
	in_dragon_arena()
	# changing the room and moving the barrier
	next_room()

# Playing room animations
func _on_room_1_timer_timeout() -> void:
	if player.position.x >= 5 and room1_random_number == 0 and room1_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room1_counter += 1
		if room1_counter == 10:
			room1_2 = room1_animation_list[0].instantiate()
			add_child(room1_2)
			room1_2.position = room1.position
			
		elif room1_counter == 11:
			room1_3 = room1_animation_list[1].instantiate()
			add_child(room1_3)
			room1_3.position = room1.position
			
		elif room1_counter == 12:
			room1_4 = room1_animation_list[2].instantiate()
			add_child(room1_4)
			room1_4.position = room1.position
			
		elif room1_counter == 16:
			room1_5 = room1_animation_list[3].instantiate()
			add_child(room1_5)
			room1_5.position = room1.position
			
		elif room1_counter == 17:
			room1_6 = room1_animation_list[4].instantiate()
			add_child(room1_6)
			room1_6.position = room1.position
			
		elif room1_counter == 18:
			room1_7 = room1_animation_list[5].instantiate()
			add_child(room1_7)
			room1_7.position = room1.position
			
		elif room1_counter == 22:
			room_animation_boundary.position.x += 384
			global.can_move = true
			global.room_animation_playing = false
			room1_animation_check = true
			music.play()
			
	elif player.position.x >= 5 and room1_random_number == 1 and room1_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room1_counter += 1
		if room1_counter == 10:
			room2_2 = room2_animation_list[0].instantiate()
			add_child(room2_2)
			room2_2.position = room1.position
			
		elif room1_counter == 11:
			room2_3 = room2_animation_list[1].instantiate()
			add_child(room2_3)
			room2_3.position = room1.position
			
		elif room1_counter == 12:
			room2_4 = room2_animation_list[2].instantiate()
			add_child(room2_4)
			room2_4.position = room1.position
			
		elif room1_counter == 16:
			room2_5 = room2_animation_list[3].instantiate()
			add_child(room2_5)
			room2_5.position = room1.position
			
		elif room1_counter == 17:
			room2_6 = room2_animation_list[4].instantiate()
			add_child(room2_6)
			room2_6.position = room1.position
			
		elif room1_counter == 18:
			room2_7 = room2_animation_list[5].instantiate()
			add_child(room2_7)
			room2_7.position = room1.position
			
		elif room1_counter == 22:
			room_animation_boundary.position.x += 384
			global.can_move = true
			global.room_animation_playing = false
			room1_animation_check = true
			music.play()

func _on_room_2_timer_timeout() -> void:
	if player.position.x >= 389 and room2_random_number == 0 and room2_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room2_counter += 1
		if room2_counter == 10:
			room1_2 = room1_animation_list[0].instantiate()
			add_child(room1_2)
			room1_2.position = room2.position
			
		elif room2_counter == 11:
			room1_3 = room1_animation_list[1].instantiate()
			add_child(room1_3)
			room1_3.position = room2.position
			
		elif room2_counter == 12:
			room1_4 = room1_animation_list[2].instantiate()
			add_child(room1_4)
			room1_4.position = room2.position
			
		elif room2_counter == 16:
			room1_5 = room1_animation_list[3].instantiate()
			add_child(room1_5)
			room1_5.position = room2.position
			
		elif room2_counter == 17:
			room1_6 = room1_animation_list[4].instantiate()
			add_child(room1_6)
			room1_6.position = room2.position
			
		elif room2_counter == 18:
			room1_7 = room1_animation_list[5].instantiate()
			add_child(room1_7)
			room1_7.position = room2.position
			
		elif room2_counter == 22:
			room_animation_boundary.position.x += 384
			global.can_move = true
			global.room_animation_playing = false
			room2_animation_check = true
			
	elif player.position.x >= 389 and room2_random_number == 1 and room2_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room2_counter += 1
		if room2_counter == 10:
			room2_2 = room2_animation_list[0].instantiate()
			add_child(room2_2)
			room2_2.position = room2.position
			
		elif room2_counter == 11:
			room2_3 = room2_animation_list[1].instantiate()
			add_child(room2_3)
			room2_3.position = room2.position
			
		elif room2_counter == 12:
			room2_4 = room2_animation_list[2].instantiate()
			add_child(room2_4)
			room2_4.position = room2.position
			
		elif room2_counter == 16:
			room2_5 = room2_animation_list[3].instantiate()
			add_child(room2_5)
			room2_5.position = room2.position
			
		elif room2_counter == 17:
			room2_6 = room2_animation_list[4].instantiate()
			add_child(room2_6)
			room2_6.position = room2.position
			
		elif room2_counter == 18:
			room2_7 = room2_animation_list[5].instantiate()
			add_child(room2_7)
			room2_7.position = room2.position
			
		elif room2_counter == 22:
			room_animation_boundary.position.x += 384
			global.can_move = true
			global.room_animation_playing = false
			room2_animation_check = true

func _on_room_3_timer_timeout() -> void:
	if player.position.x >= 773 and room3_random_number == 0 and room3_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room3_counter += 1
		if room3_counter == 10:
			room1_2 = room1_animation_list[0].instantiate()
			add_child(room1_2)
			room1_2.position = room3.position
			
		elif room3_counter == 11:
			room1_3 = room1_animation_list[1].instantiate()
			add_child(room1_3)
			room1_3.position = room3.position
			
		elif room3_counter == 12:
			room1_4 = room1_animation_list[2].instantiate()
			add_child(room1_4)
			room1_4.position = room3.position
			
		elif room3_counter == 16:
			room1_5 = room1_animation_list[3].instantiate()
			add_child(room1_5)
			room1_5.position = room3.position
			
		elif room3_counter == 17:
			room1_6 = room1_animation_list[4].instantiate()
			add_child(room1_6)
			room1_6.position = room3.position
			
		elif room3_counter == 18:
			room1_7 = room1_animation_list[5].instantiate()
			add_child(room1_7)
			room1_7.position = room3.position
			
		elif room3_counter == 22:
			room_animation_boundary.position.x += 768
			global.can_move = true
			global.room_animation_playing = false
			room3_animation_check = true
			
	elif player.position.x >= 773 and room3_random_number == 1 and room3_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room3_counter += 1
		if room3_counter == 10:
			room2_2 = room2_animation_list[0].instantiate()
			add_child(room2_2)
			room2_2.position = room3.position
			
		elif room3_counter == 11:
			room2_3 = room2_animation_list[1].instantiate()
			add_child(room2_3)
			room2_3.position = room3.position
			
		elif room3_counter == 12:
			room2_4 = room2_animation_list[2].instantiate()
			add_child(room2_4)
			room2_4.position = room3.position
			
		elif room3_counter == 16:
			room2_5 = room2_animation_list[3].instantiate()
			add_child(room2_5)
			room2_5.position = room3.position
			
		elif room3_counter == 17:
			room2_6 = room2_animation_list[4].instantiate()
			add_child(room2_6)
			room2_6.position = room3.position
			
		elif room3_counter == 18:
			room2_7 = room2_animation_list[5].instantiate()
			add_child(room2_7)
			room2_7.position = room3.position
			
		elif room3_counter == 22:
			room_animation_boundary.position.x += 768
			global.can_move = true
			global.room_animation_playing = false
			room3_animation_check = true

func _on_room_4_timer_timeout() -> void:
	if player.position.x >= 1541 and room4_random_number == 0 and room4_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room4_counter += 1
		if room4_counter == 10:
			room1_2 = room1_animation_list[0].instantiate()
			add_child(room1_2)
			room1_2.position = room4.position
			
		elif room4_counter == 11:
			room1_3 = room1_animation_list[1].instantiate()
			add_child(room1_3)
			room1_3.position = room4.position
			
		elif room4_counter == 12:
			room1_4 = room1_animation_list[2].instantiate()
			add_child(room1_4)
			room1_4.position = room4.position
			
		elif room4_counter == 16:
			room1_5 = room1_animation_list[3].instantiate()
			add_child(room1_5)
			room1_5.position = room4.position
			
		elif room4_counter == 17:
			room1_6 = room1_animation_list[4].instantiate()
			add_child(room1_6)
			room1_6.position = room4.position
			
		elif room4_counter == 18:
			room1_7 = room1_animation_list[5].instantiate()
			add_child(room1_7)
			room1_7.position = room4.position
			
		elif room4_counter == 22:
			room_animation_boundary.position.x += 384
			global.can_move = true
			global.room_animation_playing = false
			room4_animation_check = true
			
	elif player.position.x >= 1541 and room4_random_number == 1 and room4_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room4_counter += 1
		if room4_counter == 10:
			room2_2 = room2_animation_list[0].instantiate()
			add_child(room2_2)
			room2_2.position = room4.position
			
		elif room4_counter == 11:
			room2_3 = room2_animation_list[1].instantiate()
			add_child(room2_3)
			room2_3.position = room4.position
			
		elif room4_counter == 12:
			room2_4 = room2_animation_list[2].instantiate()
			add_child(room2_4)
			room2_4.position = room4.position
			
		elif room4_counter == 16:
			room2_5 = room2_animation_list[3].instantiate()
			add_child(room2_5)
			room2_5.position = room4.position
			
		elif room4_counter == 17:
			room2_6 = room2_animation_list[4].instantiate()
			add_child(room2_6)
			room2_6.position = room4.position
			
		elif room4_counter == 18:
			room2_7 = room2_animation_list[5].instantiate()
			add_child(room2_7)
			room2_7.position = room4.position
			
		elif room4_counter == 22:
			room_animation_boundary.position.x += 384
			global.can_move = true
			global.room_animation_playing = false
			room4_animation_check = true

func _on_room_5_timer_timeout() -> void:
	if player.position.x >= 1925 and room5_random_number == 0 and room5_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room5_counter += 1
		if room5_counter == 10:
			room1_2 = room1_animation_list[0].instantiate()
			add_child(room1_2)
			room1_2.position = room5.position
			
		elif room5_counter == 11:
			room1_3 = room1_animation_list[1].instantiate()
			add_child(room1_3)
			room1_3.position = room5.position
			
		elif room5_counter == 12:
			room1_4 = room1_animation_list[2].instantiate()
			add_child(room1_4)
			room1_4.position = room5.position
			
		elif room5_counter == 16:
			room1_5 = room1_animation_list[3].instantiate()
			add_child(room1_5)
			room1_5.position = room5.position
			
		elif room5_counter == 17:
			room1_6 = room1_animation_list[4].instantiate()
			add_child(room1_6)
			room1_6.position = room5.position
			
		elif room5_counter == 18:
			room1_7 = room1_animation_list[5].instantiate()
			add_child(room1_7)
			room1_7.position = room5.position
			
		elif room5_counter == 22:
			room_animation_boundary.position.x += 384
			global.can_move = true
			global.room_animation_playing = false
			room5_animation_check = true
			
	elif player.position.x >= 1925 and room5_random_number == 1 and room5_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room5_counter += 1
		if room5_counter == 10:
			room2_2 = room2_animation_list[0].instantiate()
			add_child(room2_2)
			room2_2.position = room5.position
			
		elif room5_counter == 11:
			room2_3 = room2_animation_list[1].instantiate()
			add_child(room2_3)
			room2_3.position = room5.position
			
		elif room5_counter == 12:
			room2_4 = room2_animation_list[2].instantiate()
			add_child(room2_4)
			room2_4.position = room5.position
			
		elif room5_counter == 16:
			room2_5 = room2_animation_list[3].instantiate()
			add_child(room2_5)
			room2_5.position = room5.position
			
		elif room5_counter == 17:
			room2_6 = room2_animation_list[4].instantiate()
			add_child(room2_6)
			room2_6.position = room5.position
			
		elif room5_counter == 18:
			room2_7 = room2_animation_list[5].instantiate()
			add_child(room2_7)
			room2_7.position = room5.position
			
		elif room5_counter == 22:
			room_animation_boundary.position.x += 384
			global.can_move = true
			global.room_animation_playing = false
			room5_animation_check = true

func _on_room_6_timer_timeout() -> void:
	if player.position.x >= 2309 and room6_random_number == 0 and room6_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room6_counter += 1
		if room6_counter == 10:
			room1_2 = room1_animation_list[0].instantiate()
			add_child(room1_2)
			room1_2.position = room6.position
			
		elif room6_counter == 11:
			room1_3 = room1_animation_list[1].instantiate()
			add_child(room1_3)
			room1_3.position = room6.position
			
		elif room6_counter == 12:
			room1_4 = room1_animation_list[2].instantiate()
			add_child(room1_4)
			room1_4.position = room6.position
			
		elif room6_counter == 16:
			room1_5 = room1_animation_list[3].instantiate()
			add_child(room1_5)
			room1_5.position = room6.position
			
		elif room6_counter == 17:
			room1_6 = room1_animation_list[4].instantiate()
			add_child(room1_6)
			room1_6.position = room6.position
			
		elif room6_counter == 18:
			room1_7 = room1_animation_list[5].instantiate()
			add_child(room1_7)
			room1_7.position = room6.position
			
		elif room6_counter == 22:
			room_animation_boundary.position.x += 768
			global.can_move = true
			global.room_animation_playing = false
			room6_animation_check = true
			
	elif player.position.x >= 2309 and room6_random_number == 1 and room6_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room6_counter += 1
		if room6_counter == 10:
			room2_2 = room2_animation_list[0].instantiate()
			add_child(room2_2)
			room2_2.position = room6.position
			
		elif room6_counter == 11:
			room2_3 = room2_animation_list[1].instantiate()
			add_child(room2_3)
			room2_3.position = room6.position
			
		elif room6_counter == 12:
			room2_4 = room2_animation_list[2].instantiate()
			add_child(room2_4)
			room2_4.position = room6.position
			
		elif room6_counter == 16:
			room2_5 = room2_animation_list[3].instantiate()
			add_child(room2_5)
			room2_5.position = room6.position
			
		elif room6_counter == 17:
			room2_6 = room2_animation_list[4].instantiate()
			add_child(room2_6)
			room2_6.position = room6.position
			
		elif room6_counter == 18:
			room2_7 = room2_animation_list[5].instantiate()
			add_child(room2_7)
			room2_7.position = room6.position
			
		elif room6_counter == 22:
			room_animation_boundary.position.x += 768
			global.can_move = true
			global.room_animation_playing = false
			room6_animation_check = true

func _on_room_7_timer_timeout() -> void:
	if player.position.x >= 3077 and room7_random_number == 0 and room7_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room7_counter += 1
		if room7_counter == 10:
			room1_2 = room1_animation_list[0].instantiate()
			add_child(room1_2)
			room1_2.position = room7.position
			
		elif room7_counter == 11:
			room1_3 = room1_animation_list[1].instantiate()
			add_child(room1_3)
			room1_3.position = room7.position
			
		elif room7_counter == 12:
			room1_4 = room1_animation_list[2].instantiate()
			add_child(room1_4)
			room1_4.position = room7.position
			
		elif room7_counter == 16:
			room1_5 = room1_animation_list[3].instantiate()
			add_child(room1_5)
			room1_5.position = room7.position
			
		elif room7_counter == 17:
			room1_6 = room1_animation_list[4].instantiate()
			add_child(room1_6)
			room1_6.position = room7.position
			
		elif room7_counter == 18:
			room1_7 = room1_animation_list[5].instantiate()
			add_child(room1_7)
			room1_7.position = room7.position
			
		elif room7_counter == 22:
			room_animation_boundary.position.x += 768
			global.can_move = true
			global.room_animation_playing = false
			room7_animation_check = true
			
	elif player.position.x >= 3077 and room7_random_number == 1 and room7_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room7_counter += 1
		if room7_counter == 10:
			room2_2 = room2_animation_list[0].instantiate()
			add_child(room2_2)
			room2_2.position = room7.position
			
		elif room7_counter == 11:
			room2_3 = room2_animation_list[1].instantiate()
			add_child(room2_3)
			room2_3.position = room7.position
			
		elif room7_counter == 12:
			room2_4 = room2_animation_list[2].instantiate()
			add_child(room2_4)
			room2_4.position = room7.position
			
		elif room7_counter == 16:
			room2_5 = room2_animation_list[3].instantiate()
			add_child(room2_5)
			room2_5.position = room7.position
			
		elif room7_counter == 17:
			room2_6 = room2_animation_list[4].instantiate()
			add_child(room2_6)
			room2_6.position = room7.position
			
		elif room7_counter == 18:
			room2_7 = room2_animation_list[5].instantiate()
			add_child(room2_7)
			room2_7.position = room7.position
			
		elif room7_counter == 22:
			room_animation_boundary.position.x += 768
			global.can_move = true
			global.room_animation_playing = false
			room7_animation_check = true

func _on_room_8_timer_timeout() -> void:
	if player.position.x >= 3461 and room8_random_number == 0 and room8_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room8_counter += 1
		if room8_counter == 10:
			room1_2 = room1_animation_list[0].instantiate()
			add_child(room1_2)
			room1_2.position = room8.position
			
		elif room8_counter == 11:
			room1_3 = room1_animation_list[1].instantiate()
			add_child(room1_3)
			room1_3.position = room8.position
			
		elif room8_counter == 12:
			room1_4 = room1_animation_list[2].instantiate()
			add_child(room1_4)
			room1_4.position = room8.position
			
		elif room8_counter == 16:
			room1_5 = room1_animation_list[3].instantiate()
			add_child(room1_5)
			room1_5.position = room8.position
			
		elif room8_counter == 17:
			room1_6 = room1_animation_list[4].instantiate()
			add_child(room1_6)
			room1_6.position = room8.position
			
		elif room8_counter == 18:
			room1_7 = room1_animation_list[5].instantiate()
			add_child(room1_7)
			room1_7.position = room8.position
			
		elif room8_counter == 22:
			room_animation_boundary.position.x += 768
			global.can_move = true
			global.room_animation_playing = false
			room8_animation_check = true
			
	elif player.position.x >= 3461 and room8_random_number == 1 and room8_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room8_counter += 1
		if room8_counter == 10:
			room2_2 = room2_animation_list[0].instantiate()
			add_child(room2_2)
			room2_2.position = room8.position
			
		elif room8_counter == 11:
			room2_3 = room2_animation_list[1].instantiate()
			add_child(room2_3)
			room2_3.position = room8.position
			
		elif room8_counter == 12:
			room2_4 = room2_animation_list[2].instantiate()
			add_child(room2_4)
			room2_4.position = room8.position
			
		elif room8_counter == 16:
			room2_5 = room2_animation_list[3].instantiate()
			add_child(room2_5)
			room2_5.position = room8.position
			
		elif room8_counter == 17:
			room2_6 = room2_animation_list[4].instantiate()
			add_child(room2_6)
			room2_6.position = room8.position
			
		elif room8_counter == 18:
			room2_7 = room2_animation_list[5].instantiate()
			add_child(room2_7)
			room2_7.position = room8.position
			
		elif room8_counter == 22:
			room_animation_boundary.position.x += 768
			global.can_move = true
			global.room_animation_playing = false
			room8_animation_check = true

func _on_room_9_timer_timeout() -> void:
	if player.position.x >= 3845 and room9_random_number == 0 and room9_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room9_counter += 1
		if room9_counter == 10:
			room1_2 = room1_animation_list[0].instantiate()
			add_child(room1_2)
			room1_2.position = room9.position
			
		elif room9_counter == 11:
			room1_3 = room1_animation_list[1].instantiate()
			add_child(room1_3)
			room1_3.position = room9.position
			
		elif room9_counter == 12:
			room1_4 = room1_animation_list[2].instantiate()
			add_child(room1_4)
			room1_4.position = room9.position
			
		elif room9_counter == 16:
			room1_5 = room1_animation_list[3].instantiate()
			add_child(room1_5)
			room1_5.position = room9.position
			
		elif room9_counter == 17:
			room1_6 = room1_animation_list[4].instantiate()
			add_child(room1_6)
			room1_6.position = room9.position
			
		elif room9_counter == 18:
			room1_7 = room1_animation_list[5].instantiate()
			add_child(room1_7)
			room1_7.position = room9.position
			
		elif room9_counter == 22:
			room_animation_boundary.position.x += 768
			global.can_move = true
			global.room_animation_playing = false
			room9_animation_check = true
			
	elif player.position.x >= 3845 and room9_random_number == 1 and room9_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		room9_counter += 1
		if room9_counter == 10:
			room2_2 = room2_animation_list[0].instantiate()
			add_child(room2_2)
			room2_2.position = room9.position
			
		elif room9_counter == 11:
			room2_3 = room2_animation_list[1].instantiate()
			add_child(room2_3)
			room2_3.position = room9.position
			
		elif room9_counter == 12:
			room2_4 = room2_animation_list[2].instantiate()
			add_child(room2_4)
			room2_4.position = room9.position
			
		elif room9_counter == 16:
			room2_5 = room2_animation_list[3].instantiate()
			add_child(room2_5)
			room2_5.position = room9.position
			
		elif room9_counter == 17:
			room2_6 = room2_animation_list[4].instantiate()
			add_child(room2_6)
			room2_6.position = room9.position
			
		elif room9_counter == 18:
			room2_7 = room2_animation_list[5].instantiate()
			add_child(room2_7)
			room2_7.position = room9.position
			
		elif room9_counter == 22:
			room_animation_boundary.position.x += 768
			global.can_move = true
			global.room_animation_playing = false
			room9_animation_check = true


func _on_dragon_arena_timer_timeout() -> void:
	if player.position.x < 2352 and player.position.y < -200 and dragon_arena_animation_check == false:
		global.room_animation_playing = true
		global.can_move = false
		dragon_arena_counter += 1
		if dragon_arena_counter == 15:
			dragon_arena2 = dragon_arena_animation_list[0].instantiate()
			add_child(dragon_arena2)
			dragon_arena2.position = dragon_arena.position
			
		elif dragon_arena_counter == 16:
			dragon_arena3 = dragon_arena_animation_list[1].instantiate()
			add_child(dragon_arena3)
			dragon_arena3.position = dragon_arena.position
			
		elif dragon_arena_counter == 17:
			dragon_arena4 = dragon_arena_animation_list[2].instantiate()
			add_child(dragon_arena4)
			dragon_arena4.position = dragon_arena.position
			
		elif dragon_arena_counter == 21:
			dragon_arena5 = dragon_arena_animation_list[3].instantiate()
			add_child(dragon_arena5)
			dragon_arena5.position = dragon_arena.position
			
		elif dragon_arena_counter == 22:
			dragon_arena6 = dragon_arena_animation_list[4].instantiate()
			add_child(dragon_arena6)
			dragon_arena6.position = dragon_arena.position
			
		elif dragon_arena_counter == 23:
			dragon_arena7 = dragon_arena_animation_list[5].instantiate()
			add_child(dragon_arena7)
			dragon_arena7.position = dragon_arena.position
			add_child(dragon_arena_continued)
			dragon_arena_continued.position = Vector2(1408, -480)
			
		elif dragon_arena_counter == 27:
			global.can_move = true
			global.room_animation_playing = false
			dragon_arena_animation_check = true

func _on_music_finished() -> void:
	music.play()
