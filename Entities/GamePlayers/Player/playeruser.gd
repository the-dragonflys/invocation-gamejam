class_name PlayerUser
extends PlayerDef

var active_fighters : Dictionary[int, bool] = {0 : true, 1 : true, 
											   2 : true, 3 : true}



#	OVERRIDEN FUNCTIONS
func _setup() -> void:
	team = team.create_instance()
	FighterUpdates.ally_fighter_died.connect(fighter_died)
	FighterUpdates.ally_fighter_choosen.connect(set_fighter)
	set_fighter(0)
func check_if_lost() -> void:
	pass
func change_energy(modifier : int):
	pass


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
