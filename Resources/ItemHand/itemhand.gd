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
	hand = pile.receive_hand(hand_size)

func selected_item(idx : int) -> void:
	itens_selected.append(hand[idx])

func get_hand() ->  Array[Item]:
	return hand

func set_specific(f : Fighter) -> void:
	pile.set_specific(f.stats.get_specific())

func set_hand_size(size : int) -> void:
	hand_size = size

func get_hand_size() -> int:
	return hand.size()

func get_selected_size() -> int:
	return itens_selected.size()

func get_selected_items() -> Array[Item]:
	return itens_selected

func remove_item_hand(idx : int) -> void:
	hand.remove_at(idx)

func reset_selected_hand() -> void:
	itens_selected.clear()
