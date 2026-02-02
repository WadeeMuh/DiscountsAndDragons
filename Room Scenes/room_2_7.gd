extends TileMapLayer

func _process(_delta: float) -> void:
	if global.remove_darkness:
		queue_free()
