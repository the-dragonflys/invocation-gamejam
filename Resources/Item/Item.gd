class_name Item extends Resource #Classe abstrata para Items

## [b]Enum que define o tipo do item[/b][br][br]
## São eles:[br]
## [color=lightgreen]ATTACK[br]CONTROL[br]BUFF[br]DEBUFF[br]HEAL[/color]
enum Types { #Enum para os tipos de items
	ATTACK = 0, 
	CONTROL = 1, 
	BUFF = 2, 
	DEBUFF = 3, 
	HEAL = 4,
}

#propriedades da classe Item
@export_group("Visual")
@export var art : Array[Texture]

@export_group("Details")
@export var item_name: String
@export var item_typ: Types
@export_multiline var description : String
@export var cost : int
@export var ai_value : int

@export_group("Effects")
@export var actions : Array[Action]


#	the item logic will be implemented here now
func use_item(user : Fighter, poss_target : Fighter) -> void:
	for act in actions:
		match act.tipo:
			Action.Types.ATTACK:
				if act.alvo == Action.Target.SELF:
					user.self_ataque(act.ataque)
				else:
					user.atacar(act.ataque, poss_target)
			Action.Types.EFFECT:
				if act.alvo == Action.Target.SELF:
					user.apply_efeito(act.efeito)
				else:
					poss_target.apply_efeito(act.efeito)
			Action.Types.INSTANT_HEAL:
				if act.alvo == Action.Target.SELF:
					user.heal(act.ataque)
				else:
					poss_target.heal(act.ataque)


func visualize_item_txt() -> String:
	var ret : String = ""
	for act in actions:
		ret += act.log_text
		ret += "\n"
	return ret


func get_actions_size() -> int:
	return actions.size()
