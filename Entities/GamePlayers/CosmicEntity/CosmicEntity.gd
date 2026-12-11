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
