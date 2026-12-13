extends Control
class_name Monitor

@onready var human_eye : EyeMonitor = $EyeMonitors/Human_EyeMonitor
@onready var enemy_eye : EyeMonitor = $EyeMonitors/Alien_EyeMonitor
@onready var monitorlog : MonitorLog = $MonitorLog

func _ready() -> void:
	FighterUpdates.ally_stats_changed.connect(update_al)
	FighterUpdates.enemy_stats_changed.connect(update_en)
	FighterUpdates.ally_fighter_died.connect(ally_fighter_died)
	FighterUpdates.enemy_fighter_died.connect(enemy_fighter_died)
	GlobalGameEvents.entity_items.connect(receive_entity_acts)


func update(f : Fighter, m : EyeMonitor) -> void:
	m.set_eyepack(f)
	var percentage : float
	percentage = (f.stats.life as float) / (f.stats.m_class.max_life as float)
	
	if (percentage >= 0.75):
		m.set_eye(0)
	elif (percentage >= 0.5):
		m.set_eye(1)
	elif (percentage >= 0.25):
		m.set_eye(2)
	else:
		m.set_eye(3)


func update_al(al : Fighter) -> void:
	update(al, human_eye)


func update_en(en : Fighter) -> void:
	update(en, enemy_eye)


func ally_fighter_died(_idx : int) -> void:
	human_eye.fighter_died()


func enemy_fighter_died() -> void:
	enemy_eye.fighter_died()


func receive_entity_acts(items : Array[Item]) -> void:
	var repass : Array[String]
	
	for item in items:
		repass.append(item.visualize_item_txt())
	
	monitorlog.add_text(repass)
