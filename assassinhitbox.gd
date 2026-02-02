extends Area2D

@onready var animated_sprite: AnimatedSprite2D = $"../AnimatedSprite2D"
@onready var has_died: Label = $"../has_died"
@onready var collision_shape_2d: CollisionShape2D = $"../CollisionShape2D"
@onready var death_sfx: AudioStreamPlayer2D = $"../SFX/death_sfx"

var assassin_health: float

func _ready():
	has_died.text = 'false'
	area_entered.connect(_on_area_entered)
	if global.difficulty == 1:
		assassin_health = 1.0
	elif global.difficulty == 2:
		assassin_health = 2.0
	elif global.difficulty == 3:
		assassin_health = 2.5

func _on_area_entered(area: Area2D):
	if has_died.text == 'true':
		return  # Don't process hits if assassin is already dead

	if area.is_in_group("arrow"):  # Check if the area is an arrow
		area.queue_free()  # Destroy the arrow
		assassin_health -= global.player_damage

	if assassin_health <= 0:
		has_died.text = 'true'
		collision_shape_2d.queue_free()
		animated_sprite.play('death')
		death_sfx.play()
		# Disable all hitboxes and stop movement
		get_parent().call_deferred("disable_hitboxes")
		get_parent().velocity = Vector2.ZERO
		global.enemies_killed += 1
