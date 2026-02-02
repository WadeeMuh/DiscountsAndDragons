extends Area2D

const SPEED: int = 300
var has_hit_something = false

func _process(delta: float) -> void:
	if not has_hit_something:
		position += transform.x * SPEED * delta

func _on_area_entered(area: Area2D) -> void:
	if has_hit_something:
		return

	if area.is_in_group("enemy_hitbox"):
		has_hit_something = true
		queue_free()

func _ready():
	add_to_group("arrow")

func _on_wall_hitbox_area_entered(_area: Area2D) -> void:
	queue_free()
