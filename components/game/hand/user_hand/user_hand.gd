class_name UserHandUi extends VBoxContainer

@onready var card_container: CardContainer = %CardContainer
@onready var your_turn_label: LineEdit = %YourTurnLabel
@onready var card_count_label: RichTextLabel = %CardCountLabel

var card_scene = preload("res://components/game/card/card.tscn")

signal play_cards(cards_to_play: Array[Card])
signal play_button_toggled(toggled_on: bool)

var turn_manger: TurnManager
var game_round: GameRound
var user: Player

var selected_cards: Array[Card]

func setup(new_game_round: GameRound, new_turn_manger: TurnManager) -> void:
	game_round = new_game_round
	turn_manger = new_turn_manger
	user = game_round.user
	
	user.hand_updated.connect(update_hand)
	turn_manger.turn_started.connect(_on_turn_started)
	card_container.player = user

func update_hand(_player: Player = user) -> void:
	var existing_cards: Array[Card] = []
	for child in card_container.get_children():
		if child is CardUi:
			existing_cards.append(child.card)
	var needs_reorder = false
	for card in user.hand:
		if not existing_cards.has(card):
			var card_instance: CardUi = card_scene.instantiate()
			card_instance.card = card
			card_instance.selection_changed.connect(_on_card_selection_changed)
			card_container.add_child(card_instance)
			needs_reorder = true

	for child in card_container.get_children():
		if not user.hand.has(child.card):
			child.queue_free()
			needs_reorder = true

	if needs_reorder:
		card_container.reorder()
	
	card_count_label.text = "%s cards" % user.hand.size()
	
	revalidate_hand()

func revalidate_hand(all_invalid: bool = false) -> void:
	var top_card = game_round.discard_pile.top_card
	if !top_card: return
	
	for child: CardUi in card_container.get_children():
		var card = child.card
		var is_valid = false if all_invalid else game_round.is_card_valid(card, user, selected_cards)
		child.set_is_valid(is_valid)

func _on_turn_started(player: Player, action: TurnManager.TurnAction):
	var can_play = player.is_user && !selected_cards.is_empty()
	play_button_toggled.emit(can_play)
	your_turn_label.visible = player.is_user && action == TurnManager.TurnAction.PLAY
	
	var tween = create_tween()
	
	if player.is_user && action == TurnManager.TurnAction.PLAY:
		update_hand(player)
		tween.tween_property(card_container, "modulate", Color("#ffffff"), 0.5)
	else: 
		revalidate_hand(true)
		tween.tween_property(card_container, "modulate", Color("#ffffff82"), 0.5)

func _on_card_selection_changed(card: Card, is_selected: bool):
	if is_selected:
		selected_cards.append(card)
	else: 
		selected_cards.erase(card)
	
	revalidate_hand()
	play_button_toggled.emit(!selected_cards.is_empty())

func _on_card_played(card: Card):
	_on_action_bar_play_button_pressed([card])

func _on_action_bar_play_button_pressed(cards_to_play: Array[Card] = selected_cards) -> void:
	if !turn_manger.active_player.is_user: return
	if cards_to_play.is_empty(): return
	selected_cards = []
	play_cards.emit(cards_to_play)

func _on_action_bar_sort_button_pressed(sort_type: CardContainer.SortType) -> void:
	user.sort_type = sort_type
	card_container.reorder()

func _on_action_bar_end_turn_button_pressed() -> void:
	selected_cards = []
	play_cards.emit()
