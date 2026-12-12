class_name ItemUI
extends Control

const BASE_STYLEBOX = preload("res://Entities/Briefcase/ItemUI/item_ui_base.tres")
const HOVER_STYLEBOX = preload("res://Entities/Briefcase/ItemUI/item_ui_detailed.tres")
const SELECTED_STYLEBOX = preload("res://Entities/Briefcase/ItemUI/item_ui_selected.tres")

enum ItemStates{
	IDLE = 0,
	HOVER = 1,
	SELECTED = 2,
}

@export var item : Item : set = set_item
@onready var icon : TextureRect = $TextureRect
@onready var panel: Panel = $Panel
var state : ItemStates = ItemStates.IDLE


func set_item(it : Item) -> void:
	if not is_node_ready():
		await ready
	
	item = it
	icon.texture = item.art
	icon.scale = Vector2(0.38, 0.38)
	tooltip_text = it.item_name + "\n" + it.description


func _on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_mouse_left"):
		if state == ItemStates.HOVER:
			panel.set("theme_override_styles/panel", SELECTED_STYLEBOX)
			state = ItemStates.SELECTED
			PaSignals.add_used_pa.emit(item.cost)
		elif state == ItemStates.SELECTED:
			panel.set("theme_override_styles/panel", BASE_STYLEBOX)
			state = ItemStates.IDLE
			PaSignals.add_used_pa.emit(item.cost * (-1))


func _on_mouse_entered() -> void:
	if state == ItemStates.IDLE:
		state = ItemStates.HOVER
		panel.set("theme_override_styles/panel", HOVER_STYLEBOX)


func _on_mouse_exited() -> void:
	if state != ItemStates.SELECTED:
		state = ItemStates.IDLE
		panel.set("theme_override_styles/panel", BASE_STYLEBOX)


func is_selected() -> bool:
	if state == ItemStates.SELECTED:
		return true
	return false
