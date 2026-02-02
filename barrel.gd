extends StaticBody2D

@onready var player = get_node("/root/Game/Player")
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
var has_transformed = false
var broken = false

@onready var break_sfx: AudioStreamPlayer2D = $SFX/break_sfx

func _process(_delta: float) -> void:
	if position.y < -200 and not broken:
		animated_sprite.play("barrel")
		has_transformed = true

func _on_detection_area_body_entered(body: Node2D) -> void:
	if body == player:
		if not has_transformed:
			animated_sprite.play("transform")

func _on_hitbox_area_entered(area: Area2D) -> void:
	if has_transformed:
		broken = true
		animated_sprite.play("break")
		break_sfx.play()
		if is_instance_valid(collision_shape):
			collision_shape.queue_free()
		area.queue_free()
		
func _on_dragon_break_area_area_entered(_area: Area2D) -> void:
	if has_transformed:
		broken = true
		animated_sprite.play("break")
		break_sfx.play()
		if is_instance_valid(collision_shape):
			collision_shape.queue_free()

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite.animation == 'transform':
		has_transformed = true
	if animated_sprite.animation == 'break':
		queue_free()
