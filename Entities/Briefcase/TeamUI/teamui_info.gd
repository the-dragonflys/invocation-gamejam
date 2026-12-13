extends Node2D

@onready var PVLabel : RichTextLabel = $PVLabel
@onready var PALabel : RichTextLabel = $PALabel
var pa_used_str : String = ""

func _enter_tree() -> void:
	PaSignals.get_max_pa.connect(_update_pa)
	PaSignals.view_used_pa.connect(_view_used_pa)
	FighterUpdates.ally_stats_changed.connect(_update_pv)


func _ready() -> void:
	PVLabel.text = ""
	PALabel.text = ""


func _update_pa(current : int):
	PALabel.text = str(current)


func _update_pv(fighter : Fighter):
	PVLabel.text = str(fighter.stats.life)


func _view_used_pa(pa_used : int) -> void:
	if pa_used == 0:
		reset_pa_used()
		return
	elif not pa_used_str.is_empty():
		reset_pa_used()
	pa_used_str = "(-"
	pa_used_str += str(pa_used)
	pa_used_str += ")"
	var aux = PALabel.text
	aux += pa_used_str
	PALabel.text = aux


func reset_pa_used() -> void:
	var rem : int = pa_used_str.length()
	print(pa_used_str + " {a}".format({"a" : rem}))
	var aux : String = PALabel.text[0]
	print(aux)
	PALabel.text = aux
	print(PALabel.text)
	pa_used_str = ""
