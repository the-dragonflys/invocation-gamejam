extends Resource
class_name DialoguePack

@export var lines : Array[DialogueLine]

func get_num_lines() -> int:
	return lines.size()

func get_line(idx : int) -> String:
	if (idx >= 0 and idx < lines.size()):
		return lines[idx].text
	else:
		return ""
