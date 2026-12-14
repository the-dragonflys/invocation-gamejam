class_name PlayerDef extends Node

@export var team : FighterTeam
var hand : ItemHand = ItemHand.new().create_instance()
var lost : bool = false


func get_selected_items() -> Array[Item]:
	return hand.get_selected_items()


func setup_specific_deck() -> void:
	hand.set_specific(team.get_fighter())


func someone_lost() -> void:
	GlobalGameEvents.player_lost.emit()


func clear_selected() -> void:
	hand.reset_selected_hand()
