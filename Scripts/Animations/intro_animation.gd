extends Node2D

var level1 := preload("res://Scenes/Levels/level1.tscn")

func change_scene() -> void :
	get_tree().change_scene_to_packed(level1)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("reload_game") :
		change_scene()
