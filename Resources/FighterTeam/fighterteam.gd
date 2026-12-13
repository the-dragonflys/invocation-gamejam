class_name FighterTeam
extends Resource

@export var components : Array[Fighter]
var curr_fighter : Fighter
var curr_idx : int

func create_instance() -> FighterTeam:
	var instance : FighterTeam = self.duplicate()
	return instance

func change_fighter(idx : int) -> void:
	var ret : Fighter
	curr_idx = idx
	ret = components[curr_idx]
	ret = ret.create_instance()
	ret.set_idx(curr_idx)
	curr_fighter = ret
	
	match curr_fighter.time:
		Fighter.AlliedTo.ALLY:
			ArenaUpdate.update_ally.emit(curr_fighter)
		Fighter.AlliedTo.ENEMY:
			ArenaUpdate.update_enemy.emit(curr_fighter)

func get_fighter() -> Fighter:
	return curr_fighter
