extends Resource
class_name Action

enum Types{
	ATTACK=0,
	EFFECT,
	INSTANT_HEAL,
}

enum Target{
	SELF = 0,
	ENEMY,
}


@export var tipo : Types
@export var alvo : Target
@export var ataque : int
@export_multiline var log_text : String 
@export var efeito : Effects
