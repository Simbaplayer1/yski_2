extends Control

var save_manager: SaveManager
var save_item_scene := preload(Path.save_selector_item_scene)

@onready var save_item_container: HBoxContainer = %SaveItemContainer

func _ready() -> void:
	clear()
	save_manager = Game.load_game()
	print(save_manager.saves)
	
	for slot in save_manager.max_saves:
		var save_item_instance := save_item_scene.instantiate()
		save_item_instance.slot = slot + 1
		save_item_instance.save_manager = save_manager
		
		save_item_container.add_child(save_item_instance)

func _on_back_button_pressed() -> void:
	var main_menu_scene = load(Path.main_menu_scene)
	get_tree().change_scene_to_packed(main_menu_scene)

func clear():
	for child in save_item_container.get_children():
		save_item_container.remove_child(child)
