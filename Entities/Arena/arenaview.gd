extends Control
class_name ArenaView

@onready var ally_side : FighterView = $Fighters/FighterView
@onready var enemy_side : FighterView = $Fighters/FighterView2


func _ready() -> void:
	ArenaUpdate.update_ally.connect(set_al_fighter)
	ArenaUpdate.update_enemy.connect(set_en_fighter)
	FighterUpdates.ally_fighter_died.connect(al_fighter_died)
	FighterUpdates.enemy_fighter_died.connect(en_enemy_died)


func set_al_fighter(al : Fighter) -> void:
	ally_side.set_fighter(al)


func set_en_fighter(en : Fighter) -> void:
	enemy_side.set_fighter(en)


func al_fighter_died(_idx : int) -> void:
	ally_side.reset()


func en_enemy_died() -> void:
	enemy_side.reset()
