class_name CardColor extends Resource

@export var name: String
@export var index: ColorIndex
@export var background: Color
@export var shadow: Color

enum ColorIndex {
	RED = 0,
	YELLOW = 1,
	GREEN = 2,
	BLUE = 3,
}
