extends Resource
class_name Effects


enum Affects {
	LIFE = 0,
	STRENGTH = 1,
	DEFENSE = 2,
	ESTADO = 3
}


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
