extends Control
class_name ArenaView

@onready var ally_side : FighterView = $Fighters/FighterView as FighterView
@onready var enemy_side : FighterView = $Fighters/FighterView2 as FighterView


func _ready() -> void:
	ArenaUpdate.update_ally.connect(set_al_fighter)
	ArenaUpdate.update_enemy.connect(set_en_fighter)


func set_al_fighter(al : Fighter) -> void:
	ally_side.set_fighter(al)


func set_en_fighter(en : Fighter) -> void:
	enemy_side.set_fighter(en)


func al_fighter_died() -> void:
	ally_side.reset()


func en_enemy_died() -> void:
	enemy_side.reset()
