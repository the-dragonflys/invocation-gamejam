extends Resource
class_name FighterStats

@export var m_class: FighterClass

var life : int
var strength : int
var defense : int

func create_instance() ->  FighterStats:
	var instance : FighterStats = self.duplicate()
	instance.life = m_class.max_life
	instance.strength = m_class.ori_strength
	instance.defense = m_class.ori_defense
	return instance

func change_life(modifier : int) -> void:
	life = clampi(life + modifier, 0, m_class.max_life)

func change_strength(modifier : int) -> void:
	strength = clampi(strength + modifier, 0, 200)

func change_defense(modifier : int) -> void:
	defense = clampi(defense + modifier, 0, 200)

func check_died() -> bool:
	if life == 0:
		return true
	return false

func get_specific() -> ItemDeck:
	return m_class.specific_deck
