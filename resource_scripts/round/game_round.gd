class_name GameRound extends Resource

@export var config: RoundConfig
@export var deck: Deck
@export var discard_pile: DicardPile
@export var turn_manager: TurnManager

@export var players: Array[Player] = []
@export var id: String

@export var user: Player:
	get: 
		var user_index = players.find_custom(func(player): return player.is_user)
		if user_index == -1: return
		return players.get(user_index)

var earned_score: int = 0
var is_stacking_active: bool = false

static func create(new_config: RoundConfig) -> GameRound:
	var user_name = Game.load_game().active_save.name
	var new_round = GameRound.new()
	
	new_round.id = UUID.create()
	new_round.config = new_config
	new_round.discard_pile = DicardPile.new()
	new_round.deck = Deck.create([], [])
	
	var base_color_set = load("res://temp_resources/base_color_set.tres")
	var base_rank_set = load("res://temp_resources/base_rank_set.tres")
	var attack_rank_set = load("res://temp_resources/attack_set.tres")
	var defence_rank_set = load("res://temp_resources/defence_set.tres")
	
	for i in new_config.player_count:
		var is_user = i == 0
		var player_name = user_name if is_user else "Player %s" % i
		var new_deck = Deck.create([base_color_set], [base_rank_set, attack_rank_set, defence_rank_set])
		var new_player = Player.create(player_name, new_deck, is_user)
		new_round.players.append(new_player)
	
	return new_round

func start_round() -> void:
	for player in players:
		player.deck.create_cards()
		print("playe deck", player.deck.cards.size())
		if !player.is_user: 
			deck.cards.append_array(player.deck.cards)
	
	# Deal cards
	print("Deal cards")
	for player in players:
		for i in config.starting_card_count:
			print(player.name)
			draw_card(player, true)
	
	var is_valid_card: bool = false
	# Discard card
	while is_valid_card == false:
		var initial_card: Card = deck.draw_card()
		discard_pile.add_card(initial_card)
		is_valid_card = initial_card.rank.index < 10

func is_card_valid(card: Card, player: Player, selected_cards: Array[Card] = []) -> bool:
	var active_player = turn_manager.active_player
	if player != active_player: return false
	var top_card = discard_pile.top_card

	var is_draw_card = card.rank.actions.find_custom(func(action: CardAction): return action.type == CardAction.ActionType.DRAW) >= 0
	
	if selected_cards.is_empty():
		var matches_color = card.color.index == top_card.color.index
		var matches_rank = card.rank.index == top_card.rank.index
		
		if is_stacking_active:
			return (matches_color || matches_rank) && is_draw_card
			
		return (matches_color || matches_rank)
	else:
		var first_card = selected_cards.get(0)
		var matches_rank = card.rank.index == first_card.rank.index
		
		if is_stacking_active:
			return matches_rank && is_draw_card
		
		return matches_rank


func play_card(player: Player, card_to_play: Card) -> void:
	if player.is_user:
		earned_score += card_to_play.rank.value
	
	player.play_card(card_to_play)
	discard_pile.add_card(card_to_play) 

func draw_card(player: Player, is_forced: bool) -> bool:
	if is_stacking_active:
		return true
	
	if !is_forced:
		player.draw_count += 1
		if player.draw_count > config.draw_limit:
			return true
	
	player.pickup_card()
	return false


func get_player_by_id(player_id: String) -> Player:
	var player_index = players.find_custom(func(player): return player.id == player_id)
	if player_index == -1: return
	return players.get(player_index)

func end_game(winning_player: Player, active_run: Run) -> void:
	if winning_player.is_user:
		earned_score += players.filter(
	func(player: Player): return !player.is_user
	).reduce(
		func(accu, enemy: Player): 
			var hand_total = enemy.hand.reduce(
				func(inner_accu, card: Card): return inner_accu + card.rank.value, 
				0
			)
			return accu + hand_total,
		0 
	)
		active_run.money += config.winning_amout
	active_run.default_sort_type = user.sort_type
	active_run.score += earned_score
