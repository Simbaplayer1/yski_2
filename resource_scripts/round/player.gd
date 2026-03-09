class_name Player extends Resource

signal hand_updated

@export var id: String
@export var name: String
@export var hand: Array[Card] = []

@export var deck: Deck
@export var is_user: bool

@export var sort_type: CardContainer.SortType = CardContainer.SortType.RANDOM

@export var draw_count: int = 0

static func create(new_name: String, new_deck: Deck, new_is_user: bool = false):
	var new_player
	
	if new_is_user:
		new_player = Player.new()
	else:
		new_player = Enemy.new()
	
	new_player.id = UUID.create()
	new_player.name = new_name
	new_player.deck = new_deck
	new_player.is_user = new_is_user
	return new_player

func pickup_card():
	if deck.cards.is_empty():
		printerr("Deck empty")
		return
	var card = deck.cards.pop_front()
	hand.append(card)
	hand_updated.emit()
	print("Picked up card ", Format.get_card_str(card))

func play_card(card: Card) -> void:
	hand.erase(card)
	#print(player_name," played card: ", Format.get_card_str(card))
	hand_updated.emit()
