extends Node2D
class_name Desk

signal starting_animation_ended

@onready var soundtrack : AudioStreamPlayer = $Soundtrack
@onready var cosmicentityview : CosmicEntityView = $UI/CosmicEntityView
@onready var camera : Camera2D = $Camera2D

func _ready() -> void:
	await $Background.animation_finished
	starting_animation_ended.emit()
	#var fight : Fighter = load("res://Objects/Fighter/Earthling/billybrute.tres")
	#var fight2 : Fighter = load("res://Objects/Fighter/Alien/birglybruiter.tres")
	#var arena : ArenaView = $UI/Arena
	#arena.set_al_fighter(fight)
	#arena.set_en_fighter(fight2)

func start_game() -> void:
	soundtrack.play()
	$UI.visible = true
	cosmicentityview.start_animation()
	camera.can_move()
