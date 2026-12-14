extends Node2D
class_name MonitorLog

@onready var text_display : RichTextLabel = $RichTextLabel


func _ready() -> void:
	GlobalGameEvents.clear_log.connect(clear_monitor_log)
	GlobalGameEvents.effects.connect(add_text)
	GlobalGameEvents.simple_message.connect(add_simple_text)
	
	text_display.text = ""
	var estilo_vazio := StyleBoxEmpty.new()
	
	var v_scroll := text_display.get_v_scroll_bar()
	v_scroll.mouse_filter = Control.MOUSE_FILTER_IGNORE
	
	v_scroll.add_theme_stylebox_override("scroll", estilo_vazio)
	v_scroll.add_theme_stylebox_override("grabber", estilo_vazio)
	v_scroll.add_theme_stylebox_override("grabber_highlight", estilo_vazio)
	v_scroll.add_theme_stylebox_override("grabber_pressed", estilo_vazio)


func add_text(text : Array[String]) -> void:
	for line in text:
		text_display.append_text(line + "\n")


func clear_monitor_log() -> void:
	text_display.text = ""


func add_simple_text(string : String) -> void:
	text_display.append_text(string + "\n")
