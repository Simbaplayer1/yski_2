extends PanelContainer

signal play_button_pressed
signal end_turn_button_pressed
signal sort_button_pressed(sort_type: CardContainer.SortType)

@onready var play_button: Button = %PlayButton
@onready var sort_color_button: Button = %SortColorButton
@onready var sort_rank_button: Button = %SortRankButton

var sort_type: CardContainer.SortType = CardContainer.SortType.RANDOM

func _on_play_button_pressed() -> void:
	play_button_pressed.emit()

func _on_user_hand_play_button_toggled(toggled_on: bool) -> void:
	play_button.disabled = !toggled_on

func _on_end_turn_button_pressed() -> void:
	end_turn_button_pressed.emit()


func _on_sort_rank_button_toggled(toggled_on: bool) -> void:
	sort_color_button.button_pressed = false
	sort_type = CardContainer.SortType.RANK if toggled_on else CardContainer.SortType.RANDOM
	sort_button_pressed.emit(sort_type)

func _on_sort_color_button_toggled(toggled_on: bool) -> void:
	sort_rank_button.button_pressed = false
	sort_type = CardContainer.SortType.COLOR if toggled_on else CardContainer.SortType.RANDOM
	sort_button_pressed.emit(sort_type)
