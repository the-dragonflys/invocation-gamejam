extends Node2D
class_name Desk

signal starting_animation_ended

@onready var soundtrack : AudioStreamPlayer = $Soundtrack
@onready var cosmicentityview : CosmicEntityView = $CosmicEntityView
@onready var camera : Camera2D = $Camera2D

func _ready() -> void:
	await $Background.animation_finished
	starting_animation_ended.emit()

func start_game() -> void:
	soundtrack.play()
	cosmicentityview.visible = true
	cosmicentityview.start_animation()
	$Arena.visible = true
	camera.can_move()
