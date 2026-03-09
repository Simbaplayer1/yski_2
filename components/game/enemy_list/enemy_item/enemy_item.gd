extends PanelContainer

@onready var name_label: RichTextLabel = %NameLabel
@onready var card_count_label: RichTextLabel = %CardCountLabel
@onready var is_playing_label: RichTextLabel = %IsPlayingLabel

@export var enemy: Enemy

func _ready() -> void:
	if !enemy: return
	name_label.text = enemy.name

func update_ui(active_player_name: String = "") -> void:
	if !enemy: return
	var is_active = active_player_name == enemy.name
	self.theme = load("res://themes/colors/%s.tres" % ("red" if is_active else "black"))
	is_playing_label.text = "Playing" if is_active else "" 
	card_count_label.text = "%s cards" % enemy.hand.size()
