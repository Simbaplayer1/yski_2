class_name CardAction extends Resource

enum ActionType { DRAW, SKIP, REVERSE, SKIP_ALL, CHANGE_COLOR }

@export var type: ActionType
@export var strength: int = 0
