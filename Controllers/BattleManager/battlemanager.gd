extends Node
class_name BattleManager

signal turn_prepared
signal fighter_changed

@onready var player : PlayerUser = preload("res://Entities/GamePlayers/Player/PlayerUser.tscn").instantiate()
@onready var entity : CosmicEntity = preload("res://Entities/GamePlayers/CosmicEntity/CosmicEntity.tscn").instantiate()
var ally : Fighter
var enemy : Fighter


func _ready() -> void:
	GlobalGameEvents.confirm_button.connect(execute_turn_items)
	GlobalGameEvents.skip_button.connect(execute_turn_skipped)


func first_round() -> void:
	turn_start()
	pass


func new_round_start() -> void:
	turn_start()
	pass


func turn_start() -> void:
	turn_prepared.emit()


func execute_turn_items() -> void:
	await GlobalGameEvents.items_prepared


func execute_turn_skipped() -> void:
	pass


func set_player_fighter(al : Fighter) -> void:
	ally = al
	fighter_changed.emit()


func set_enemy_fighter(en : Fighter) -> void:
	enemy = en
	fighter_changed.emit()
