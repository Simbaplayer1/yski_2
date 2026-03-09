class_name Blind extends Resource
 
@export var tier: Tier
@export var round_configs: Array[RoundConfig]

enum Tier {
	SMALL,
	BIG,
	BOSS
}

static func create(new_tier: Tier) -> Blind:
	var new_blind = Blind.new()
	new_blind.tier = new_tier
	return new_blind

func generate_config_alternative() -> void:
	var alternative_count: int
	var base_fee: int
	var player_count: int
	var draw_limit = randi_range(3, 7)
	var starting_card_count = randi_range(6, 8)
	
	var stacking_enabled = randi_range(0, 1) == 0
	var bluffing_enabled = randi_range(0, 1) == 0
	
	if tier == Tier.SMALL:
		alternative_count = randi_range(2,3)
		base_fee = randi_range(5, 10)
		player_count = randi_range(2,3)
		
	elif tier == Tier.BIG:
		alternative_count = randi_range(2,3)
		base_fee = randi_range(10, 15)
		player_count = randi_range(3,5)
		
	elif tier == Tier.BOSS:
		alternative_count = randi_range(2,3)
		base_fee = randi_range(20, 30)
		player_count = randi_range(4,6)

	for _i in alternative_count:
		var generated_config: RoundConfig = RoundConfig.create(player_count, base_fee, base_fee * player_count, draw_limit, starting_card_count, stacking_enabled, bluffing_enabled, 0)
		round_configs.append(generated_config)
