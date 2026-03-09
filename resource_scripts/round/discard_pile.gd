class_name DicardPile extends Resource

@export var cards: Array[Card] = []
@export var top_card: Card:
	get():
		if cards.is_empty(): return
		return cards[cards.size() - 1]

signal card_added(card: Card)
signal pile_cleared

func add_card(card: Card) -> void:
	print("Added card to discard pile: ", Format.get_card_str(card))
	cards.append(card)
	card_added.emit(card)

func clear() -> Array[Card]:
	var old_pile = cards.duplicate()
	pile_cleared.emit()
	cards.clear()
	return old_pile
