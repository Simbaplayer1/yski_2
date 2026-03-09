extends PanelContainer

signal start(round_config: RoundConfig)

@onready var difficulty_label: RichTextLabel = %DifficultyLabel
@onready var earn_label: RichTextLabel = %EarnLabel
@onready var enter_button: Button = %EnterButton
@onready var player_count_label: RichTextLabel = %PlayerCountLabel
@onready var color_sets_label: RichTextLabel = %ColorSetsLabel
@onready var rank_sets_label: RichTextLabel = %RankSetsLabel

@export var round_config: RoundConfig

func _ready() -> void:
	if !round_config: return
	difficulty_label.text = Save.Difficulty.find_key(round_config.enemy_difficulty)
	player_count_label.text = "Player count: %s" % round_config.player_count
	earn_label.text = "Earn $%s" % round_config.winning_amout
	
	enter_button.text = "Enter $%s" % round_config.enter_fee
	
func _on_enter_button_pressed() -> void:
	print("Selecting this round", round_config)
	start.emit(round_config)
