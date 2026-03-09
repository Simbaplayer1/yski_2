extends Control

@onready var round_status: Control = %RoundStatus
@onready var save_item_container: HBoxContainer = %SaveItemContainer

var blind_item_scene := preload("res://components/ui/blind_selector/blind_item/blind_item.tscn")
var round_selector_scene := preload(Path.round_selector_scene)

var save_manager: SaveManager
var save: Save
var run: Run

func _ready() -> void:
	save_manager = Game.load_game()
	save = save_manager.active_save
	run = save.active_run
	
	clear()
	
	var active_tier = run.active_blind_tier
	
	for tier in Blind.Tier.size():
		var blind_item_instance := blind_item_scene.instantiate()
		blind_item_instance.tier = tier
		blind_item_instance.is_active = active_tier == tier
		save_item_container.add_child(blind_item_instance)

func clear():
	for child in save_item_container.get_children():
		save_item_container.remove_child(child)

func _on_back_button_pressed() -> void:
	save_run()
	get_tree().change_scene_to_file(Path.save_scene)

func _on_spend_button_pressed() -> void:
	run.money -= 10
	save_run()

func _on_hussle_button_pressed() -> void:
	run.money += 10
	save_run()
	
func save_run() -> void:
	print("Saving run...")
	Game.save_game()
	round_status.update()

func _on_enter_blind_button_pressed() -> void:
	var round_selector_instance := round_selector_scene.instantiate()
	round_selector_instance.save_manager = save_manager
	get_tree().change_scene_to_node(round_selector_instance)
