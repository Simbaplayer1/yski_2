class_name CardRank extends Resource

@export var name: String
@export_range(0, 100, 1) var value: int
@export var index: RankIndex
@export var actions: Array[CardAction]

enum RankIndex {
	ZERO = 0,
	ONE = 1,
	TWO = 2,
	THREE = 3,
	FOUR = 4,
	FIVE = 5,
	SIX = 6,
	SEVEN = 7,
	EIGHT = 8,
	NINE = 9,
	SKIP = 10,
	SKIP_ALL = 11,
	REVERSE = 12,
	DRAW_TWO = 13,
	DRAW_FOUR = 14,
	DRAW_TWO_REVERSE = 15,
	DRAW_TWO_SKIP = 16,
	SKIP_TWO = 17,
}
