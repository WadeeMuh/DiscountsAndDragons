extends StaticBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

func _on_area_2d_area_entered(area: Area2D) -> void:
	animated_sprite.play('break')
	collision_shape_2d.queue_free()
	area.queue_free()

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite.animation == 'break':
		queue_free()
