class_name DialogueView
extends Control

signal dialogue_ended

@onready var textbox : RichTextLabel = $TextLabel
@onready var dialog_sound : AudioStreamPlayer = $DialogueSound
@onready var dialog_timer : Timer = $Timer
@export var dialogue : DialoguePack
var dialogue_size : int 


func _ready() -> void:
	dialogue_ended.connect(_dialogue_ended)


func set_dialog(d : DialoguePack):
	dialogue = d
	dialogue_size = d.get_num_lines()
	play_dialog()


func play_dialog() -> void:
	dialog_timer.start()
	await dialog_timer.timeout
	for i in range(dialogue_size):
		textbox.text = dialogue.get_line(i)
		dialog_sound.play()
		dialog_timer.start()
		await dialog_timer.timeout
	dialogue_ended.emit()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_escape"):
		dialogue_ended.emit()


func _dialogue_ended() -> void:
	dialogue = null
	dialogue_size = 0
	textbox.text = ""
