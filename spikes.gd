extends Area2D

@onready var player = get_node("/root/Game/Player")
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
var has_transformed = false

func _process(_delta: float) -> void:
	if position.y < -200:
		animated_sprite.play("spikes")
		has_transformed = true

func _on_detection_area_body_entered(body: Node2D) -> void:
	if body == player:
		if not has_transformed:
			animated_sprite.play("transform")

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite.animation == 'transform':
		has_transformed = true
