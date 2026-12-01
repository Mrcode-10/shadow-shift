class_name SimpleEnemyFire2

extends Area2D


enum STATE {
	DEFAULT , HIT
}

var direction : float = 1
var tween : Tween
var state : STATE = STATE.DEFAULT
var distance : float = 10000
@export var animation_time : float = 15
@export var damage : float = 20
@onready var animation_sprite : AnimatedSprite2D = $AnimatedSprite2D
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


func _ready() -> void:
	# BEGIN DEBUG
	if OS.is_debug_build() :
		print("simple enemy fire")
	# END DEBUG
	# Animation flip_h handle
	if direction < 0 :
		animation_sprite.flip_h = true
	# set distance with viewport size and create tween for fire movement
	tween = create_tween()
	tween.tween_property(
		self , "global_position:x" ,  global_position.x + direction * distance , animation_time
	)
	if not tween.finished.is_connected(tween_finished_function) :
		tween.finished.connect(tween_finished_function)

	if not PlayerManager.player_death_signal.is_connected(decrease_sound) :
		PlayerManager.player_death_signal.connect(decrease_sound)

func change_state( new_state : STATE ) -> void :
	if new_state != state and state != STATE.HIT :
		state = new_state
		match_state()

func match_state() -> void :
	match state :
		STATE.DEFAULT :
			animation_sprite.play("default")
		STATE.HIT :
			audio_stream_player.play()
			animation_sprite.play("hit")

func tween_finished_function() -> void :
	queue_free()


func _on_fire_animated_sprite_2d_animation_finished() -> void:
	if animation_sprite.animation == "hit" :
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if state == STATE.HIT :
		return
	# Apply damage to enemy and animation handle
	if body.has_method("take_damage_for_player") :
		body.take_damage_for_player(damage)
		# DEBUG BEGIN
		if OS.is_debug_build() :
			print("Player get damage from player : player side")
		# DEBUG END
	# DEBUG BEGIN
	if OS.is_debug_build() :
		print("simple enemy 2 fire hit something!")
	# DEBUG END
	if tween :
		tween.kill()
	set_deferred("monitoring" , false )
	change_state(STATE.HIT)
	
	
func _on_area_entered(area:Node2D) -> void:
	if state == STATE.HIT :
		return
	# DEBUG BEGIN
	if OS.is_debug_build() :
		print("simple enemy 1 fire hit something!")
	# DEBUG END
	if area is Fire :
		if tween :
			tween.kill()
		set_deferred("monitoring" , false )
		change_state(STATE.HIT)

func decrease_sound() -> void :
	audio_stream_player.volume_db = -100
