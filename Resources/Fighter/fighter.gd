class_name Fighter extends Resource #Classe abstrata Fighter

enum AlliedTo{
	ALLY = 0,
	ENEMY,
}

@export_group("Base Details")
@export var nome : String
@export var stats : FighterStats
@export var time : AlliedTo
@export var art : Texture
@export var eyes : FighterEyes
var estado : States.Types = States.Types.IDLE
var efeitos : Array[Effects]
var curr_idx : int


func create_instance() -> Fighter:
	var instance : Fighter = self.duplicate()
	instance.stats = stats.create_instance()
	instance.changes_feedback()
	return instance


func set_idx(idx : int) -> void:
	curr_idx = idx


func self_ataque(forca : int) -> void:
	stats.change_life(forca)


func atacar(forca : int, other : Fighter) -> void:
	var damage : float
	var percentage : float = (stats.strength as float) / (other.stats.defense as float)
	
	damage = (forca as float) * percentage
	if estado == States.Types.SHOTGUN:
		damage *= 3
	other.stats.change_life(floor(damage) as int)
	print(damage)


func heal(modifier : int) -> void:
	print("HEALING:")
	print(stats.life)
	print("\n")
	stats.change_life(modifier)
	print(stats.life)


func apply_efeito(act : Effects) -> void:
	match act.stat_afetado:
		Effects.Affects.STRENGTH:
			stats.change_strength(act.valor)
		Effects.Affects.DEFENSE:
			stats.change_defense(act.valor)
		Effects.Affects.ESTADO:
			update_estado(act.estado)
	
	if (act.checar_efeito_ativo()):
		var instance = act.create_instance()
		efeitos.append(instance)


func effect_cycle() -> void:
	if efeitos.is_empty():
		return
	
	var feedback_text : Array[String]
	
	var remove : Array[Effects]
	
	for efeito in efeitos:
		if efeito.stat_afetado == Effects.Affects.LIFE:
			stats.change_life(efeito.valor)
		
		efeito.iterar_efeito()
		if not efeito.checar_efeito_ativo():
			if efeito.stat_afetado == Effects.Affects.ESTADO:
				reset_estado()
			elif efeito.stat_afetado != Effects.Affects.LIFE:
				efeito.valor *= -1
				apply_efeito(efeito)
				remove.append(efeito)
			continue
		
		
		var aux_dict : Dictionary[int, String]
		aux_dict = {0 : "LIFE", 1 : "STRENGTH", 2 : "DEFENSE", 3 : "ESTADO"}
		var st_dict : Dictionary[int, String]
		st_dict = {0 : "IDLE", 1 : "STUNNED", 2 : "PATIENT", 3 : "SHOTGUN"}
		
		var aux : String = "{f}'s ".format({"f" : nome})
		aux += " {e}: ".format({"e" : aux_dict[efeito.stat_afetado]})
		if efeito.stat_afetado == Effects.Affects.ESTADO:
			aux += "{s}".format({"s" : st_dict[efeito.estado]})
		else:
			aux += "{v}".format({"v" : efeito.valor})
			if efeito.stat_afetado != Effects.Affects.LIFE:
				aux += "%"
		
		aux += "\nTURNS LEFT: {t}\n".format({"t" : efeito.tempoEmRounds})
		feedback_text.append(aux)
	
	for item in remove:
		efeitos.erase(item)
	remove.clear()
	
	
	GlobalGameEvents.effects.emit(feedback_text)
	feedback_text.clear()


func update_estado(modifier : States.Types) -> void:
	estado = modifier


func reset_estado() -> void:
	estado = States.Types.IDLE


func check_curr_state() -> void:
	changes_feedback()
	
	var check = stats.check_died()
	if (check):
		match time:
			AlliedTo.ALLY:
				FighterUpdates.ally_fighter_died.emit(curr_idx)
			AlliedTo.ENEMY:
				FighterUpdates.enemy_fighter_died.emit()


func changes_feedback() -> void:
	match time:
		AlliedTo.ALLY:
			FighterUpdates.ally_stats_changed.emit(self)
		AlliedTo.ENEMY:
			FighterUpdates.enemy_stats_changed.emit(self)


func stunned() -> bool:
	return estado == States.Types.STUNNED
