extends Node2D

var level1 := preload("res://Scenes/Levels/level1.tscn")

func change_scene() -> void :
	get_tree().change_scene_to_packed(level1)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("reload_game") :
		change_scene()

#----------------- Audio Stream Player
@onready var audio_stream_player : AudioStreamPlayer = $AudioStreamPlayer
const __HORROR_RETRO__80S_ZOMBIES_MOVIE = preload("uid://guuy5ossxumt")

func _on_audio_stream_player_finished() -> void:
	audio_stream_player.stream = __HORROR_RETRO__80S_ZOMBIES_MOVIE
	audio_stream_player.play()
	
func change_audio() -> void :
	audio_stream_player.stream = __HORROR_RETRO__80S_ZOMBIES_MOVIE
	audio_stream_player.play()
	
func _ready() -> void:
	audio_stream_player.play(30)
