class_name RoundResult extends Resource

@export var round: GameRound
@export var winning_player_id: String

var round_manager: RoundManager

static func create(new_round_manager: RoundManager) -> RoundResult:
	var new_round_result = RoundResult.new()
	new_round_result.round_manager = new_round_manager
	var connected_round = new_round_manager.get_active_round()
	new_round_result.round = connected_round
	#new_round_result.winning_player_id = new_winning_player_id
	return new_round_result

func calc_round_winner() -> Player:
	var winning_player_index: int = round.players.find_custom(func(player: Player): return player.hand.is_empty())
	var winning_player: Player = round.players[winning_player_index]
	return winning_player

func get_round_result():
	var winning_player: Player = round.get_player_by_id(winning_player_id)
	var winnings = round.winnings
