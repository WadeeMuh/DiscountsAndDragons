extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var has_died: Label = $has_died
@onready var attack_delay_timer: Timer = $attack_delay_timer

const witch_projectile_scene = preload("res://witch_projectile.tscn")

var start_attacking = false
var witch_cooldown = 0
var can_attack = true  # Add a flag to control when the witch can attack
var has_transformed = false
var is_transforming = false
var magic_cooldown

@onready var shoot_sfx: AudioStreamPlayer2D = $SFX/shoot_sfx

@onready var player = get_node("/root/Game/Player")

func _ready():
	if global.difficulty == 1:
		magic_cooldown = 400
	elif global.difficulty == 2:
		magic_cooldown = 300
	elif global.difficulty == 3:
		magic_cooldown = 200
	# Play idle animation when the witch first loads in
	animated_sprite.play("idle")
	
	# Connect the signal using Callable
	animated_sprite.animation_finished.connect(_on_animated_sprite_2d_animation_finished)
	attack_delay_timer.timeout.connect(_on_attack_delay_timer_timeout)  # Connect the timer's timeout signal

func _process(_delta):
	if not global.death_animation_played and has_died.text == 'false' and not is_transforming and not global.paused:
		# Witch aiming and shooting
		if start_attacking and player and can_attack and has_transformed:
			var direction = (player.global_position - global_position).normalized()
			# Shooting
			if witch_cooldown >= magic_cooldown:
				can_attack = false  # Prevent further attacks until the delay is over
				if abs(direction.x) > abs(direction.y):
					# Player is more to the left or right
					if direction.x > 0:
						# Player is to the right
						animated_sprite.play("attack_side")
						animated_sprite.flip_h = false
						shoot_sfx.play()
					else:
						# Player is to the left
						animated_sprite.play("attack_side")
						animated_sprite.flip_h = true
						shoot_sfx.play()
				else:
					# Player is more above or below
					if direction.y > 0:
						# Player is below
						animated_sprite.play("attack_down")
						shoot_sfx.play()
					else:
						# Player is above
						animated_sprite.play("attack_up")
						shoot_sfx.play()
			
				# Projectile setup
				var bolt = witch_projectile_scene.instantiate()
				bolt.global_position = global_position
				bolt.direction = direction
				get_tree().root.add_child(bolt)
				
				witch_cooldown = 0  # Reset the cooldown after shooting
			else:
				# Increment cooldown
				witch_cooldown += 1
				
				# Aiming
				if abs(direction.x) > abs(direction.y):
					# Player is more to the left or right
					if direction.x > 0:
						# Player is to the right
						animated_sprite.play("aim_side")
						animated_sprite.flip_h = false
					else:
						# Player is to the left
						animated_sprite.play("aim_side")
						animated_sprite.flip_h = true
				else:
					# Player is more above or below
					if direction.y > 0:
						# Player is below
						animated_sprite.play("aim_down")
					else:
						# Player is above
						animated_sprite.play("aim_up")
		elif not start_attacking and not is_transforming:
			# If not attacking, play idle animation
			animated_sprite.play("idle")

func _on_detection_area_body_entered(_body: Node2D) -> void:
	if _body == player and not is_transforming:  # Ensure the body is the player
		if not has_transformed:
			animated_sprite.play('transform')
			is_transforming = true
		else:
			start_attacking = true  # Start attacking if already transformed

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite.animation.begins_with("attack"):
		# Start the delay timer after the attack animation finishes
		attack_delay_timer.start()
		
	if animated_sprite.animation == "transform":
		has_transformed = true
		is_transforming = false
		start_attacking = true  # Start attacking after transformation is complete
		
	if animated_sprite.animation == "death":
		# Queue the witch for removal after the death animation finishes
		queue_free()

func _on_attack_delay_timer_timeout() -> void:
	can_attack = true  # Allow the witch to attack again
