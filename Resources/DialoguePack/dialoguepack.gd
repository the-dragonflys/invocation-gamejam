extends Resource
class_name DialoguePack

@export var lines : Array[DialogueLine]

func get_num_lines() -> int:
	return lines.size()

func get_line(idx : int) -> String:
	return lines[idx].text
