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


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("letter_k"):
		ally.self_ataque(-2000)
	if event.is_action_pressed("letter_q"):
		enemy.self_ataque(-200)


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
	player.base_pa_round()
	
	#1.5
	prepare_turn()


func new_round_start() -> void:
	prepare_turn()
	pass


func prepare_turn() -> void:
	ally.effect_cycle()
	enemy.effect_cycle()
	
	player.get_hand()
	
	entity.choose_itens(ally)


func execute_turn_items() -> void:
	pass


func execute_turn_skipped() -> void:
	pass


func set_player_fighter(al : Fighter) -> void:
	ally = al


func set_enemy_fighter(en : Fighter) -> void:
	enemy = en
