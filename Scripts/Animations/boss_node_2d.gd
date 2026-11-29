extends Node2D

@onready var animation_sprite : AnimatedSprite2D = $AnimatedSprite2D

func attack() -> void :
	animation_sprite.play("attack")
	
func death() -> void :
	animation_sprite.play("death")
	
func begin_jump() -> void :
	animation_sprite.play("begin_jump")
		
func idle() -> void :
	animation_sprite.play("idle")
	
func hurt() -> void :
	animation_sprite.play("hurt")
	
func landing() -> void :
	animation_sprite.play("landing")

func on_air() -> void :
	animation_sprite.play("on_air")
	
func run() -> void :
	animation_sprite.play("run")
	
func change_flip_h() -> void :
	animation_sprite.flip_h = not animation_sprite.flip_h

	
func animation_finished() -> void :
	if animation_sprite.animation == "begin_jump" :
		on_air()
