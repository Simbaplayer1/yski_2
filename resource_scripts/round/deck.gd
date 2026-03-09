extends Resource
class_name Deck

@export var color_sets: Array[ColorSet]
@export var rank_sets: Array[RankSet]

@export var cards: Array[Card] = []

static func create(new_color_sets: Array[ColorSet], new_rank_sets: Array[RankSet]) -> Deck:
	var new_deck: Deck = Deck.new()
	new_deck.color_sets = new_color_sets
	new_deck.rank_sets = new_rank_sets
	return new_deck

func create_cards():
	for color_set: ColorSet in color_sets:
		for color: CardColor in color_set.colors:
			for rank_set: RankSet in rank_sets:
				for rank: CardRank in rank_set.ranks:
					var card = Card.create(color, rank)
					if card == null:
						printerr("Null card alert!!!")
						return
					cards.append(card)
	
	cards.shuffle()

func draw_card():
	if cards.is_empty():
		print("Deck empty, no card drawn")
		return
	var drawn_card = cards.pop_front()
	print("Drew card: ", Format.get_card_str(drawn_card))
	return drawn_card
