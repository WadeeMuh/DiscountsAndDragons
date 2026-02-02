extends Area2D

var direction: Vector2 = Vector2.ZERO  # Direction of movement
var speed: float = 175.0  # Speed of the projectile

func _ready():
	# Rotate the projectile to face the player
	rotation = direction.angle()

func _process(delta):
	# Move the projectile in the specified direction
	position += direction * speed * delta

func _on_wall_hitbox_area_entered(_area: Area2D) -> void:
	queue_free()
