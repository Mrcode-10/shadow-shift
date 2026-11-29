extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	PlayerManager.level = PlayerManager.LEVELS.BOSS_LEVEL
	if not PlayerManager.player_death_signal.is_connected(player_death_function) :
		PlayerManager.player_death_signal.connect(player_death_function)
	
	
func player_death_function() -> void :
	$AudioStreamPlayer.stop()
