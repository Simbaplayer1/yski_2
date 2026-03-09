#extends Node
#
#var turn:int = 0
#var turn_count:int = 0
#var direction:int = 1
#
#var players: Array[Player]
#var player_count: int
#var current_player: Player
#
#func setup(new_players: Array[Player]) -> void:
	#players = new_players
	#player_count = new_players.size()
#
#func pre_turn(played_cards: Array[Card]) -> void:
	## Save prev player
	#var prev_player: Player = current_player
	#
	## Advance turn
	#advance_turn()
	#
	## Calculate new player
	#var new_current_player: Player = get_current_player()
	#
	## Calc card actions
	#var actions: Dictionary = calc_card_actions(played_cards)
	#
	## Apply to current player
	#apply_card_actions(actions, new_current_player)
	#
	#start_turn(new_current_player)
#
#func start_turn(player: Player):
	## Get cards to play
	#if player.is_user:
		#pass
	#else:
		#pass
#
#func end_turn(cards_to_play):
	#pass
#
#func calc_card_actions(cards: Array[Card]) -> Dictionary:
	#var skip_count: int = 0
	#var reverse_count: int = 0
	#var draw_count: int = 0
	#
	#for card in cards:
		#var card_actions = card.rank.actions
		#for action in card_actions:
			#match action.type:
				#CardAction.ActionType.SKIP:
					#skip_count += action.value
				#CardAction.ActionType.SKIP_ALL:
					#skip_count += action.value
				#CardAction.ActionType.DRAW:
					#draw_count += action.value
				#CardAction.ActionType.REVERSE:
					#reverse_count += action.value
	#
	#return {
		#"skip_count": skip_count,
		#"reverse_count": reverse_count,
		#"draw_count": draw_count
	#}
#
#func apply_card_actions(actions: Dictionary, player: Player):
	#if !actions.is_empty():
		#for action in actions:
			#pass
#
#func advance_turn() -> void:
	#turn += direction
	#
	#if turn >= player_count:
		#turn = 0
	#elif turn < 0:
		#turn = player_count - 1
	#
	#turn += 1
#
#func get_current_player() -> Player:
	#return players[turn]
