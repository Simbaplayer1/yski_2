#class_name UserHandUi2 extends VBoxContainer
#
#@onready var card_container: Control = %CardContainer
#@onready var your_turn_label: LineEdit = %YourTurnLabel
#@onready var action_bar: PanelContainer = %ActionBar
#
#var user: Player
#var turn_manager: TurnManager
#var discard_pile: DicardPile
#var game_round: GameRound
#
#var top_card: Card
#var card_scene := preload("res://components/game/card/card.tscn")
#
#var selected_cards: Array[Card] = []
#
#signal play_cards(card_indexes: Array)
#
#func setup(new_user: Player, new_turn_manager: TurnManager, new_game_round: GameRound) -> void:
	#user = new_user
	#turn_manager = new_turn_manager
	#game_round = new_game_round
	#discard_pile = game_round.discard_pile
	#turn_manager.turn_started.connect(_on_turn_started)
	#user.hand_updated.connect(_on_hand_updated)
	#top_card = discard_pile.get_top_card()
#
#func cards_match(first_card: Card, second_card: Card) -> bool:
	#if !first_card || !second_card: return false
	#return first_card.color == second_card.color || first_card.rank == second_card.rank
#
#func _on_turn_started(player: Player):
	#if !player.is_user: return
	#validate_cards()
#
#func validate_cards():
	#print("[VALIDATE CARDS]")
	#var top_card = round.get_discard_card()
	#for child in card_container.get_children():
		#print(Format.get_card_str(child.card), " - " ,cards_match(top_card, child.card))
		#child.revalidate()
#
#func _on_hand_updated() -> void:
	#var is_playin = turn.active_player && turn.active_player.id == user.id
	#your_turn_label.visible = is_playin
	#action_bar.toggle_play_button(!is_playin)
	#if !is_playin: return
	#clear()
	#for card in user.hand:
		#var card_instance := card_scene.instantiate()
		#card_instance.card = card
		#card_instance.select_card.connect(_on_card_selected)
		#card_instance.deselect_card.connect(_on_card_deselected)
		#card_instance.play_card.connect(_on_card_played)
		#card_container.add_child(card_instance)
	#
	#card_container.reorder()
#
#func _on_card_selected(card: Card):
	#print("Card selected: ", Format.get_card_str(card))
	#selected_cards.append(card)
	#validate_cards()
	#
#func _on_card_deselected(card: Card):
	#print("Card deselected: ", Format.get_card_str(card))
	#if card == selected_cards[0]:
		#selected_cards.clear()
	#else:
		#selected_cards.erase(card)
	#validate_cards()
	#
#func _on_card_played(card: Card):
	#selected_cards.append(card)
	#_on_action_bar_play_button_pressed()
#
#func clear() -> void:
	#for child in card_container.get_children():
		#card_container.remove_child(child)
#
#func _on_action_bar_play_button_pressed() -> void:
	#if user.hand.is_empty(): return
	#print("selected_card_indexes", selected_cards)
	#play_cards.emit(selected_cards)
