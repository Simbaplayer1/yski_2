#extends Control
#
#@onready var rich_text_label: RichTextLabel = %RichTextLabel
#@onready var discard_pile_: Control = %DiscardPile
#@onready var user_hand: UserHand = %UserHand
#
#var round: GameRound
#var turn_manager: TurnManager
#
#var discard_pile: DicardPile 
#var deck: Deck 
#var players: Array[Player]
#var user: Player
#
#signal update_user_hand
#
#func _ready() -> void:
	#init()
	#setup()
	#update_debug()
	#await get_tree().process_frame
	#start()
	#update_debug()
#
#func init():
	#var save_manager = Game.load_game()
	#round = save_manager.get_active_save().active_run.round_manager.get_active_round()
	#discard_pile = round.discard_pile
	#deck = round.deck
	#players = round.players
	#turn_manager = TurnManager.create(players)
	#user = round.get_user()
#
#func update_debug():
	#rich_text_label.text = "turn: %s\nplayers: %s\n\ntop_card: %s\nfee: %s\nwinnings: %s\nid: %s\ndifficulty: %s\ndeck_size: %s\ndiscard_pile: %s" % [
		#turn.turn,
		#var_to_str(round.players.map(func(player: Player):
			#return "\n%s: %s cards %s" % [player.player_name, player.hand.size(), "[ACTIVE]" if turn.active_player && player.id == turn.active_player.id else ""])
			#).replace('"', '').replace("[", "").replace("]", "").replace(",", ""), 
	 	#Format.get_card_str(discard_pile.get_top_card()),
		#round.fee, 
		#round.winnings, 
		#round.id, 
		#round.difficulty,
		#deck.cards.size(),
		#discard_pile.cards.size()
	#]
#
#func setup():
	## Connect signals
	#turn.turn_started.connect(_on_turn_started)
	#
	## Set up stuff
	#discard_pile_.setup(discard_pile)
	#user_hand.setup(user, turn, round)
	#
	## Generate Deck
	#round.deck.setup()
	#
	## Deal Cards
	#for player in round.players:
		#for i in 7:
			#var picked_card = round.deck.draw_card()
			#player.pickup_card(picked_card)
	#
	## Discard Card
	#var discard_card = round.deck.draw_card()
	#round.discard_pile.add_card(discard_card)
#
#func start():
	#update_user_hand.emit()
	#turn.start_turn()
#
#func _on_turn_started(player: Player):
	#update_debug()
	#update_user_hand.emit()
	#if player.is_user:
		#pass
	#else:
		#var cards_to_play: Array[Card] = player.play(round)
		#await get_tree().create_timer(2).timeout
		#play_cards(player, cards_to_play)
#
#func play_cards(player: Player, cards_to_play: Array[Card]):
	#print("[Play_Cards] player ", player.player_name, "[card_indexes_to_play] ", cards_to_play)
	#
	#for card_to_play in cards_to_play:
		#print("Playing card: ", card_to_play)
		#player.play_card(card_to_play)
		#discard_pile.add_card(card_to_play)
	#
	#turn.end_turn(cards_to_play)
#
#func _on_button_pressed() -> void:
	#get_tree().change_scene_to_file(Path.main_menu_scene)
#
#func _on_win_button_pressed() -> void:
	#Game.save_game()
	#get_tree().change_scene_to_file(Path.post_round_scene)
#
#func _on_draw_card_button_pressed() -> void:
	#round.draw_card(user)
#
#func _on_user_hand_play_cards(card_indexes: Array) -> void:
	#print("Play cards [card_indexes]", card_indexes)
	#play_cards(user, card_indexes)
