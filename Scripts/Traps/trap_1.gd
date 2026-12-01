extends Traps

@onready var audio_stream_player : AudioStreamPlayer2D = $AudioStreamPlayer2D

func _on_animated_sprite_2d_animation_finished() -> void:
	if animation_sprite.animation == "hit" :
		queue_free()

func change_state(new_state : STATE) : 
	if state != new_state :
		state = new_state
		match state :
			STATE.DEFUALT :
				animation_sprite.play("default")
			
			STATE.HIT :
				audio_stream_player.play()
				animation_sprite.play("hit")
