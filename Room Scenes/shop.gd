extends TileMapLayer

@onready var no_shooting_sfx: AudioStreamPlayer2D = $SFX/no_shooting_sfx
var can_talk = true

@onready var player = get_node("/root/Game/Player")

func _ready() -> void:
	$shop_menu.visible = false

func _on_shop_area_body_entered(body: Node2D) -> void:
	if body.has_method("player_shop_method"):
		$shop_menu.visible = true
		global.shop_is_open = true

func _on_shop_area_body_exited(body: Node2D) -> void:
	if body.has_method("player_shop_method"):
		$shop_menu.visible = false
		global.shop_is_open = false

func _on_shop_projectile_deletion_area_entered(_area: Area2D) -> void:
	if can_talk:
		no_shooting_sfx.play()
		can_talk = false

func _on_no_shooting_sfx_finished() -> void:
	can_talk = true
