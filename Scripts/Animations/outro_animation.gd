extends Node2D

var credit_scene_file := preload("res://Scenes/Aniamtion/credit.tscn")

@onready var audio_stream_player : AudioStreamPlayer = $AudioStreamPlayer

func change_scene() -> void : 
	get_tree().change_scene_to_packed(credit_scene_file)
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("reload_game") :
		change_scene()

func _ready() -> void:
	audio_stream_player.play(30)
	
	
const __RETRO_16_BIT_SNES__UPBEAT_SIM_STRATEGY_HOSPITAL = preload("uid://bucy5qw31gs0r")

func change_audio() -> void :
	audio_stream_player.stream = __RETRO_16_BIT_SNES__UPBEAT_SIM_STRATEGY_HOSPITAL
	audio_stream_player.play()
