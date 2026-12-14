extends Node
class_name BattleManager


@onready var player : PlayerUser = $PlayerUser
@onready var entity : CosmicEntity = $CosmicEntity
var ally : Fighter
var enemy : Fighter
var fighter_died : bool = false


func _ready() -> void:
	GlobalGameEvents.confirm_button.connect(execute_confirm_turn)
	GlobalGameEvents.skip_button.connect(execute_skipped_turn)
	ArenaUpdate.update_ally.connect(set_player_fighter)
	ArenaUpdate.update_enemy.connect(set_enemy_fighter)
	FighterUpdates.ally_fighter_died.connect(someone_died.unbind(1))
	FighterUpdates.enemy_fighter_died.connect(someone_died)


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("letter_k"):
		ally.self_ataque(-2000)
	if event.is_action_pressed("letter_q"):
		enemy.self_ataque(-200)
	if event.is_action_pressed("p"):
		prepare_turn()


func first_round() -> void:
	#print("reaching")
	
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


func prepare_turn() -> void:
	GlobalGameEvents.clear_log.emit()
	ally.effect_cycle()
	enemy.effect_cycle()
	
	player.clear_selected()
	entity.clear_selected()
	
	player.get_hand()
	
	entity.choose_itens(ally)


func execute_confirm_turn() -> void:
	#1. Make the AI attack
	await GlobalGameEvents.items_prepared
	await get_tree().create_timer(0.5).timeout
	
	#ai's turn
	if enemy.stunned():
		var aux : String = "{f} IS STUNNED.\n".format({"f" : enemy.nome})
		GlobalGameEvents.simple_message.emit(aux)
	else:
		for item in entity.get_selected_items():
			item.use_item(enemy, ally)
			enemy.check_curr_state()
			ally.check_curr_state()
			await get_tree().create_timer(2).timeout
	
	if fighter_died:
		fighter_died = false
		GlobalGameEvents.turn_finalized.emit()
		GlobalGameEvents.clear_log.emit()
		return
	
	#players turn
	if ally.stunned():
		var aux : String = "{f} IS STUNNED.".format({"f" : ally.nome})
		GlobalGameEvents.simple_message.emit(aux)
	else:
		for item in player.get_selected_items():
			print(item.item_name + "\n")
			GlobalGameEvents.simple_message.emit(item.visualize_item_txt())
			item.use_item(ally, enemy)
			enemy.check_curr_state()
			ally.check_curr_state()
			await get_tree().create_timer(5).timeout
			if fighter_died:
				fighter_died = false
				await get_tree().create_timer(2).timeout
				GlobalGameEvents.clear_log.emit()
				await get_tree().create_timer(3).timeout
				GlobalGameEvents.turn_finalized.emit()
				return
			
	
	print("ENEMY's LIFE: {i}\n".format({"i" : enemy.stats.life}))
	
	await get_tree().create_timer(2).timeout
	GlobalGameEvents.clear_log.emit()
	await get_tree().create_timer(3).timeout
	GlobalGameEvents.turn_finalized.emit()
	if fighter_died:
		fighter_died = false
		return
	prepare_turn()


func execute_skipped_turn() -> void:
	#1. Make the AI attack
	await get_tree().create_timer(0.5).timeout
	if enemy.stunned():
		var aux : String = "{f} IS STUNNED.".format({"f" : enemy.nome})
		GlobalGameEvents.simple_message.emit(aux)
	else:
		for item in entity.get_selected_items():
			item.use_item(enemy, ally)
			enemy.check_curr_state()
			ally.check_curr_state()
			await get_tree().create_timer(2).timeout
	
	await get_tree().create_timer(2).timeout
	GlobalGameEvents.clear_log.emit()
	await get_tree().create_timer(3).timeout
	GlobalGameEvents.turn_finalized.emit()
	if fighter_died:
		fighter_died = false
		return
	prepare_turn()


func set_player_fighter(al : Fighter) -> void:
	ally = al


func set_enemy_fighter(en : Fighter) -> void:
	enemy = en


func someone_died() -> void:
	fighter_died = true
