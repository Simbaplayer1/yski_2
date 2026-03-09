extends LineEdit

@export var card_ui: CardUi

func _on_card_ready() -> void:
	self.visible = false
	self.theme = load("res://themes/colors/%s.tres" % card_ui.card.color.name.to_lower())
	self.text = Format.get_card_str(card_ui.card)

func _on_button_mouse_entered() -> void:
	if card_ui.show_back: return
	self.visible = true

func _on_button_mouse_exited() -> void:
	if card_ui.show_back: return
	self.visible = false
