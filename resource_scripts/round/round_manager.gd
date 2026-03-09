class_name RoundManager extends Resource

@export var rounds: Array[GameRound]
@export var active_run_id: String
@export var id: String

@export var active_round: GameRound:
	get: return get_round_by_id(active_run_id)

static func create() -> RoundManager:
	var new_round_manager = RoundManager.new()
	new_round_manager.id = UUID.create()
	return new_round_manager

func clear_active_save() -> void:
	active_run_id = ""

func create_round(new_round_config: RoundConfig) -> void:
	var new_round = GameRound.create(new_round_config)
	rounds.append(new_round)
	active_run_id = new_round.id

func get_round_by_id(round_id: String) -> GameRound:
	var round_index = rounds.find_custom(func(game_round: GameRound): return game_round.id == round_id)
	if round_index == -1: return
	var found_round = rounds[round_index]
	return found_round
