extends Node
class_name GameScreens

@onready var cutscene : CutscenePlayer = preload("res://Screens/CutscenePlayer/CutscenePlayer.tscn").instantiate()
@onready var desk : Desk = preload("res://Screens/Desk/Desk.tscn").instantiate()
@onready var dialogueview : DialogueView = preload("res://Entities/DialogueView/DialogueView.tscn").instantiate()
@onready var gamemanager : GameManager = preload("res://Controllers/GameManager/GameManager.tscn").instantiate()
var curr_screen : Node2D


func  _ready() -> void:
	gamemanager.game_ended.connect(play_credits)
	add_child(gamemanager)
	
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
	#gamemanager.prepare_first_round()
	#await gamemanager.game_ready
	desk.start_game()


func ally_fighter_died() -> void: #to show the dialog
	add_child(dialogueview)
	var dialog : DialoguePack = load("res://Objects/DialoguePack/choose_your_fighter.tres")
	dialogueview.set_dialog(dialog)


func ally_fighter_choosen() -> void:
	remove_child(dialogueview)


func play_credits() -> void:
	remove_child(curr_screen)
	curr_screen = cutscene
	add_child(curr_screen)
	curr_screen.credits_scene()
	await cutscene.cutscene_ended
	end_game()


func end_game() -> void:
	get_tree().quit(0)
