class_name Enemy extends Player

var thinking_delay: float = 1.25

func select_card(game_round: GameRound) -> Array[Card]:
	print("Shhh... %s is selcting his cards...." % name)
	
	if !game_round.discard_pile.top_card || hand.is_empty(): return []
	
	var selected_cards: Array[Card] = []
	var playble_sets : Array[Array] = []
	
	for card: Card in hand:
		if card == null:
			printerr("Null card in enemy hand alert!!!", card)
			return []
		var is_card_valid = game_round.is_card_valid(card, self, selected_cards)
		if is_card_valid:
			playble_sets.append([card])
	
	for card_set: Array in playble_sets:
		var first_card = card_set[0]
		var difference = hand.filter(func(card: Card): return !card_set.has(card))
		for card in difference:
			if card.rank == first_card.rank:
				card_set.append(card)
	
	var longest_set := []
	var player_card_count = game_round.user.hand.size()
	
	if player_card_count <= 3:
		#var draw_sets = playble_sets.filter(func(card_set: Array): 
			#return card_set.any(func(card: Card): return card.rank.actions in [12, 13]))
		var draw_sets = []
		if draw_sets.size() > 0:
			draw_sets.sort_custom(func(a, b): return a.size() > b.size())
			longest_set = draw_sets[0]
	
	if longest_set.is_empty():
		playble_sets.sort_custom(func(a, b): return a.size() > b.size())
		longest_set = playble_sets[0] if playble_sets.size() > 0 else []
	
	for card in longest_set:
		selected_cards.append(card)
	
	print("%s selected cards to play: %s" % [name, var_to_str(selected_cards.size())])
	
	return selected_cards
