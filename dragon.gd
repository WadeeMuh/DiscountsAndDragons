extends CharacterBody2D

@onready var dragon: CharacterBody2D = $"."
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var dragon_health_bar: ProgressBar = $dragon_health_bar
@onready var shrink_timer: Timer = $shrink_timer
var dragon_death_animation_played = false
@onready var dead_sprite: AnimatedSprite2D = $dead_sprite
@onready var out_of_bounds_area: Area2D = $out_of_bounds_area
@onready var hitbox: Area2D = $hitbox

@onready var walk_sfx: AudioStreamPlayer2D = $SFX/walk_sfx
@onready var dragon_roar_sfx: AudioStreamPlayer2D = $SFX/dragon_roar_sfx
@onready var shopper_roar_sfx: AudioStreamPlayer2D = $SFX/shopper_roar_sfx
@onready var transform_sfx: AudioStreamPlayer2D = $SFX/transform_sfx
@onready var death_sfx: AudioStreamPlayer2D = $SFX/death_sfx

@onready var player = get_node("/root/Game/Player")  # Adjust the path to your player node

func _process(_delta: float) -> void:
	if global.dragon_transform == true:
		var current_frame1 = animated_sprite.frame
		animated_sprite.play('transform')
		if current_frame1 == 0:
			shopper_roar_sfx.play()
		elif current_frame1 == 6:
			transform_sfx.play()
		elif current_frame1 == 7:
			dragon.scale = Vector2(1.1, 1.1)
		elif current_frame1 == 8:
			dragon.scale = Vector2(1.2, 1.2)
		elif current_frame1 == 9:
			dragon.scale = Vector2(1.3, 1.3)
		elif current_frame1 == 10:
			dragon.scale = Vector2(1.4, 1.4)
		elif current_frame1 == 11:
			dragon.scale = Vector2(1.5, 1.5)
		elif current_frame1 == 12:
			dragon.scale = Vector2(1.6, 1.6)
		elif current_frame1 == 13:
			dragon.scale = Vector2(1.621, 1.621)
		elif current_frame1 == 15:
			dragon_roar_sfx.play()
			
	if global.dragon_has_transformed and not global.dragon_has_died:
		animated_sprite.play('walking')
		
	if global.dragon_has_died and not dragon_death_animation_played:
		animated_sprite.play('death')
		shrink_timer.start()
		dragon_death_animation_played = true
		hitbox.queue_free()
		out_of_bounds_area.queue_free()

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite.animation == 'transform':
		global.start_dragon = false
		global.dragon_transform = false
		global.room_animation_playing = false
		global.can_move = true
		global.dragon_has_transformed = true
		dragon_health_bar.visible = true
		player.position.x -= 30
	if animated_sprite.animation == 'death':
		dragon.scale = Vector2(1, 1)
		animated_sprite.play('dead')
	if animated_sprite.animation == 'dead':
		death_sfx.play()

func _on_shrink_timer_timeout() -> void:
	var shrink_var: int = 0
	shrink_var += 1
	if shrink_var == 3:
		dragon.scale = Vector2(1.6, 1.6)
	elif shrink_var == 4:
		dragon.scale = Vector2(1.5, 1.5)
	elif shrink_var == 5:
		dragon.scale = Vector2(1.4, 1.4)
	elif shrink_var == 6:
		dragon.scale = Vector2(1.3, 1.3)
	elif shrink_var == 7:
		dragon.position.x -= 50

func _on_animated_sprite_2d_frame_changed() -> void:
	if animated_sprite.animation == 'walking':
		walk_sfx.play()
