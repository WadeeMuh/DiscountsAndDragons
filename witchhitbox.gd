extends Area2D

@onready var animated_sprite: AnimatedSprite2D = $"../AnimatedSprite2D"
@onready var has_died: Label = $"../has_died"
@onready var collision_shape_2d: CollisionShape2D = $"../CollisionShape2D"
@onready var death_sfx: AudioStreamPlayer2D = $"../SFX/death_sfx"

var witch_health: float

func _ready():
	has_died.text = 'false'
	area_entered.connect(_on_area_entered)
	if global.difficulty == 1:
		witch_health = 2.0
	elif global.difficulty == 2:
		witch_health = 3.0
	elif global.difficulty == 3:
		witch_health = 4.0
	
func _on_area_entered(area):
	if has_died.text == 'true':
		return  # Don't process hits if knight is already dead\
		
	if area.is_in_group("arrow"):  # Check if the area is an arrow
		area.queue_free()  # Destroy the arrow
		witch_health -= global.player_damage

	if witch_health <= 0:
		has_died.text = 'true'
		collision_shape_2d.queue_free()
		animated_sprite.play('death')
		death_sfx.play()
		global.enemies_killed += 1
