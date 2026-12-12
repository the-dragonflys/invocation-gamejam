extends Resource
class_name ItemHand

var pile : ItemPile = ItemPile.new()
var itens_selected : Array[Item]
var hand : Array[Item]
var hand_size : int

func create_instance() -> ItemHand:
	var instance : ItemHand = self.duplicate()
	instance.pile = pile.create_instance()
	return instance

func set_hand() -> void:
	hand = pile.recieve_hand(hand_size)

func selected_item(idx : int) -> void:
	itens_selected.append(hand[idx])

func get_hand() ->  Array[Item]:
	return hand

func set_specific(f : Fighter) -> void:
	pile.set_specific(f.stat.m_class.specific_deck)

func set_hand_size(size : int) -> void:
	hand_size = size
