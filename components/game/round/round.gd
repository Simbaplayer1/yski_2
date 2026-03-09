extends Control

signal update_user_hand
signal update_enemy_hand(active_player: Player)
signal update_status_ui
signal play_animation(animation: ActionAnimation.AnimationType)

@onready var discard_pile_ui: DiscardPileUi = %DiscardPile
@onready var user_hand_ui: UserHandUi = %UserHand
@onready var enemy_hand_ui: EnemyHandUi = %EnemyHand

@onready var draw_card_button: Button = %DrawCardButton

@onready var round_ended_screen: Control = $PopupLayer/RoundEndedScreen

@onready var status_panel: PanelContainer = %StatusPanel
@onready var action_animation: ActionAnimation = %ActionAnimation

var run: Run
var game_round: GameRound
var turn_manager: TurnManager

var enemy_delay: float = 1


func _ready() -> void:
	load_data()
	setup()
	
	game_round.start_round()
	turn_manager.start_turn()
	
	for player in game_round.players:
		print(player.hand)

func load_data() -> void:
	var save_manager = Game.load_game()
	run = save_manager.active_save.active_run
	game_round = run.round_manager.active_round
	turn_manager = TurnManager.create(game_round)

func setup() -> void:
	game_round.user.sort_type = run.default_sort_type
	game_round.turn_manager = turn_manager
	
	discard_pile_ui.setup(game_round.discard_pile)
	user_hand_ui.setup(game_round, turn_manager)
	enemy_hand_ui.setup(game_round.players.filter(func(player: Player): return !player.is_user), turn_manager)
	status_panel.setup(run)
	
	play_animation.connect(action_animation._on_animation_start)
	update_enemy_hand.connect(enemy_hand_ui.update_hand)
	update_user_hand.connect(user_hand_ui.update_hand)
	update_status_ui.connect(status_panel.update_ui)
	
	draw_card_button.pressed.connect(_on_draw_card_button_pressed)
	
	user_hand_ui.play_cards.connect(_on_user_hand_play_cards)
	
	action_animation.animation_finished.connect(turn_manager.end_turn)
	
	turn_manager.turn_started.connect(_on_turn_started)
	turn_manager.turn_ended.connect(_on_turn_ended)
	turn_manager.game_ended.connect(_on_game_ended)
	turn_manager.draw_card.connect(_on_draw_card)
	turn_manager.show_reverse_animation.connect(_on_show_reverse_animation)
	turn_manager.stacking_toggled.connect(_on_stacking_toggled)

func _on_show_reverse_animation(_direction: int):
	play_animation.emit(ActionAnimation.AnimationType.REVERSE)

func _on_stacking_toggled(is_stacked: bool):
	game_round.is_stacking_active = is_stacked
	update_status_ui.emit()

var has_skipped: bool = false

func _on_turn_started(player: Player, action: TurnManager.TurnAction):
	print("state", TurnManager.TurnAction.find_key(action))
	update_status_ui.emit()
	update_enemy_hand.emit(player)
	player.draw_count = 0

	match action:
		TurnManager.TurnAction.PLAY:
			has_skipped = false
			if player.is_user:
				update_user_hand.emit()
			else:
				enemy_play(player)
				
			update_status_ui.emit()
		TurnManager.TurnAction.SKIP:
			if !has_skipped:
				play_animation.emit(ActionAnimation.AnimationType.SKIP)
				has_skipped = true
			else:
				turn_manager.end_turn([])
		
		TurnManager.TurnAction.DRAW:
			play_animation.emit(ActionAnimation.AnimationType.DRAW)

func _on_turn_ended(_player: Player):
	game_round.user.draw_count = 0
	update_status_ui.emit()
	Game.save_game()

func _on_game_ended(winning_player: Player) -> void:
	game_round.end_game(winning_player, run)
	run.progress()
	Game.save_game()
	round_ended_screen.display(winning_player, run, game_round)

func _on_draw_card(player: Player, draw_count: int = 0) -> void:
	for i in draw_count:
		game_round.draw_card(player, draw_count > 0)
		
		if player.is_user:
			update_user_hand.emit()
		else:
			update_enemy_hand.emit(turn_manager.active_player)
		
		await get_tree().create_timer(0.15).timeout

func play_cards(player: Player, cards_to_play: Array[Card]) -> void:
	for card_to_play in cards_to_play:
		game_round.play_card(player, card_to_play)
		if !player.is_user:
			update_enemy_hand.emit(player)
			await get_tree().create_timer(0.2).timeout
		else:
			run.score += card_to_play.rank.value
			update_user_hand.emit()
			update_status_ui.emit()
	
	if !player.is_user:
		await get_tree().create_timer(enemy_delay).timeout
	await get_tree().physics_frame
	turn_manager.end_turn(cards_to_play)

func enemy_play(enemy: Enemy) -> void:
	await get_tree().create_timer(enemy_delay).timeout
	var cards_to_play: Array[Card] = enemy.select_card(game_round)
	
	while cards_to_play.is_empty() && !enemy.hand.is_empty():
		await get_tree().create_timer(enemy_delay / 2).timeout
		var is_limit_hit = game_round.draw_card(enemy, false)
		
		if is_limit_hit:
			break
			
		update_enemy_hand.emit(enemy)
		cards_to_play = enemy.select_card(game_round)
		await get_tree().create_timer(enemy_delay / 2).timeout
	
	play_cards(enemy, cards_to_play)

func _on_draw_card_button_pressed() -> void:
	print("Draw card button pressed.")
	
	if !turn_manager.active_player.is_user: 
		printerr("User not playing")
		return
	
	game_round.draw_card(game_round.user, false)
	print("updating ui")
	update_status_ui.emit()

func _on_user_hand_play_cards(cards_to_play: Array[Card] = []) -> void:
	if cards_to_play.is_empty():
		turn_manager.end_turn([])
		return
	play_cards(game_round.user, cards_to_play)

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://components/ui/save/save.tscn")
