extends PanelContainer

@onready var blind_label: RichTextLabel = %BlindLabel
@onready var money_label: RichTextLabel = %MoneyLabel
@onready var score_label: RichTextLabel = %ScoreLabel 
@onready var direction_label: RichTextLabel = %DirectionLabel
@onready var turn_count_label: RichTextLabel = %TurnCountLabel
@onready var stacking_count_label: RichTextLabel = %StackingCountLabel
@onready var stacking_active_label: RichTextLabel = %StackingActiveLabel
@onready var draw_count_label: RichTextLabel = %DrawCountLabel
@onready var deck_count_label: RichTextLabel = %DeckCountLabel

var run: Run
var game_round: GameRound
var turn_manager: TurnManager

func setup(new_run: Run) -> void:
	run = new_run
	game_round = new_run.active_round
	turn_manager = new_run.active_round.turn_manager
	update_ui()

func update_ui() -> void:
	if !run: return
	blind_label.text = "%s Blind" % Blind.Tier.find_key(run.active_blind_tier)
	money_label.text = "Money $%s" % run.money
	direction_label.text = "->" if turn_manager.direction == 1 else "<-"
	score_label.text = "Score %s" % run.score
	turn_count_label.text = "Turn %s" % turn_manager.total_turns_played
	stacking_count_label.text = "Stacking %s" % turn_manager.stacked_draw_count
	stacking_active_label.text = "Stacking" if game_round.is_stacking_active else ""
	deck_count_label.text = "%s Cards" % game_round.user.deck.cards.size()
	draw_count_label.text = "%s/%s" % [clamp(game_round.user.draw_count, 0, game_round.config.draw_limit), game_round.config.draw_limit]
