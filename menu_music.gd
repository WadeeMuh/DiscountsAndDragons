extends Node

var music_player: AudioStreamPlayer

func _ready() -> void:
	music_player = AudioStreamPlayer.new()
	add_child(music_player)

	# Load the music file and enable looping
	var music_stream = preload("res://music/menu_music.mp3")  # Replace with your music file path
	music_stream.loop = true  # Enable looping
	music_player.stream = music_stream

	music_player.volume_db = 0  # Adjust volume as needed
	music_player.autoplay = false

func play_menu_music() -> void:
	if not music_player.playing:
		music_player.play()

func stop_menu_music() -> void:
	if music_player.playing:
		music_player.stop()
