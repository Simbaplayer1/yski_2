class_name DiscardPileUi extends Control
@onready var card_label: RichTextLabel = %CardLabel
@onready var card_container: Control = %CardContainer

var card_scene = preload("res://components/game/card/card.tscn")
var discard_pile: DicardPile

func setup(new_discard_pile: DicardPile) -> void:
	discard_pile = new_discard_pile
	for child in card_container.get_children():
		card_container.remove_child(child)
	clear_pile()
	discard_pile.card_added.connect(_on_card_added)
	discard_pile.pile_cleared.connect(clear_pile)

func clear_pile():
	for card in discard_pile.cards:
		var child_index = card_container.get_children().find_custom(func(child): return child.card.id == card.is)
		if child_index == -1: return
		var child_to_remove = card_container.get_child(child_index)
		card_container.remove_child(child_to_remove)

func _on_card_added(card: Card):
	card_label.text = "%s" % Format.get_card_str(discard_pile.top_card)
	var card_instance = card_scene.instantiate()
	card_instance.is_static = true
	card_instance.card = card
	card_instance.rotation_degrees = randf_range(-30, 30)
	card_container.add_child(card_instance)
