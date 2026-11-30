extends Node2D


@onready var animation_sprite : AnimatedSprite2D = $AnimatedSprite2D

func open_door() -> void :
	animation_sprite.play("open")
