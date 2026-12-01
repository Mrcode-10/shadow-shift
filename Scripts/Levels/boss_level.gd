extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	PlayerManager.level = PlayerManager.LEVELS.BOSS_LEVEL
	if not PlayerManager.player_death_signal.is_connected(player_death_function) :
		PlayerManager.player_death_signal.connect(player_death_function)
	
	if not BossManager.boss_dead.is_connected(boss_death_function) :
		BossManager.boss_dead.connect(boss_death_function)
	
func player_death_function() -> void :
	$AudioStreamPlayer.stop()

func boss_death_function() -> void :
	$AnimationPlayer.play("animation")

func change_scene() -> void :
	get_tree().change_scene_to_file("res://Scenes/Aniamtion/outro_animation.tscn")
