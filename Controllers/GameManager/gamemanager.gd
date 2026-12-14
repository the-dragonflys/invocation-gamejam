extends Node
class_name GameManager


@onready var battleman : BattleManager = $BattleManager


func _ready() -> void:
	FighterUpdates.ally_fighter_died.connect(ally_fighter_died)
	FighterUpdates.enemy_fighter_died.connect(enemy_figher_died)


func prepare_first_round() -> void:
	battleman.first_round()


func prepare_round() -> void:
	battleman.prepare_turn()


func ally_fighter_died(_idx : int) -> void:
	await FighterUpdates.ally_fighter_choosen
	prepare_round()


func enemy_figher_died() -> void:
	await FighterUpdates.enemy_fighter_choosen
	prepare_round() 
