extends Node
class_name BattleManager


signal turn_prepared
signal fighter_changed

@onready var player : PlayerUser = $PlayerUser
@onready var entity : CosmicEntity = $CosmicEntity
var ally : Fighter
var enemy : Fighter


func _ready() -> void:
	GlobalGameEvents.confirm_button.connect(execute_turn_items)
	GlobalGameEvents.skip_button.connect(execute_turn_skipped)


func first_round() -> void:
	print("reaching")
	
	#1.1
	player._setup()
	
	#1.2
	entity._setup()
	
	#1.3
	entity.set_fighter()
	
	#1.4
	player.set_fighter(0)
	
	#1.5
	prepare_turn()


func new_round_start() -> void:
	turn_start()
	pass


func prepare_turn() -> void:
	#1.
	
	turn_start()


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
