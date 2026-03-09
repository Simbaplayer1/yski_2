extends Control

var round_scene = preload(Path.round_scene)

var save_manager: SaveManager
var run: Run

@onready var round_item_container: CenterContainer = %RoundItemContainer

var round_item_scene = preload("res://components/ui/round_selector/round_item/round_item.tscn")

var selected_round_index: int = 0

func _ready() -> void:
	save_manager = Game.load_game()
	run = save_manager.active_save.active_run
	clear()
	
	var blind = Blind.create(run.active_blind_tier)
	blind.generate_config_alternative()
	
	for i in blind.round_configs.size():
		var round_config = blind.round_configs.get(i)
		var round_item_instance = round_item_scene.instantiate()
		round_item_instance.round_config = round_config
		round_item_instance.visible = i == 0
		round_item_instance.connect("start", _on_round_item_start)
		round_item_container.add_child(round_item_instance)

func clear():
	for child in round_item_container.get_children():
		round_item_container.remove_child(child)

func _on_decrement_item_button_pressed() -> void:
	update_container(-1)

func _on_increment_item_button_pressed() -> void:
	update_container(1)

func update_container(direction: int) -> void:
	var item_count: int = round_item_container.get_child_count()
	selected_round_index = (selected_round_index + direction + item_count) % item_count
	
	for i in item_count:
		var round_item = round_item_container.get_child(i)
		round_item.visible = i == selected_round_index

func _on_round_item_start(round_config: RoundConfig) -> void:
	run.round_manager.create_round(round_config)
	run.money -= round_config.enter_fee
	Game.save_game()
	get_tree().change_scene_to_file(Path.round_scene)

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://components/ui/blind_selector/blind_selector.tscn")
