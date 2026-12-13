class_name ItemUI
extends Control


enum ItemStates{
	IDLE = 0,
	HOVER = 1,
	SELECTED = 2,
}

@export var item : Item : set = set_item
@onready var icon : TextureRect = $TextureRect
var state : ItemStates = ItemStates.IDLE


func set_item(it : Item) -> void:
	if not is_node_ready():
		await ready
	
	item = it
	icon.texture = item.art[0]
	icon.scale = Vector2(0.38, 0.38)
	tooltip_text = "[font_size=25]{a}[/font_size] \n".format({"a" : it.item_name})
	tooltip_text += it.description + "\n"
	tooltip_text += "[color=#fce100][font_size=20]Custo: {c}[/font_size][/color]".format({"c" : it.cost})


func _on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_mouse_left"):
		if state == ItemStates.HOVER:
			icon.texture = item.art[2]
			state = ItemStates.SELECTED
			PaSignals.add_used_pa.emit(item.cost)
		elif state == ItemStates.SELECTED:
			icon.texture = item.art[1]
			state = ItemStates.HOVER
			PaSignals.add_used_pa.emit(item.cost * (-1))


func _on_mouse_entered() -> void:
	if state == ItemStates.IDLE:
		state = ItemStates.HOVER
		icon.texture = item.art[1]


func _on_mouse_exited() -> void:
	if state != ItemStates.SELECTED:
		state = ItemStates.IDLE
		icon.texture = item.art[0]


func is_selected() -> bool:
	if state == ItemStates.SELECTED:
		return true
	return false


func _make_custom_tooltip(for_text: String) -> Object:
	var panel := PanelContainer.new()
	panel.theme_type_variation = &"TooltipPanel"

	var label := RichTextLabel.new()
	label.bbcode_enabled = true
	label.fit_content = true
	label.scroll_active = false
	label.text = for_text
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.custom_minimum_size.x = 300 # Define a largura da caixa (em pixels)
	label.theme_type_variation = &"TooltipLabel"

	panel.add_child(label)
	return panel


func deselect_item() -> void:
	state = ItemStates.IDLE
	icon.texture = item.art[0]
