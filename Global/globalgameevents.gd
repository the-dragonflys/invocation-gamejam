extends Node

signal player_lost
signal confirm_button
signal skip_button
signal entity_items(items : Array[Item])
signal briefcase_to_player(brief : Briefcase)
signal clear_log
signal turn_finalized
signal effects(effects : Array[String])
signal simple_message(string : String)
signal items_prepared
#talvez colocar o clear_log() aqui?
#preciso colocar um sinal para os itens do player irem para o MonitorLog
