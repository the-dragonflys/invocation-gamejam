extends Node2D


@onready var brief : Briefcase = $Briefcase
@onready var player : PlayerUser = $PlayerUser

func _ready() -> void:
	player._setup()
	player.set_fighter(0)
	player.briefcase = brief
	player.get_hand()
