extends Node2D

@onready var PVLabel : RichTextLabel = $PVLabel
@onready var PALabel : RichTextLabel = $PALabel

func _enter_tree() -> void:
	PaSignals.get_max_pa.connect(_update_pa)
	FighterUpdates.ally_stats_changed.connect(_update_pv)

func _update_pa(current : int):
	PALabel.text = str(current)

func _update_pv(fighter : Fighter):
	PVLabel.text = str(fighter.life)
