extends CharacterBody2D

var speed
var chase_player = false
var player = null
var direction_facing = null
var is_attacking = false
var has_checked_hitbox = false
var attack_check = false
var can_move = true
var in_attack_area = false
var has_transformed = false
var is_transforming = false

@onready var has_died: Label = $has_died
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var attack_hitbox_right: Area2D = $attack_hitbox_right
@onready var attack_hitbox_left: Area2D = $attack_hitbox_left
@onready var attack_hitbox_up: Area2D = $attack_hitbox_up
@onready var attack_hitbox_down: Area2D = $attack_hitbox_down

var run_var = true
@onready var run_sfx: AudioStreamPlayer2D = $SFX/run_sfx
@onready var sickle_sfx: AudioStreamPlayer2D = $SFX/sickle_sfx
var sickle_sfx_var = false

func _ready():
	if global.difficulty == 1:
		speed = 75
	elif global.difficulty == 2:
		speed = 100
	elif global.difficulty == 3:
		speed = 125
	# Check if the signal is already connected before connecting it
	if not animated_sprite.is_connected("animation_finished", Callable(self, "_on_animated_sprite_2d_animation_finished")):
		animated_sprite.connect("animation_finished", Callable(self, "_on_animated_sprite_2d_animation_finished"))

func update_animation():
	# Don't update animation if transforming
	if is_transforming:
		return

	if player == null or has_died.text == 'true':
		animated_sprite.play("idle")  # Play idle animation if player is null or assassin is dead
		return  # Don't update animation if player is null or assassin is dead
	
	var direction = (player.position - position).normalized()
	
	# Determine the direction for animation
	if abs(direction.x) > abs(direction.y):
		# Horizontal movement
		if direction.x > 0:
			animated_sprite.play("run_side")
			animated_sprite.flip_h = false
			direction_facing = 'right'
			if run_var:
				run_sfx.play()
				run_var = false
		else:
			animated_sprite.play("run_side")
			animated_sprite.flip_h = true
			direction_facing = 'left'
			if run_var:
				run_sfx.play()
				run_var = false
	else:
		# Vertical movement
		if direction.y > 0:
			animated_sprite.play("run_forward")
			animated_sprite.flip_h = false
			direction_facing = 'down'
			if run_var:
				run_sfx.play()
				run_var = false
		else:
			animated_sprite.play("run_back")
			animated_sprite.flip_h = false
			direction_facing = 'up'
			if run_var:
				run_sfx.play()
				run_var = false

func attack():
	if player == null or has_died.text == 'true' or global.death_animation_played:
		return  # Don't attack if player is null, assassin is dead, or player is dead

	if is_attacking:
		# Play attack animation based on direction
		match direction_facing:
			'right':
				animated_sprite.play("attack_side")
				animated_sprite.flip_h = false
				check_player_in_hitbox(attack_hitbox_right)
				sickle_sfx_var = true

			'left':
				animated_sprite.play("attack_side")
				animated_sprite.flip_h = true
				check_player_in_hitbox(attack_hitbox_left)
				sickle_sfx_var = true

			'down':
				animated_sprite.play("attack_down")
				animated_sprite.flip_h = false
				check_player_in_hitbox(attack_hitbox_down)
				sickle_sfx_var = true

			'up':
				animated_sprite.play("attack_up")
				animated_sprite.flip_h = false
				check_player_in_hitbox(attack_hitbox_up)
				sickle_sfx_var = true

		var current_frame = animated_sprite.frame
		if current_frame >= 1 and current_frame <= 4:  # Frames 2, 3, 4, 5 (0-indexed)
			has_checked_hitbox = false  # Allow checking during these frames
			attack_check = true
		else:
			has_checked_hitbox = true  # Prevent checking outside these frames
			attack_check = false
	else:
		has_checked_hitbox = false  # Reset when not attacking

func check_player_in_hitbox(hitbox: Area2D):
	if player == null or has_died.text == 'true' or global.death_animation_played:
		return  # Don't check hitbox if player is null, assassin is dead, or player is dead

	if not has_checked_hitbox:  # Only check during allowed frames
		enable_hitbox(hitbox)
		await get_tree().process_frame  # Wait one frame to ensure monitoring is active
		var current_frame = animated_sprite.frame
		if current_frame >= 1 and current_frame <= 4:
			if global.player_dmg_cooldown == 0 and global.is_dodging == false:
				for body in hitbox.get_overlapping_bodies():
					if body == player:
						global.player_health -= 1
						global.player_dmg_cooldown = 180
						global.player_take_dmg = true
						has_checked_hitbox = true  # Prevent multiple checks
						break  # Exit loop after hitting player

func enable_hitbox(hitbox: Area2D):
	hitbox.call_deferred("set", "monitoring", true)
	hitbox.get_node("CollisionShape2D").call_deferred("set", "disabled", false)
	hitbox.visible = true

func disable_hitboxes():
	# Disable all hitboxes after attack
	for hitbox in [attack_hitbox_right, attack_hitbox_left, attack_hitbox_up, attack_hitbox_down]:
		hitbox.call_deferred("set", "monitoring", false)
		hitbox.get_node("CollisionShape2D").call_deferred("set", "disabled", true)
		hitbox.visible = false

func _physics_process(_delta):
	if sickle_sfx_var:
		var current_frame = animated_sprite.frame
		if current_frame == 2:
			sickle_sfx.play()
			sickle_sfx_var = false
	
	if has_died.text == 'true':
		velocity = Vector2.ZERO  # Stop all movement
		if animated_sprite.animation != 'death':
			animated_sprite.play('death')  # Play death animation if not already playing
		return  # Don't process attacks or movement if assassin is dead

	if global.death_animation_played:
		velocity = Vector2.ZERO  # Stop all movement
		animated_sprite.play("idle")  # Play idle animation
		disable_hitboxes()  # Disable hitboxes to prevent attacks
		return  # Don't process attacks or movement if player is dead

	# Add a null check for player
	if player == null:
		if not is_transforming:  # Don't play idle animation if transforming
			animated_sprite.play("idle")  # Play idle animation if player is null
		return  # Exit early if player is null

	if chase_player and not in_attack_area and can_move:
		var direction = (player.position - position).normalized()
		velocity = direction * speed
		move_and_slide()
		update_animation()
	elif in_attack_area or is_attacking:  # Continue attacking even if player leaves the area
		velocity = Vector2.ZERO  # Stop moving
		attack()
	else:
		if not is_transforming:  # Don't play idle animation if transforming
			animated_sprite.play("idle")
			animated_sprite.flip_h = false

# Detecting if the assassin can see the player
func _on_detection_area_body_entered(body: Node2D) -> void:
	if has_died.text == 'true' or global.death_animation_played:
		return  # Don't detect player if assassin is dead or player is dead

	player = body

	if has_transformed == false:
		animated_sprite.play('transform')
		is_transforming = true
	else:
		chase_player = true

func _on_detection_area_body_exited(_body: Node2D) -> void:
	if has_died.text == 'true' or global.death_animation_played:
		return  # Don't process exit if assassin is dead or player is dead

	player = null
	chase_player = false

func _on_attack_area_body_entered(body: Node2D) -> void:
	if has_died.text == 'true' or global.death_animation_played:
		return  # Don't attack if assassin is dead or player is dead

	if body == player:
		in_attack_area = true
		is_attacking = true
		can_move = false
		attack()

func _on_attack_area_body_exited(body: Node2D) -> void:
	if has_died.text == 'true' or global.death_animation_played:
		return  # Don't process exit if assassin is dead or player is dead

	if body == player:
		in_attack_area = false
		# Do not reset is_attacking or can_move here; let the animation finish

func _on_animated_sprite_2d_animation_finished():
	if has_died.text == 'true':
		if animated_sprite.animation == 'death':
			queue_free()  # Remove the assassin from the scene after death animation
		return  # Don't process animation finished if assassin is dead

	if animated_sprite.animation.begins_with("attack"):
		can_move = true  # Re-enable movement after attack animation finishes
		is_attacking = false  # Reset attack state
		disable_hitboxes()  # Disable hitboxes after attack

		# Check if the player is still in the attack area
		var bodies_in_attack_area = get_node("attack_area").get_overlapping_bodies()
		if player in bodies_in_attack_area:
			# Player is still in attack area, attack again
			is_attacking = true
			can_move = false
			attack()
		else:
			# Player is not in attack area, resume chasing
			chase_player = true
			is_attacking = false
			
	elif animated_sprite.animation == "transform":
		has_transformed = true
		is_transforming = false
		chase_player = true

func _on_run_sfx_finished() -> void:
	run_var = true
