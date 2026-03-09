@tool

extends PanelContainer

@export var tier := Blind.Tier.SMALL
@export var is_active: bool

@onready var blind_label: RichTextLabel = %BlindLabel

func _ready() -> void:
	blind_label.text = "%s\nblind" % Blind.Tier.find_key(tier)
	if is_active:
		print("active")
		var active_panel = load("res://components/ui/blind_selector/blind_item/active_panel.tres")
		self.add_theme_stylebox_override("panel", active_panel)
