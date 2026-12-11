extends Node2D
class_name FighterView

@onready var sprite2d : Sprite2D = $Sprite2D as Sprite2D

func set_fighter(fight : Fighter):
	sprite2d.texture = fight.art
	sprite2d.scale = Vector2(0.4, 0.4)


func reset() -> void:
	sprite2d.texture = null
