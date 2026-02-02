extends Node2D

# Cursor movement speed
@export var cursor_speed: float = 300.0

# Screen boundaries
var screen_size: Vector2

func _ready():
	# Get the screen size
	screen_size = get_viewport_rect().size

func _process(delta):
	# Get controller input (e.g., left joystick)
	var input_vector = Vector2(
		Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"),
		Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	)

	# Normalize the input vector to ensure consistent speed
	if input_vector.length() > 0:
		input_vector = input_vector.normalized()

	# Move the cursor
	position += input_vector * cursor_speed * delta

	# Clamp the cursor position to the screen boundaries
	position.x = clamp(position.x, 0, screen_size.x)
	position.y = clamp(position.y, 0, screen_size.y)
