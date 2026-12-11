class_name ItemDeck
extends Resource

@export var items : Array[Item]

func get_size() -> int:
	return items.size()

func get_item(idx : int) -> Item:
	return items[idx]
