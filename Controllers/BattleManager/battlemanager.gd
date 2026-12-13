extends Node
class_name BattleManager


@onready var player : PlayerUser = $PlayerUser
@onready var entity : CosmicEntity = $CosmicEntity
var ally : Fighter
var enemy : Fighter


func _ready() -> void:
	GlobalGameEvents.confirm_button.connect(execute_turn_items)
	GlobalGameEvents.skip_button.connect(execute_turn_skipped)
	ArenaUpdate.update_ally.connect(set_player_fighter)
	ArenaUpdate.update_enemy.connect(set_enemy_fighter)


func first_round() -> void:
	print("reaching")
	
	#1.1
	player._setup()
	
	#1.2
	entity._setup()
	
	#1.3
	entity.set_next_fighter()
	
	#1.4
	player.set_fighter(0)
	
	#1.5
	prepare_turn()


func new_round_start() -> void:
	turn_start()
	pass


func prepare_turn() -> void:
	player.get_hand()
	entity.choose_itens(ally)
	
	
	turn_start()


func turn_start() -> void:
	pass


func execute_turn_items() -> void:
	await GlobalGameEvents.items_prepared


func execute_turn_skipped() -> void:
	pass


func set_player_fighter(al : Fighter) -> void:
	ally = al


func set_enemy_fighter(en : Fighter) -> void:
	enemy = en
