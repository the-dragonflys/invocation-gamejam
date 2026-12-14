class_name ItemPile
extends Resource

var complete_deck : Array[Item]
var iter_deck : int = 0
var default_deck : ItemDeck = load("res://Objects/Decks/default.tres")
var specific_deck : ItemDeck : set = set_specific

func create_instance() -> ItemPile:
	var instance = self.duplicate()
	return instance

func create_pile() -> void:
	for j in range(2):
		for i in range(specific_deck.get_size()):
			var item : Item = specific_deck.get_item(i)
			complete_deck.append(item)
	for j in range(2):
		for i in range(default_deck.get_size()):
			var item :  Item = default_deck.get_item(i)
			complete_deck.append(item)
	shuffle_deck()

func shuffle_deck() -> void:
	complete_deck.shuffle()

func set_specific(id : ItemDeck) -> void:
	specific_deck = id
	if not complete_deck.is_empty():
		complete_deck.clear()
	create_pile()

func receive_hand(hand_size : int) -> Array[Item]:
	var ret : Array[Item] = []
	for i in range(hand_size): 
		ret.append(complete_deck[iter_deck])
		iter_deck += 1
		check_end_of_deck()
	print("iter_deck in: {a}".format({"a" : iter_deck}))
	return ret

func check_end_of_deck() -> void:
	if iter_deck == 32:
		shuffle_deck()
		iter_deck = 0
