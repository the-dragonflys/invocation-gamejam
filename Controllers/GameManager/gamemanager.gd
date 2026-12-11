extends Node
class_name GameManager

signal game_ended
signal game_ready

@onready var battleman : BattleManager = preload("res://Controllers/BattleManager/BattleManager.tscn").instantiate()


func prepare_first_round() -> void:
	battleman.first_round()
	await battleman.round_prepared
	game_ready.emit()


func prepare_round() -> void:
	battleman.new_round_start()
	await battleman.round_prepared
	game_ready.emit()


func player_lost() -> void:
	game_ended.emit()
