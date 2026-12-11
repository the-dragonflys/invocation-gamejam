class_name CutscenePlayer
extends Node2D

signal cutscene_ended

@onready var stream_player : VideoStreamPlayer = $VideoStreamPlayer
@onready var streamtheora : VideoStreamTheora = VideoStreamTheora.new()
@onready var timer : Timer = $Timer

func _ready() -> void:
	stream_player.stream = streamtheora


func starting_cutscene() -> void:
	streamtheora.file = "res://Assets/Videos/cutscene_scene_ntsc-converted.ogv"
	stream_player.play()


func credits_scene() -> void:
	streamtheora.file = "res://Assets/Videos/credits_scene_ntsc.ogv"
	stream_player.play()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_escape"):
		cutscene_ended.emit()


func _on_video_stream_player_finished() -> void:
	timer.start()
	await timer.timeout
	cutscene_ended.emit()
