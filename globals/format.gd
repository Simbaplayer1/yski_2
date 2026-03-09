extends Node

func get_card_str(card: Card) -> String:
	if !card: return ""
	return "%s %s" % [card.color.name, card.rank.name]
