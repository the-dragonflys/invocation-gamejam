extends Node2D
class_name CosmicEntityView


@onready var left_eye : AnimatedSprite2D = $left_eye
@onready var right_eye : AnimatedSprite2D = $right_eye
@onready var sound_effect : AudioStreamPlayer = $CosmicEntitySound
@onready var sound_timer : Timer = $SoundTimer


func start_animation() -> void:
	left_eye.play()
	right_eye.play()
	cycle_timer()


func cycle_timer() -> void:
	sound_timer.start()


func _on_sound_timer_finished() -> void:
	var chance : int = randi_range(0, 3)
	if (chance < 2):
		sound_effect.play()
	else:
		cycle_timer()


func _on_cosmic_entity_sound_finished() -> void:
	cycle_timer()
