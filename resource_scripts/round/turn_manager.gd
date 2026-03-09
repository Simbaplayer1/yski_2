class_name TurnManager extends Resource

signal turn_started(active_player: Player, turn_action: TurnAction)
signal turn_ended(active_player: Player)

signal game_ended(winning_player: Player)
signal draw_card(player: Player, draw_count: int)
signal stacking_toggled(is_stacked: bool)

signal show_reverse_animation(direction: int)

@export var game_round: GameRound
@export var turn_index: int = 0
@export var direction: int = 1
@export var total_turns_played: int = 0

enum TurnAction {
	PLAY, 		# When a player starts normally.
	DRAW, 		# When a player is forced to draw cards.
	REVERSE, 	# When a player is forced to draw cards.
	SKIP,		# When a player gets skipped.
	WIN,  		# When a player wins the game
}

var player_count: int:
	get: return game_round.players.size()

var active_player: Player:
	get: return game_round.players[turn_index]

static func create(new_game_round: GameRound) -> TurnManager:
	var manager = TurnManager.new()
	manager.setup(new_game_round)
	return manager

func setup(new_game_round: GameRound) -> void:
	game_round = new_game_round
	turn_index = 0
	total_turns_played = 0
	stacked_draw_count = 0

var stacked_draw_count: int = 0
var previous_draw_strength: int = 0
var pending_skips: int = 0
var pending_draws: int = 0

func calc_actions(played_cards: Array[Card]) -> void:
	var skip_all_count: int = 0
	var reverse_count: int = 0
	
	for played_card: Card in played_cards:
		var actions = played_card.rank.actions
		for action in actions:
			var strengh = action.strength
			match action.type:
				CardAction.ActionType.DRAW:
					pending_draws += strengh
					previous_draw_strength = strengh
					pending_skips = 1
				
				CardAction.ActionType.SKIP:
					pending_skips += strengh
					
				CardAction.ActionType.SKIP_ALL:
					skip_all_count += 1
					
				CardAction.ActionType.REVERSE:
					reverse_count += 1
					
				CardAction.ActionType.CHANGE_COLOR:
					pass
	
	for i in reverse_count:
		direction *= -1
		show_reverse_animation.emit(direction)
	
	if player_count == 2 and reverse_count % 2 != 0:
		pending_skips += 1
	
	if skip_all_count > 0:
		pending_skips += (player_count * skip_all_count) - 1
	
#func get_current_action() -> TurnAction:
	#var current_action: TurnAction = TurnAction.PLAY
	#
	#if pending_draws > 0:
		##var can_stack = active_player.hand.any(func(card: Card): 
			##return card.rank.actions.any(func(action: CardAction): return action.type == CardAction.ActionType.DRAW)
		##)
		#
		#var draw_cards = active_player.hand.filter(func(card: Card):
			#return card.rank.actions.any(func(action: CardAction): return action.type == CardAction.ActionType.DRAW)
		#)
		#
		#var can_stack = draw_cards.any(func(card: Card):
			#return game_round.is_card_valid(card, active_player)
		#)
		#
		#if can_stack:
			#current_action = TurnAction.PLAY 
			#stacked_draw_count += pending_draws
			#pending_draws = 0
			#stacking_toggled.emit(true)
		#else:
			#current_action = TurnAction.DRAW
			#draw_card.emit(active_player, pending_draws + stacked_draw_count)
			#stacked_draw_count = 0
			#pending_draws = 0
			#stacking_toggled.emit(false)
	#
	#if pending_skips > 0 and current_action != TurnAction.DRAW:
		#current_action = TurnAction.SKIP
		#pending_skips -= 1
	#
	#return current_action

#func get_current_action() -> TurnAction:
	#var current_action: TurnAction = TurnAction.PLAY
	#var can_stack: bool = false
	## 1. Handle Stacking/Drawing logic first
	#if pending_draws > 0 or stacked_draw_count > 0:
		#var draw_cards = active_player.hand.filter(
			#func(card: Card): return card.rank.actions.any(
				#func(action: CardAction): return action.type == CardAction.ActionType.DRAW
			#)
		#)
#
		#can_stack = draw_cards.any(
			#func(card: Card): 
				#return game_round.is_card_valid(card, active_player) && card.rank.actions.any(
				#func(action: CardAction):
					#return action.type == CardAction.ActionType.DRAW && action.strength >= previous_draw_strength))
#
		#if can_stack:
			## Player can counter-stack
			#stacked_draw_count += pending_draws
			#pending_draws = 0
			#stacking_toggled.emit(true)
			#current_action = TurnAction.PLAY
		#else:
			## Player must take the penalty
			#var total_to_draw = pending_draws + stacked_draw_count
			#draw_card.emit(active_player, total_to_draw)
			#
			#previous_draw_strength = 0
			#stacked_draw_count = 0
			#pending_draws = 0
			#stacking_toggled.emit(false)
			#
			## IMPORTANT: When drawing cards as a penalty, the turn is 
			## effectively "consumed". We decrement one skip since drawing
			## usually counts as the "skipped" turn.
			#if pending_skips > 0:
				#pending_skips -= 1
				#
			#current_action = TurnAction.DRAW
#
	## 2. Handle standard Skips
	#if pending_skips > 0 && !can_stack && current_action != TurnAction.DRAW:
		#pending_skips -= 1
		#current_action = TurnAction.SKIP
#
	#return current_action

func get_current_action() -> TurnAction:
	
	if active_player.hand.is_empty():
		return TurnAction.WIN
	
	# 1. Check if there are draws to deal with (Stacking logic)
	if pending_draws > 0 or stacked_draw_count > 0:
		var draw_cards = active_player.hand.filter(
			func(card: Card): return card.rank.actions.any(
				func(action: CardAction): return action.type == CardAction.ActionType.DRAW
			)
		)

		var can_stack = draw_cards.any(
			func(card: Card): 
				return game_round.is_card_valid(card, active_player) && card.rank.actions.any(
					func(action: CardAction):
						# Must be a DRAW action and equal/greater strength to stack
						return action.type == CardAction.ActionType.DRAW && action.strength >= previous_draw_strength
				)
		)

		if can_stack:
			# Player HAS a counter-card. We give them the PLAY action so they can use it.
			# We move pending_draws to the stack but don't clear skips yet.
			stacked_draw_count += pending_draws
			pending_draws = 0
			stacking_toggled.emit(true)
			return TurnAction.PLAY
		else:
			# Player CANNOT stack. They must draw.
			var total_to_draw = pending_draws + stacked_draw_count
			draw_card.emit(active_player, total_to_draw)
			
			# Reset draw-specific counters
			previous_draw_strength = 0
			stacked_draw_count = 0
			pending_draws = 0
			stacking_toggled.emit(false)
			
			# Since they just "lost" their turn drawing, we consume 1 skip 
			# (This handles the "Skip + Draw" requirement)
			if pending_skips > 0:
				pending_skips -= 1
				
			return TurnAction.DRAW

	# 2. If no draws are pending, handle standard Skips
	if pending_skips > 0:
		pending_skips -= 1
		return TurnAction.SKIP


	# 3. Default normal turn
	return TurnAction.PLAY

func advance_turn(played_cards: Array[Card] = []) -> void:
	if !played_cards.is_empty() || stacked_draw_count > 0:
		calc_actions(played_cards)

	turn_index = (turn_index + direction + player_count) % player_count
	total_turns_played += 1

	start_turn()

func start_turn() -> void:
	var current_action: TurnAction = get_current_action()
	print("Turn %d: %s's turn" % [total_turns_played, active_player.name])
	turn_started.emit(active_player, current_action)

func end_turn(played_cards: Array[Card] = []) -> void:
	print("Turn %s ended\nPlayer %s\nCards played %s" % [total_turns_played, active_player.name, played_cards.size()])
	
	if active_player.hand.is_empty():
		print_debug(active_player.name, " WON!")
		game_ended.emit(active_player)
		return
	
	turn_ended.emit(active_player)
	advance_turn(played_cards)
