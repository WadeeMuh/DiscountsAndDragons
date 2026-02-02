extends TileMapLayer

@onready var transform_sfx: AudioStreamPlayer2D = $transform

func _ready() -> void:
	transform_sfx.play()
