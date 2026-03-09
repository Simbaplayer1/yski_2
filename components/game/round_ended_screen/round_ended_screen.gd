extends Control

@onready var winner_label: RichTextLabel = %WinnerLabel

@onready var earned_money_label: RichTextLabel = %EarnedMoneyLabel
@onready var earned_score_label: RichTextLabel = %EarnedScoreLabel

@onready var current_money_label: RichTextLabel = %CurrentMoneyLabel
@onready var current_score_label: RichTextLabel = %CurrentScoreLabel

func _ready() -> void:
	self.visible = false

func display(winning_player: Player, run: Run, game_round: GameRound) -> void:
	earned_money_label.visible = winning_player.is_user
	winner_label.text = "%s won" % "You" if winning_player.is_user else winning_player.name
	earned_money_label.text = "+ $%s" % game_round.config.winning_amout
	earned_score_label.text = "+ %s Score" % game_round.earned_score
	
	current_money_label.text = "Money $%s" % run.money
	current_score_label.text = "Score %s" % run.score
	self.visible = true

func _on_continue_button_pressed() -> void:
	get_tree().change_scene_to_file("res://components/ui/blind_selector/blind_selector.tscn")
