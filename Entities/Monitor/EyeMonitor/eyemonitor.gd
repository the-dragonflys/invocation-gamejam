extends Control
class_name EyeMonitor


@onready var eyetexture : TextureRect = $eyetexture
var fighter_eyepack : FighterEyes


func set_eyepack(fighter : Fighter) -> void:
	fighter_eyepack = fighter.eyes


func set_eye(idx : int) -> void:
	eyetexture.texture = fighter_eyepack.eyes_texture[idx]


func fighter_died() -> void:
	eyetexture.texture = null
