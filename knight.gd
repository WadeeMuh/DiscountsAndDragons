extends CharacterBody2D

var speed
var chase_player = false
var player = null
var direction_facing = null
var is_attacking = false
var has_checked_hitbox = false
var attack_check = false
var can_move = true
var has_transformed = false
var is_transforming = false

@onready var has_died: Label = $has_died
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var attack_hitbox_right: Area2D = $attack_hitbox_right
@onready var attack_hitbox_left: Area2D = $attack_hitbox_left
@onready var attack_hitbox_up: Area2D = $attack_hitbox_up
@onready var attack_hitbox_down: Area2D = $attack_hitbox_down
@onready var attack_area: Area2D = $attack_area
@onready var detection_area_cs: CollisionShape2D = $detection_area/CollisionShape2D

@onready var walk_sfx: AudioStreamPlayer2D = $SFX/walk_sfx
var walk_var = true
@onready var sword_sfx: AudioStreamPlayer2D = $SFX/sword_sfx
var sword_sfx_var = false

func _ready():
	if global.difficulty == 1:
		speed = 35
	elif global.difficulty == 2:
		speed = 50
	elif global.difficulty == 3:
		speed = 75
	# Connect the animation_finished signal
	animated_sprite.connect("animation_finished", Callable(self, "_on_animated_sprite_2d_animation_finished"))
	can_move = true

func update_animation():
	# Don't update animation if player is null, dead, or assassin is dead
	if player == null or global.death_animation_played or has_died.text == 'true':
		return
	
	var direction = (player.position - position).normalized()
	
	# Determine the direction for animation
	if abs(direction.x) > abs(direction.y) and not is_attacking:
		# Horizontal movement
		if direction.x > 0:
			animated_sprite.play("run_side")
			animated_sprite.flip_h = false
			direction_facing = 'right'
			if walk_var == true:
				walk_sfx.play()
				walk_var = false
		else:
			animated_sprite.play("run_side")
			animated_sprite.flip_h = true
			direction_facing = 'left'
			if walk_var == true:
				walk_sfx.play()
				walk_var = false
	else:
		# Vertical movement
		if direction.y > 0:
			animated_sprite.play("run_forward")
			animated_sprite.flip_h = false
			direction_facing = 'down'
			if walk_var == true:
				walk_sfx.play()
				walk_var = false
		else:
			animated_sprite.play("run_back")
			animated_sprite.flip_h = false
			direction_facing = 'up'
			if walk_var == true:
				walk_sfx.play()
				walk_var = false

func attack():
	# Don't attack if player is dead or assassin is dead
	if global.death_animation_played or has_died.text == 'true':
		return

	if is_attacking:
		# Play attack animation based on direction
		match direction_facing:
			'right':
				animated_sprite.play("attack_side")
				animated_sprite.flip_h = false
				check_player_in_hitbox(attack_hitbox_right)
				sword_sfx_var = true

			'left':
				animated_sprite.play("attack_side")
				animated_sprite.flip_h = true
				check_player_in_hitbox(attack_hitbox_left)
				sword_sfx_var = true

			'down':
				animated_sprite.play("attack_forward")
				animated_sprite.flip_h = false
				check_player_in_hitbox(attack_hitbox_down)
				sword_sfx_var = true

			'up':
				animated_sprite.play("attack_back")
				animated_sprite.flip_h = false
				check_player_in_hitbox(attack_hitbox_up)
				sword_sfx_var = true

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
	# Don't check hitbox if player is dead
	if global.death_animation_played:
		return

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

func _process(_delta):
	if sword_sfx_var:
		var current_frame = animated_sprite.frame
		if current_frame == 2:
			sword_sfx.play()
			sword_sfx_var = false
		
	# Don't process if player is dead
	if global.death_animation_played:
		animated_sprite.play("idle")  # Play idle animation if player is dead
		return

	attack()
	if chase_player and can_move and has_died.text == 'false' and player != null:
		var direction = (player.position - position).normalized()
		velocity = direction * speed
		move_and_slide()
		update_animation()
	elif not chase_player and not is_attacking and has_died.text == 'false' and not is_transforming:
		animated_sprite.play("idle")
		animated_sprite.flip_h = false

# Detecting if the knight can see the player
func _on_detection_area_body_entered(body: Node2D) -> void:
	# Don't detect player if player is dead
	if global.death_animation_played:
		return
		
	player = body
	
	if has_transformed == false:
		animated_sprite.play('transform')
		is_transforming = true
	else:
		chase_player = true

func _on_detection_area_body_exited(_body: Node2D) -> void:
	# Don't process exit if player is dead
	if global.death_animation_played:
		return

	player = null
	chase_player = false

func _on_attack_area_body_entered(_body: Node2D) -> void:
	# Don't attack if player is dead
	if global.death_animation_played:
		return

	is_attacking = true
	chase_player = false
	can_move = false
	has_checked_hitbox = false
	attack()

func _on_attack_area_body_exited(_body: Node2D) -> void:
	# Don't process exit if player is dead
	if global.death_animation_played:
		return

	is_attacking = false
	chase_player = true  # Resume chasing after attack
	disable_hitboxes()  # Disable hitboxes when attack ends

func _on_animated_sprite_2d_animation_finished():
	# Don't process animation finished if player is dead
	if global.death_animation_played:
		return

	if animated_sprite.animation.begins_with("attack"):
		can_move = true  # Re-enable movement after attack animation finishes
		is_attacking = false  # Reset attack state
		disable_hitboxes()  # Disable hitboxes after attack

		# Check if the player is still in the attack area
		var bodies_in_attack_area = attack_area.get_overlapping_bodies()
		if player in bodies_in_attack_area:
			# Player is still in attack area, attack again
			is_attacking = true
			chase_player = false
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
	
	elif animated_sprite.animation == "death":
		queue_free()  # Free the knight node after the death animation finishes


func _on_walk_sfx_finished() -> void:
	walk_var = true
