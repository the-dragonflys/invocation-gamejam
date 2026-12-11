extends Control
class_name ControllerButtons


@onready var buttons_sprite : AnimatedSprite2D = $Buttons
var can_confirm : bool = false


func _ready() -> void:
	PaSignals.can_act.connect(allow_confirm_button)
	PaSignals.too_expensive_pa.connect(block_confirm_button)


func allow_confirm_button() -> void:
	can_confirm = true
	buttons_sprite.play("Idle")


func block_confirm_button() -> void:
	can_confirm = false
	buttons_sprite.play("Idle")


func _on_confirm_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if can_confirm:
		if event.is_action_pressed("ui_mouse_left"):
			GlobalGameEvents.confirm_button.emit()

func _on_skip_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("ui_mouse_left"):
		GlobalGameEvents.skip_button.emit()
