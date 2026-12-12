extends PlayerDef
class_name CosmicEntity

var soundPlaying : bool = false
var can_play = false
var next_idx : int = 0




#	OVERRIDEN FUNCTIONS
func _setup() -> void:
	team = team.create_instance()
	FighterUpdates.enemy_fighter_died.connect(fighter_died)
	set_fighter()
func check_if_lost() -> void:
	pass


#	FIGHTER RELATED
func set_fighter() -> void:
	team.change_fighter(next_idx)
	next_idx += 1
	setup_specific_deck()
func fighter_died() -> void:
	check_if_lost()
	if not lost:
		set_fighter()
