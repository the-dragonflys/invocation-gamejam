class_name PlayerUser
extends PlayerDef

const base_pa : int = 6
const skip_pa : int = 3

var active_fighters : Dictionary[int, bool] = {0 : true, 1 : true, 
											   2 : true, 3 : true}



#	OVERRIDEN FUNCTIONS
func _setup() -> void:
	FighterUpdates.ally_fighter_died.connect(fighter_died)
	FighterUpdates.ally_fighter_choosen.connect(set_fighter)
	team = team.create_instance()
	hand = hand.create_instance()
	hand.set_hand_size(6)
	set_fighter(0)


func check_if_lost() -> void:
	var count : int = 0
	for pair in active_fighters:
		if active_fighters[pair] == false:
			count+=1
	
	if (count == 4):
		lost = true
		someone_lost()


#	FIGHTER RELATED
func fighter_died(idx : int) -> void:
	active_fighters[idx] = false
	check_if_lost()
	if not lost:
		await FighterUpdates.ally_fighter_choosen


func set_fighter(idx : int) -> void:
	if not active_fighters[idx]:
		return
	
	team.change_fighter(idx)
	setup_specific_deck()
