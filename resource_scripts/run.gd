class_name Run extends Resource

@export var score: int = 0
@export var money: int = 0

@export var round_manager: RoundManager
@export var active_blind_tier: int = 0
@export var rounds_played: int:
	get: return round_manager.rounds.size()

@export var default_sort_type: CardContainer.SortType = CardContainer.SortType.RANDOM

@export var active_round: GameRound:
	get: return round_manager.active_round

@export var id: String
@export var save_id: String

@export var user: Player

static func create(save_name: String) -> Run:
	var base_color_set: ColorSet = load("res://temp_resources/base_color_set.tres")
	var base_rank_set : RankSet= load("res://temp_resources/base_rank_set.tres")
	
	var new_run = Run.new()
	new_run.id = UUID.create()
	new_run.round_manager = RoundManager.create()
	
	var user_deck = Deck.create([base_color_set], [base_rank_set])
	new_run.user = Player.create(save_name, user_deck, true)
	
	print("[Run] New round manager ID: ", new_run.round_manager.id)
	return new_run

func progress():
	active_blind_tier = (active_blind_tier + 1) % Blind.Tier.keys().size()
