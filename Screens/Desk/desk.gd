extends Node2D
class_name Desk

signal starting_animation_ended

@onready var soundtrack : AudioStreamPlayer = $Soundtrack
@onready var cosmicentityview : CosmicEntityView = $UI/CosmicEntityView
@onready var camera : Camera2D = $Camera2D

func _ready() -> void:
	await $Background.animation_finished
	starting_animation_ended.emit()
	GlobalGameEvents.briefcase_to_player.emit($UI/Briefcase)


func start_game() -> void:
	soundtrack.play()
	$UI.visible = true
	cosmicentityview.start_animation()
	camera.can_move()
