class_name RoundConfig extends Resource

@export var player_count: int
@export var enter_fee: int
@export var winning_amout: int

@export var draw_limit: int
@export var starting_card_count: int

@export var stacking_allowed: bool
@export var bluffing_allowed: bool

@export var enemy_difficulty: int


static func create(new_player_count:int, new_enter_fee: int, new_winning_amount: int,  new_draw_limit: int, new_starting_card_count: int, new_stacking_allowed: bool, new_bluffing_allowed: bool, new_enemy_difficulty: int) -> RoundConfig:
	var new_config = RoundConfig.new()
	
	new_config.player_count = new_player_count
	new_config.enter_fee = new_enter_fee
	new_config.winning_amout = new_winning_amount
	
	new_config.draw_limit = new_draw_limit
	new_config.starting_card_count = new_starting_card_count
	new_config.stacking_allowed = new_stacking_allowed
	new_config.bluffing_allowed = new_bluffing_allowed
	new_config.enemy_difficulty = new_enemy_difficulty
	
	return new_config
