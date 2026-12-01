extends Node2D

@onready var animation_sprite : AnimatedSprite2D = $AnimatedSprite2D
@onready var hurt_audio_stream_player: AudioStreamPlayer = $AudioStreamPlayerNodes/HurtAudioStreamPlayer
@onready var death_audio_stream_player: AudioStreamPlayer = $AudioStreamPlayerNodes/DeathAudioStreamPlayer
@onready var attack_audio_stream_player: AudioStreamPlayer = $AudioStreamPlayerNodes/AttackAudioStreamPlayer
@onready var jump_audio_stream_player: AudioStreamPlayer = $AudioStreamPlayerNodes/JumpAudioStreamPlayer
@onready var foot_sttep_audio_stream_player: AudioStreamPlayer = $AudioStreamPlayerNodes/FootSttepAudioStreamPlayer
@onready var land_audio_stream_player: AudioStreamPlayer = $AudioStreamPlayerNodes/LandAudioStreamPlayer
@onready var shift_audio_stream_player: AudioStreamPlayer = $AudioStreamPlayerNodes/ShiftAudioStreamPlayer


func attack() -> void :
	animation_sprite.play("attack")
	
func death() -> void :
	animation_sprite.play("death")
	death_audio_stream_player.play()
	
func begin_jump() -> void :
	animation_sprite.play("begin_jump")
	jump_audio_stream_player.play()
	
func fall() -> void :
	animation_sprite.play("fall")
	
func idle() -> void :
	animation_sprite.play("idle")
	
func hurt() -> void :
	animation_sprite.play("hurt")
	hurt_audio_stream_player.play()
	
func landing() -> void :
	animation_sprite.play("landing")
	land_audio_stream_player.play()

func on_air() -> void :
	animation_sprite.play("on_air")
	
func run() -> void :
	animation_sprite.play("run")
	
func run_attack() -> void :
	animation_sprite.play("run_attack")
	
func animation_finished() -> void :
	if animation_sprite.animation == "begin_jump" :
		on_air()
	
	if animation_sprite.animation == "hurt" :
		run()
	
func change_flip_h() -> void :
	animation_sprite.flip_h = not animation_sprite.flip_h
