extends Area2D

var dragon_health: float
@onready var dragon_health_bar: ProgressBar = $"../dragon_health_bar"

func _ready() -> void:
	if global.difficulty == 1:
		dragon_health = 50.0
		dragon_health_bar.max_value = 50.0
	elif global.difficulty == 2:
		dragon_health = 75.0
		dragon_health_bar.max_value = 75.0
	elif global.difficulty == 3:
		dragon_health = 100.0
		dragon_health_bar.max_value = 100.0

func _on_area_entered(area: Area2D) -> void:
	if global.dragon_has_died == true:
		return
	
	dragon_health -= global.player_damage
	area.queue_free()
	
func _process(_delta: float) -> void:
	dragon_health_bar.value = dragon_health
	if dragon_health <= 0:
		dragon_health_bar.visible = false
		global.dragon_has_died = true
