extends Node2D

@onready var main_scene_file := preload("res://Scenes/UI/main_menu.tscn")

func change_scene() -> void :
	get_tree().change_scene_to_packed(main_scene_file)


#-------------------------- music handle
const __RETRO_16_BIT_SNES__RPG_MUSIC_ICE_LANDS = preload("uid://4t3mj454mfuu")
@onready var audio_stream_player : AudioStreamPlayer = $AudioStreamPlayer

func _on_audio_stream_player_finished() -> void:
	audio_stream_player.stream = __RETRO_16_BIT_SNES__RPG_MUSIC_ICE_LANDS
	audio_stream_player.play()
