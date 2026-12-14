class_name PlayerUser
extends PlayerDef


var briefcase : Briefcase
const base_pa : int = 6
const skip_pa : int = 3
var pa : int = base_pa
var active_fighters : Dictionary[int, bool] = {0 : true, 1 : true, 
											   2 : true, 3 : true}
var curr_pa_used : int = 0


func _ready() -> void:
	FighterUpdates.ally_fighter_died.connect(fighter_died)
	FighterUpdates.ally_fighter_choosen.connect(set_fighter)
	PaSignals.add_used_pa.connect(add_poss_pa)
	GlobalGameEvents.briefcase_to_player.connect(set_briefcase)
	GlobalGameEvents.confirm_button.connect(base_pa_round)
	GlobalGameEvents.skip_button.connect(skip)


#	OVERRIDEN FUNCTIONS
func _setup() -> void:
	team = team.create_instance()
	hand = hand.create_instance()
	hand.set_hand_size(6)


func fighter_died(idx : int) -> void:
	active_fighters[idx] = false
	check_if_lost()
	if not lost:
		await FighterUpdates.ally_fighter_choosen


func set_fighter(idx : int) -> void:
	if not active_fighters[idx]:	#apesar que isso nunca vai ser verdade(creio eu)
		return						#melhor prevenir q remediar
	
	team.change_fighter(idx)
	setup_specific_deck()


func add_poss_pa(modifier : int) -> void:
	curr_pa_used += modifier
	check_poss_pa()


func check_poss_pa() -> void:
	PaSignals.view_used_pa.emit(curr_pa_used)
	if curr_pa_used == 0 or curr_pa_used > pa:
		PaSignals.cant_act.emit()
	else:
		PaSignals.can_act.emit()


func set_briefcase(brief : Briefcase) -> void:
	briefcase = brief
	briefcase.selected_items.connect(catch_choosen_itens)


func get_hand() -> void:
		#	1. set a hand in ItemHand
	hand.set_hand()
	
		#	2. expose the hand in the briefcase
	briefcase._get_hand(hand.get_hand()) 


func catch_choosen_itens(itens : Array[int]) -> void:
	for obj_idx in itens:
		hand.selected_item(obj_idx)
	
	#test if its working
	#var aux = hand.get_selected_items()
	#for item in aux:
	#	print(item.item_name + "\n")
	GlobalGameEvents.items_prepared.emit()


func check_if_lost() -> void:
	var count : int = 0
	for pair in active_fighters:
		if active_fighters[pair] == false:
			count+=1
	
	if (count == 4):
		lost = true
		someone_lost()


func update_pa(pa_next : int) -> void:
	pa = pa_next
	curr_pa_used = 0
	PaSignals.get_max_pa.emit(pa)


func base_pa_round() -> void:
	update_pa(base_pa)


func skip() -> void:
	update_pa(base_pa + skip_pa)
