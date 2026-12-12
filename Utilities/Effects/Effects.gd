extends Resource
class_name Effects

enum Types {
	BUFF,
	DEBUFF
}

enum Affects {
	LIFE,
	STRENGTH,
	DEFENSE,
	ESTADO
}

@export var tipo : Effects.Types
@export var stat_afetado : Effects.Affects
@export var valor : int
@export var estado : States.Types
@export var tempoEmRounds : int

func create_instance() -> Effects:
	var instance : Effects = self.duplicate()
	return instance

func iterar_efeito() -> void:
	tempoEmRounds -= 1

func checar_efeito_ativo() -> bool:
	if tempoEmRounds <= 0:
		return false
	return true
