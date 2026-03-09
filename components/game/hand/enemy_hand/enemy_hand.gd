class_name EnemyHandUi extends VBoxContainer

@onready var enemy_list: PanelContainer = %EnemyList
@onready var card_container_grid: Control = %CardContainerGrid

var card_container_scene = preload("res://components/game/hand/card_container.tscn")
var card_scene = preload("res://components/game/card/card.tscn")

var enemies: Array[Player]
var turn_manager: TurnManager

func setup(new_enemies: Array[Player], new_turn_manager: TurnManager) -> void:
	enemies = new_enemies
	turn_manager = new_turn_manager
	turn_manager.turn_started.connect(update_hand)
	turn_manager.turn_ended.connect(update_hand)
	enemy_list.setup(new_enemies, new_turn_manager)
	
	for enemy in enemies:
		var card_container_instance: CardContainer = card_container_scene.instantiate()
		card_container_instance.player = enemy
		card_container_grid.add_child(card_container_instance)
	
	await get_tree().process_frame
	
	_reposition_containers()

func _reposition_containers() -> void:
	var spacing = 4.0
	var current_x = spacing
	
	for child in card_container_grid.get_children():
		if child is Control:
			child.position = Vector2(current_x, 0)
			current_x += card_container_grid.size.x + spacing

func update_hand(player: Player, _state = null):
	var active_player = player
	if active_player.is_user: 
		active_player = enemies[0]
	
	enemy_list.update_enemy_items(active_player, null)
	var target_container: Control = null
	
	var children = card_container_grid.get_children()
	for i in range(children.size()):
		if children[i].player == active_player:
			target_container = children[i]
			break

	if not target_container:
		return

	# Sync Cards
	var existing_cards: Array[Card] = []
	for child in target_container.get_children():
		if child is CardUi:
			existing_cards.append(child.card)

	for card in active_player.hand:
		if not existing_cards.has(card):
			var card_instance: CardUi = card_scene.instantiate()
			card_instance.card = card
			card_instance.show_back = true
			target_container.add_child(card_instance)

	for child in target_container.get_children():
		if child is CardUi and not active_player.hand.has(child.card):
			child.queue_free()
	
	target_container.reorder()
	
	_reposition_containers()
	
	var tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_property(
		card_container_grid, 
		"position:x", 
		-target_container.position.x, 
		0.5
	)
