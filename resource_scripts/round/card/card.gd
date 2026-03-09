class_name Card extends Resource

@export var color: CardColor
@export var rank: CardRank
@export var id: String

static func create(new_color: CardColor, new_rank: CardRank) -> Card:
	var new_card = Card.new()
	new_card.id = UUID.create()
	new_card.color = new_color
	new_card.rank = new_rank
	return new_card
