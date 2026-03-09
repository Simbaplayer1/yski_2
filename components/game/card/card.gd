class_name CardUi extends Control

@onready var valid_label: LineEdit = %ValidLabel
@onready var tooltip_panel: LineEdit = %TooltipPanel
@onready var play_box: Button = %PlayBox
@onready var button: Button = %Button
@onready var texture: TextureRect = %Texture

signal selection_changed(card: Card, is_selected: bool)

@export var card: Card
@export var is_static: bool = false
@export var is_valid: bool = false
@export var show_back: bool = false

func _ready() -> void:
	if show_back:
		is_static = true

func set_is_valid(new_is_valid: bool):
	is_valid = new_is_valid
	button.toggle_valid(new_is_valid)

func _on_button_selection_toggled(is_selected: bool) -> void:
	selection_changed.emit(card, is_selected)
