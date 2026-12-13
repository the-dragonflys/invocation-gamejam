extends Node
class_name GameManager


@onready var battleman : BattleManager = $BattleManager


func prepare_first_round() -> void:
	battleman.first_round()


func prepare_round() -> void:
	battleman.new_round_start()
