extends PanelContainer

@onready var enemy_item_container: HBoxContainer = %EnemyItemContainer

var enemy_item_scene := preload("res://components/game/enemy_list/enemy_item/enemy_item.tscn")

var turn_manager: TurnManager

func _ready() -> void:
	for child in enemy_item_container.get_children():
		child.queue_free()

func setup(enemies: Array[Player], new_turn_manager: TurnManager) -> void:
	turn_manager = new_turn_manager
	
	for enemy: Enemy in enemies:
		var enemy_item_instance := enemy_item_scene.instantiate()
		enemy_item_instance.enemy = enemy
		enemy_item_container.add_child(enemy_item_instance)
	
	turn_manager.turn_started.connect(update_enemy_items)
	turn_manager.turn_ended.connect(update_enemy_items)

func update_enemy_items(active_player: Player, _state = null) -> void:
	for enemy_item in enemy_item_container.get_children():
		enemy_item.update_ui(turn_manager.active_player.name)
