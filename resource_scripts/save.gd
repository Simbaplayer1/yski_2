class_name Save extends Resource

@export var score: int = 0

@export var active_run: Run

@export var id: String
@export var slot: int
@export var name: String
@export var difficulty: Save.Difficulty

enum Difficulty {
	EASY,
	MEDIUM,
	HARD,
	EXTREME
}

static func create() -> Save:
	var new_save = Save.new()
	new_save.id = UUID.create()
	return new_save
