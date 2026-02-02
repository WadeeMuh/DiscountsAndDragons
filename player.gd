extends CharacterBody2D

@export var move_speed: float = 125.0  # Movement speed of the character
@export var dodge_speed: float = 350.0  # Dodge speed of the character
@export var dodge_duration: float = 0.7  # Duration of the dodge in seconds
@export var dodge_cooldown: float = 0.7  # Cooldown time between dodges

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var health_display: AnimatedSprite2D = $"../CanvasLayer/Camera2D/health_display"

@onready var player: CharacterBody2D = $"."

@onready var walk_sfx: AudioStreamPlayer2D = $SFX/walk_sfx
@onready var bow_charge_sfx: AudioStreamPlayer2D = $SFX/bow_charge_sfx
@onready var bow_shoot_sfx: AudioStreamPlayer2D = $SFX/bow_shoot_sfx
@onready var dodge_sfx: AudioStreamPlayer2D = $SFX/dodge_sfx
@onready var lose_sfx: AudioStreamPlayer2D = $SFX/lose_sfx
@onready var dmg_sfx: AudioStreamPlayer2D = $SFX/dmg_sfx

var moving = false
var dodge_timer: float = 0.0
var dodge_cooldown_timer: float = 0.0

var bow_charged = false
var is_charging = false
var bow_charge_var: int = 0  # Track the charge progress
var can_shoot = true

var walk_var = true
var bow_sfx_play = true

const arrow_scene = preload("res://arrow.tscn")

# Track the last input method used
enum InputMethod { KEYBOARD_MOUSE, CONTROLLER }
var last_input_method: InputMethod = InputMethod.KEYBOARD_MOUSE

func _ready():
	# Show the mouse cursor by default
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _process(delta: float) -> void:
	if global.finish_game:
		get_tree().change_scene_to_file("res://main_menu.tscn")
		global.finish_game = false
		
	if global.room_animation_playing:
		can_shoot = false
		animated_sprite.play('idle_side')
	else:
		can_shoot = true
		
	if global.player_take_dmg:
		dmg_sfx.play()
		global.player_take_dmg = false
	
	if not global.death_animation_played:
		if global.player_dmg_cooldown > 0:
			global.player_dmg_cooldown -= 1

	if is_charging:
		var current_frame = animated_sprite.frame
		if current_frame == 2:
			bow_charged = true
			is_charging = false

	# Skip other logic if dodging
	if global.is_dodging:
		dodge_timer -= delta
		if dodge_timer <= 0:
			global.is_dodging = false
			velocity = Vector2.ZERO  # Stop dodge movement
		move_and_slide()
		return  # Skip other movement logic during dodge

	# Update timers
	if dodge_cooldown_timer > 0:
		dodge_cooldown_timer -= delta

	# Handle bow charging
	start_attack()

	if is_charging:
		bow_charge_var += 1  # Increment charge progress
		if bow_charge_var >= 36:  # Cap the charge progress
			bow_charge_var = 36

	var direction = Vector2.ZERO  # Start with no movement

	# Check for input to move in four directions (only if can_move is true)
	if global.can_move and not global.room_animation_playing:
		if Input.is_action_pressed("move1"):  # Up
			direction.y -= 1
			global.idle_var = 'w'
			if walk_var == true:
				walk_sfx.play()
				walk_var = false
		if Input.is_action_pressed("move3"):  # Down
			direction.y += 1
			global.idle_var = 's'
			if walk_var == true:
				walk_sfx.play()
				walk_var = false
		if Input.is_action_pressed("move2"):  # Left
			direction.x -= 1
			global.idle_var = 'a'
			if walk_var == true:
				walk_sfx.play()
				walk_var = false
		if Input.is_action_pressed("move4"):  # Right
			direction.x += 1
			global.idle_var = 'd'
			if walk_var == true:
				walk_sfx.play()
				walk_var = false

		# Normalize diagonal movement to avoid faster speeds
		direction = direction.normalized()

		# Move the character
		velocity = direction * move_speed
		move_and_slide()

		# Check if the player is moving
		moving = direction != Vector2.ZERO

	# Handle animations
	update_animations(direction)

	# Dodge logic
	if Input.is_action_just_pressed("dodge") and global.can_move and not global.is_dodging and \
	dodge_cooldown_timer <= 0 and not global.death_animation_played and not global.paused:
		start_dodge(direction)
		dodge_sfx.play()

	# Update health display
	update_health_display()

	# Handle attack release for both mouse and controller
	if Input.is_action_just_released("attack") and not global.death_animation_played:
		bow_sfx_play = true
		bow_charge_sfx.stop()
		on_attack_released()

	# Update mouse visibility based on the last input method
	update_mouse_visibility()

func update_mouse_visibility() -> void:
	if last_input_method == InputMethod.CONTROLLER:
		Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	else:
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func is_controller_being_used() -> bool:
	# Check if any controller input is being used (movement, aiming, or dodging)
	return (
		Input.get_action_strength("move1") > 0 or
		Input.get_action_strength("move2") > 0 or
		Input.get_action_strength("move3") > 0 or
		Input.get_action_strength("move4") > 0 or
		Input.get_action_strength("controller_aim_up") > 0 or
		Input.get_action_strength("controller_aim_down") > 0 or
		Input.get_action_strength("controller_aim_left") > 0 or
		Input.get_action_strength("controller_aim_right") > 0 or
		Input.is_action_just_pressed("dodge") or
		Input.is_action_just_pressed("attack")
	)

func player_shop_method():
	pass

func update_health_display() -> void:
	if global.player_health == 6 and global.player_dmg_cooldown == 0:
		health_display.play('health')
		global.health_display_var = 0
		if global.health_display_var == 0:
			health_display.frame = 0
	elif global.player_health == 5 and global.player_dmg_cooldown == 0:
		global.health_display_var = 1
		if global.health_display_var == 1:
			health_display.frame = 1
	elif global.player_health == 4 and global.player_dmg_cooldown == 0:
		health_display.frame = 2
	elif global.player_health == 3 and global.player_dmg_cooldown == 0:
		health_display.frame = 3
	elif global.player_health == 2 and global.player_dmg_cooldown == 0:
		health_display.frame = 4
	elif global.player_health == 1 and global.player_dmg_cooldown == 0:
		health_display.frame = 5
	elif global.player_health == 0:
		if not global.death_animation_played:
			health_display.play("health")
			health_display.frame = 6
			global.can_move = false
			animated_sprite.play("death")
			global.death_animation_played = true
			lose_sfx.play()

	if global.player_health > 0:
		if global.player_health == 5:
			health_display.play("health_warning_5")
		elif global.player_health == 4:
			health_display.play("health_warning_4")
		elif global.player_health == 3:
			health_display.play("health_warning_3")
		elif global.player_health == 2:
			health_display.play("health_warning_2")
		elif global.player_health == 1:
			health_display.play("health_warning_1")

func update_animations(direction: Vector2) -> void:
	if global.room_animation_playing:
		if global.idle_var == 'w':
			animated_sprite.play("idle_back")
			animated_sprite.flip_h = false
		elif global.idle_var == 's':
			animated_sprite.play("idle_forward")
			animated_sprite.flip_h = false
		elif global.idle_var == 'a':
			animated_sprite.play("idle_side")
			animated_sprite.flip_h = true
		elif global.idle_var == 'd':
			animated_sprite.play("idle_side")
			animated_sprite.flip_h = false

	if not global.can_move or global.is_dodging or is_charging:
		return  # Don't change animations during attack, dodge, or charge

	if moving and not global.room_animation_playing:
		# Check for diagonal movement
		if direction.x != 0 and direction.y != 0:
			# Diagonal movement: always play run_side
			animated_sprite.play("run_side")
			animated_sprite.flip_h = direction.x < 0  # Flip if moving left
		else:
			# Non-diagonal movement
			if direction.y < 0:  # Moving up
				animated_sprite.play("run_back")
				animated_sprite.flip_h = false
			elif direction.y > 0:  # Moving down
				animated_sprite.play("run_forward")
				animated_sprite.flip_h = false
			elif direction.x < 0:  # Moving left
				animated_sprite.play("run_side")
				animated_sprite.flip_h = true
			elif direction.x > 0:  # Moving right
				animated_sprite.play("run_side")
				animated_sprite.flip_h = false
	else:
		# Idle animations
		if global.idle_var == 'w':
			animated_sprite.play("idle_back")
			animated_sprite.flip_h = false
		elif global.idle_var == 's':
			animated_sprite.play("idle_forward")
			animated_sprite.flip_h = false
		elif global.idle_var == 'a':
			animated_sprite.play("idle_side")
			animated_sprite.flip_h = true
		elif global.idle_var == 'd':
			animated_sprite.play("idle_side")
			animated_sprite.flip_h = false

func start_attack() -> void:
	if global.is_dodging or not can_shoot:
		return  # Prevent charging while dodging

	if Input.is_action_just_pressed("attack") and not global.paused:
		global.can_move = false  # Disable movement during attack
		velocity = Vector2.ZERO  # Stop movement
		is_charging = true

	if is_charging or bow_charged:
		if not global.death_animation_played and not global.room_animation_playing:
			# Determine attack direction based on mouse or controller input
			var aim_direction = get_aim_direction()

			# Update the animation based on the charge progress
			@warning_ignore("integer_division")
			var charge_frame = int(bow_charge_var / 12)  # Each charge level corresponds to 12 units
			if charge_frame > 2:  # Cap the frame at 2 (since there are 3 frames)
				charge_frame = 2

			if aim_direction.y < -0.5:  # Aiming up
				animated_sprite.play("bow_charge_up")
				animated_sprite.frame = charge_frame
				animated_sprite.flip_h = false
				global.idle_var = 'w'
				if bow_sfx_play == true:
					bow_charge_sfx.play()
					bow_sfx_play = false

			elif aim_direction.y > 0.5:  # Aiming down
				animated_sprite.play("bow_charge_down")
				animated_sprite.frame = charge_frame
				animated_sprite.flip_h = false
				global.idle_var = 's'
				if bow_sfx_play == true:
					bow_charge_sfx.play()
					bow_sfx_play = false

			elif aim_direction.x < -0.5:  # Aiming left
				animated_sprite.play("bow_charge_side")
				animated_sprite.frame = charge_frame
				animated_sprite.flip_h = true
				global.idle_var = 'a'
				if bow_sfx_play == true:
					bow_charge_sfx.play()
					bow_sfx_play = false

			elif aim_direction.x > 0.5:  # Aiming right
				animated_sprite.play("bow_charge_side")
				animated_sprite.frame = charge_frame
				animated_sprite.flip_h = false
				global.idle_var = 'd'
				if bow_sfx_play == true:
					bow_charge_sfx.play()
					bow_sfx_play = false

func get_aim_direction() -> Vector2:
	# Check if the controller is being used
	if last_input_method == InputMethod.CONTROLLER:
		# Use controller input for aiming
		return Vector2(
			Input.get_action_strength("controller_aim_right") - Input.get_action_strength("controller_aim_left"),
			Input.get_action_strength("controller_aim_down") - Input.get_action_strength("controller_aim_up")
		).normalized()
	else:
		# Use mouse input for aiming
		var mouse_pos = get_global_mouse_position()
		return (mouse_pos - global_position).normalized()

func _input(event):
	# Handle mouse input specifically
	if event is InputEventMouseButton or event is InputEventMouseMotion:
		# Set the last input method to keyboard/mouse
		last_input_method = InputMethod.KEYBOARD_MOUSE
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

	# Handle controller input
	if event is InputEventJoypadButton or event is InputEventJoypadMotion:
		# Set the last input method to controller
		last_input_method = InputMethod.CONTROLLER
		Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)

func on_attack_released():
	# Reset charge progress when the attack is released if the current room isnt transforming
	if not global.room_animation_playing:
		is_charging = false
		bow_charge_var = 0  # Reset charge progress
		global.can_move = true
		if bow_charged:
			bow_shoot_sfx.play()
			var arrow = arrow_scene.instantiate()
			get_tree().root.add_child(arrow)

			# Set the arrow position to the player's position
			arrow.global_position = global_position

			# Calculate direction based on mouse or controller input
			var aim_direction = get_aim_direction()

			# Set the arrow's rotation based on direction
			arrow.rotation = aim_direction.angle()

			# Set the arrow's velocity if it uses a physics system
			if arrow.has_method("set_direction"):
				arrow.set_direction(aim_direction)

			bow_charged = false  # Reset bow charged state

func start_dodge(direction: Vector2) -> void:
	# Reset charge progress if dodging while charging
	if is_charging:
		is_charging = false
		bow_charge_var = 0  # Reset charge progress
		bow_charged = false  # Reset bow charged state

	if direction == Vector2.ZERO:
		# If no movement direction, use the last idle direction
		if global.idle_var == 'w':
			direction = Vector2.UP
		elif global.idle_var == 's':
			direction = Vector2.DOWN
		elif global.idle_var == 'a':
			direction = Vector2.LEFT
		elif global.idle_var == 'd':
			direction = Vector2.RIGHT

	# Normalize the direction to ensure consistent speed
	direction = direction.normalized()

	# Set dodge velocity and timer
	velocity = direction * dodge_speed
	global.is_dodging = true
	dodge_timer = dodge_duration
	dodge_cooldown_timer = dodge_cooldown  # Start cooldown timer

	# Play dodge animation based on direction
	if direction.y < -0.5 and abs(direction.x) < 0.5:  # Up (non-diagonal)
		animated_sprite.play("dodge_back")
		animated_sprite.flip_h = false
	elif direction.y > 0.5 and abs(direction.x) < 0.5:  # Down (non-diagonal)
		animated_sprite.play("dodge_forward")
		animated_sprite.flip_h = false
	else:
		# Diagonal or sideways dodge: use side animation
		animated_sprite.play("dodge_side")
		animated_sprite.flip_h = direction.x < 0  # Flip if moving left

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite.animation.begins_with("attack"):
		global.can_move = true  # Re-enable movement after attack animation finishes
		if global.idle_var == 'w':
			animated_sprite.play("idle_back")
			animated_sprite.flip_h = false
		elif global.idle_var == 's':
			animated_sprite.play("idle_forward")
			animated_sprite.flip_h = false
		elif global.idle_var == 'a':
			animated_sprite.play("idle_side")
			animated_sprite.flip_h = true
		elif global.idle_var == 'd':
			animated_sprite.play("idle_side")
			animated_sprite.flip_h = false

	elif animated_sprite.animation.begins_with("dodge"):
		global.is_dodging = false  # End dodge after animation finishes
		
	if animated_sprite.animation == 'death':
		Engine.time_scale = 1
		TransitionScreen.transition()
		await TransitionScreen.on_transition_finished
		get_tree().change_scene_to_file("res://main_menu.tscn")
		global.play_menu_music = true

func _on_walk_sfx_finished() -> void:
	walk_var = true
