extends Control
class_name Briefcase

signal selected_items(items : Array[int])

@export var ui_items : Array[ItemUI]


func _ready() -> void:
	GlobalGameEvents.confirm_button.connect(get_selected_items)


func _get_hand(hand : Array[Item]) -> void:
	for i in range(ui_items.size()):
		ui_items[i].set_item(hand[i])


func get_selected_items() -> void:
	var ret : Array[int]
	for i in range(ui_items.size()):
		if ui_items[i].is_selected():
			ret.append(i)
	
	selected_items.emit(ret)
