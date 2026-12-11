class_name GameScreens
extends Node

signal game_start

@onready var cutscene : CutscenePlayer = preload("res://Screens/CutscenePlayer/CutscenePlayer.tscn").instantiate()
@onready var desk : Desk = preload("res://Screens/Desk/Desk.tscn").instantiate()
@onready var dialogueview : DialogueView = preload("res://Entities/DialogueView/DialogueView.tscn").instantiate()
@onready var gamemanager : GameManager = preload("res://Controllers/GameManager/GameManager.tscn").instantiate()
var curr_screen : Node2D


func  _ready() -> void:
	gamemanager.game_ended.connect(play_credits)
	
	curr_screen = cutscene
	add_child(curr_screen)
	cutscene.starting_cutscene()
	after_first_cutscene()


func after_first_cutscene() -> void:
	await cutscene.cutscene_ended
	remove_child(curr_screen)
	curr_screen = desk
	add_child(curr_screen)
	await desk.starting_animation_ended
	first_dialog()


func first_dialog() -> void:
	add_child(dialogueview)
	var dialog : DialoguePack = load("res://Objects/DialoguePack/first_dialogue.tres")
	dialogueview.set_dialog(dialog)
	await dialogueview.dialogue_ended
	remove_child(dialogueview)
	game_start.emit()
	#await gamemanager.game_ready
	GlobalGameEvents.game_start.emit()
	desk.start_game()


func fighter_died() -> void: #to show the dialog
	pass


func play_credits() -> void:
	remove_child(curr_screen)
	curr_screen = cutscene
	add_child(curr_screen)
	curr_screen.credits_scene()
	await cutscene.cutscene_ended
	end_game()


func end_game() -> void:
	get_tree().quit(0)
