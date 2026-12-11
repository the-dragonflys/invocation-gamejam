extends Node2D
class_name Desk

signal starting_animation_ended

@onready var soundtrack : AudioStreamPlayer = $Soundtrack

func _ready() -> void:
	await $Background.animation_finished
	starting_animation_ended.emit()

func start_game() -> void:
	soundtrack.play()
	$Soundtrack.play()
	$GamePlayers.visible = true
	$Arena.visible = true
