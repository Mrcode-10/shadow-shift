extends Node2D

@onready var animation_sprite : AnimatedSprite2D = $AnimatedSprite2D

func animation_finished() -> void :
	if animation_sprite.animation == "open" :
		queue_free()

func open() -> void :
	animation_sprite.play("open")
