extends Node2D

var credit_scene_file := preload("res://Scenes/Aniamtion/credit.tscn")

func change_scene() -> void : 
	get_tree().change_scene_to_packed(credit_scene_file)
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("reload_game") :
		change_scene()
