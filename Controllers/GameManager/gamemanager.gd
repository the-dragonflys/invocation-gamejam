extends Node
class_name GameManager

signal game_ended
signal game_ready

@onready var battleman : BattleManager = preload("res://Controllers/BattleManager/BattleManager.tscn").instantiate()
