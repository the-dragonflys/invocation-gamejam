extends Node2D
class_name MonitorLog

@onready var text_display : RichTextLabel = $RichTextLabel


func add_text(text : Array[String]) -> void:
	for line in text:
		text_display.append_text(line)
