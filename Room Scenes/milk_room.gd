extends TileMapLayer

@onready var player = get_node("/root/Game/Player")
@onready var fridge: AnimatedSprite2D = $fridge
@onready var fridge_label: Label = $fridge_label
@onready var goal: Sprite2D = $goal
@onready var temp_barrier: TileMapLayer = $temp_barrier
var can_open_fridge: bool = false
var fridge_opened: bool = false

func _process(_delta: float) -> void:
	if Input.is_action_pressed('interact') and can_open_fridge and not fridge_opened:
		fridge.play("open")
		fridge_opened = true
		fridge_label.visible = false
		goal.visible = false

func _on_milk_area_body_entered(body: Node2D) -> void:
	if body == player and not fridge_opened:
		fridge_label.visible = true
		can_open_fridge = true

func _on_milk_area_body_exited(body: Node2D) -> void:
	if body == player:
		fridge_label.visible = false
		can_open_fridge = false

func _on_fridge_animation_finished() -> void:
	if fridge.animation == 'open':
		temp_barrier.position.x -= 100
		global.finish_list = true
