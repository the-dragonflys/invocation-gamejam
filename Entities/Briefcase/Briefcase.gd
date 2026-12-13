class_name Briefcase
extends Control

signal selected_items(items : Array[int])

@export var ui_items : Array[ItemUI]


func _ready() -> void:
	GlobalGameEvents.confirm_button.connect(get_selected_items)
	GlobalGameEvents.skip_button.connect(_skipped)


func _get_hand(hand : Array[Item]) -> void:
	for i in range(hand.size()):
		ui_items[i].set_item(hand[i])


func get_selected_items() -> void:
	var ret : Array[int]
	for i in range(ui_items.size()):
		if ui_items[i].is_selected():
			ui_items[i].deselect_item()
			ret.append(i)
	
	selected_items.emit(ret)


func _skipped() -> void:
	for ui in ui_items:
		ui.deselect_item()
