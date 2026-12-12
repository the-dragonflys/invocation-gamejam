extends PlayerDef
class_name CosmicEntity

var soundPlaying : bool = false
var can_play = false
var next_idx : int = 0

#	OVERRIDEN FUNCTIONS
func _setup() -> void:
	team = team.create_instance()
	GlobalSignals.enemy_fighter_died.connect(fighter_died)
	set_fighter()
func check_if_lost() -> void:
	if death_counter == 4:
		GlobalSignals.entity_lost.emit()
		lost = true

#	FIGHTER RELATED
func set_fighter() -> void:
	curr_fighter = team.get_fighter(next_idx)
	next_idx += 1
	itempile.set_specific(curr_fighter.specific_deck)
	update_figher_view()
func fighter_died() -> void:
	death_counter += 1
	check_if_lost()
	if not lost:
		set_fighter()

# Battle_AI
func choose_itens(player_char : Fighter) -> void:
	var entity_char : Fighter = team.get_fighter()
	var entity_hand : ItemHand = hand
	
	for i in range(0, 3):
		if entity_hand.get_selected_size() < 1:
			first_item(entity_char, player_char, entity_hand)
		other_itens(entity_char, player_char, entity_hand)

func find_heal_item(entity_hand : ItemHand) -> bool:
	var e_hand = entity_hand.hand
	for i in range(entity_hand.get_hand_size()):
		if e_hand[i].item_typ == Item.Types.HEAL:
			entity_hand.selected_item(i)
			entity_hand.remove_item_hand(i)
			return true
	return false
	
func find_attack_item(entity_hand : ItemHand) -> bool:
	var e_hand = entity_hand.hand
	for i in range(entity_hand.get_hand_size()):
		if e_hand[i].item_typ == Item.Types.ATTACK:
			entity_hand.selected_item(i)
			entity_hand.remove_item_hand(i)
			return true
	return false
	
func find_attack_buff(entity_hand : ItemHand) -> bool:
	var e_hand = entity_hand.hand
	for i in range(entity_hand.get_hand_size()):
		if e_hand[i].item_typ == Item.Types.BUFF && e_hand[i].actions[0].efeito.stat_afetado == Effects.Affects.STRENGTH && e_hand[i].actions[0].alvo == Action.Target.SELF:
			entity_hand.selected_item(i)
			entity_hand.remove_item_hand(i)
			return true
	return false
	
func find_attack_debuff(entity_hand : ItemHand) -> bool:
	var e_hand = entity_hand.hand
	for i in range(entity_hand.get_hand_size()):
		if e_hand[i].item_typ == Item.Types.DEBUFF && e_hand[i].actions[0].efeito.stat_afetado == Effects.Affects.STRENGTH && e_hand[i].actions[0].alvo == Action.Target.ENEMY:
			entity_hand.selected_item(i)
			entity_hand.remove_item_hand(i)
			return true
	return false
	
func first_item(entity_char : Fighter, player_char : Fighter, entity_hand : ItemHand) -> void:
	var e_maxLife_percentage : int = (25*entity_char.m_class.max_life)/100
	var p_maxLife_percentage : int = (25*player_char.m_class.max_life)/100
	
	if entity_char.stats.life <= e_maxLife_percentage:
		if find_heal_item(entity_hand) == true:
			return
	
	if player_char.stats.life <= p_maxLife_percentage:
		if find_attack_item(entity_hand) == true:
			return
	
	if player_char.stats.life <= (2 * p_maxLife_percentage):
		if find_attack_buff(entity_hand) == true:
			return
	
	if player_char.stats.life >= (3 * p_maxLife_percentage):
		if find_attack_debuff(entity_hand) == true:
			return
	
	var random : int = randi_range(0, entity_hand.get_hand_size() - 1)
	entity_hand.selected_item(random)
	entity_hand.remove_item_hand(random)

func apply_itens(clone_entity_char : Fighter, clone_player_char : Fighter, entity_hand : ItemHand) -> void:
	var itens_selected : Array[Item] = entity_hand.itens_selected
	for i in range(entity_hand.get_selected_size()):
		if itens_selected[i].item_typ == Item.Types.HEAL:
			if itens_selected[i].get_actions_size() > 1:
				for j in range(itens_selected[i].get_actions_size()):
					if itens_selected[i].actions[j].tipo == Action.Types.ATTACK:
						clone_player_char.stats.life -= itens_selected[i].actions[j].efeito.valor
					elif itens_selected[i].actions[j].alvo == Action.Target.ENEMY:
						if itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.STRENGTH:
								clone_player_char.stats.strength -= itens_selected[i].actions[j].efeito.valor
						elif itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.DEFENSE:
								clone_player_char.stats.defense -= itens_selected[i].actions[j].efeito.valor
					else:
						if itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.LIFE:
								clone_entity_char.stats.life += itens_selected[i].actions[j].efeito.valor
						elif itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.STRENGTH:
								clone_entity_char.stats.strength += itens_selected[i].actions[j].efeito.valor
						elif itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.DEFENSE:
								clone_entity_char.stats.defense += itens_selected[i].actions[j].efeito.valor
			else:
				clone_entity_char.stats.life += itens_selected[i].actions[0].efeito.valor
		if itens_selected[i].item_typ == Item.Types.ATTACK:
			if itens_selected[i].get_actions_size() > 1:
				for j in range(itens_selected[i].get_actions_size()):
					if itens_selected[i].actions[j].tipo == Action.Types.ATTACK:
						clone_player_char.stats.life -= itens_selected[i].actions[j].efeito.valor
					elif itens_selected[i].actions[j].alvo == Action.Target.ENEMY:
						if itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.STRENGTH:
								clone_player_char.stats.strength -= itens_selected[i].actions[j].efeito.valor
						elif itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.DEFENSE:
								clone_player_char.stats.defense -= itens_selected[i].actions[j].efeito.valor
					else:
						if itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.LIFE:
								clone_entity_char.stats.life += itens_selected[i].actions[j].efeito.valor
						elif itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.STRENGTH:
								clone_entity_char.stats.strength += itens_selected[i].actions[j].efeito.valor
						elif itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.DEFENSE:
								clone_entity_char.stats.defense += itens_selected[i].actions[j].efeito.valor
			else:
				clone_player_char.stats.life -= itens_selected[i].actions[0].efeito.valor
		if itens_selected[i].item_typ == Item.Types.BUFF:
			if itens_selected[i].get_actions_size() >= 1:
				for j in range(itens_selected[i].get_actions_size()):
					if itens_selected[i].actions[j].tipo == Action.Types.ATTACK:
						clone_player_char.stats.life -= itens_selected[i].actions[j].efeito.valor
					elif itens_selected[i].actions[j].alvo == Action.Target.ENEMY:
						if itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.STRENGTH:
								clone_player_char.stats.strength -= itens_selected[i].actions[j].efeito.valor
						elif itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.DEFENSE:
								clone_player_char.stats.defense -= itens_selected[i].actions[j].efeito.valor
					else:
						if itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.LIFE:
								clone_entity_char.stats.life += itens_selected[i].actions[j].efeito.valor
						elif itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.STRENGTH:
								clone_entity_char.stats.strength += itens_selected[i].actions[j].efeito.valor
						elif itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.DEFENSE:
								clone_entity_char.stats.defense += itens_selected[i].actions[j].efeito.valor
		if itens_selected[i].item_typ == Item.Types.DEBUFF:
			if itens_selected[i].get_actions_size() >= 1:
				for j in range(itens_selected[i].get_actions_size()):
					if itens_selected[i].actions[j].tipo == Action.Types.ATTACK:
						clone_player_char.stats.life -= itens_selected[i].actions[j].efeito.valor
					elif itens_selected[i].actions[j].alvo == Action.Target.ENEMY:
						if itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.STRENGTH:
								clone_player_char.stats.strength -= itens_selected[i].actions[j].efeito.valor
						elif itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.DEFENSE:
								clone_player_char.stats.defense -= itens_selected[i].actions[j].efeito.valor
					else:
						if itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.LIFE:
								clone_entity_char.stats.life += itens_selected[i].actions[j].efeito.valor
						elif itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.STRENGTH:
								clone_entity_char.stats.strength += itens_selected[i].actions[j].efeito.valor
						elif itens_selected[i].actions[j].efeito.stat_afetado == Effects.Affects.DEFENSE:
								clone_entity_char.stats.defense += itens_selected[i].actions[j].efeito.valor

func other_itens(entity_char : Fighter, player_char : Fighter, entity_hand : ItemHand) -> void:
	var e_maxLife_percentage : int = (25*entity_char.m_class.max_life)/100
	var p_maxLife_percentage : int = (25*player_char.m_class.max_life)/100
	var clone_entity_char : Fighter = entity_char.duplicate(true)
	var clone_player_char : Fighter = player_char.duplicate(true)
	
	apply_itens(clone_entity_char, clone_player_char, entity_hand)
	
	if clone_entity_char.stats.life <= e_maxLife_percentage:
		if find_heal_item(entity_hand) == true:
			return

	if clone_player_char.stats.life <= p_maxLife_percentage:
		if find_attack_item(entity_hand) == true:
			return
	
	if clone_player_char.stats.life <= (2 * p_maxLife_percentage):
		if find_attack_buff(entity_hand) == true:
			return
	
	if clone_player_char.stats.life >= (3 * p_maxLife_percentage):
		if find_attack_debuff(entity_hand) == true:
			return
	
	var random : int = randi_range(0, entity_hand.get_hand_size() - 1)
	entity_hand.selected_item(random)
	entity_hand.remove_item_hand(random)
