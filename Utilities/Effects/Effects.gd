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

var tipo : Effects.Types
var stat_afetado : Effects.Affects
var valor : int
var estado : States.Types
var tempoEmRounds : int

func create_instance() -> Effects:
	var instance : Effects = self.duplicate()
	return instance

func iterar_efeito() -> void:
	tempoEmRounds -= 1

func checar_efeito_ativo() -> bool:
	if tempoEmRounds <= 0:
		return false
	return true
