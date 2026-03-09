extends Control

@onready var select_save_button: Button = %SelectSaveButton

var save_manager: SaveManager

var save_exists := false

func _ready() -> void:
	save_manager = Game.load_game()
	save_exists = !save_manager.saves.is_empty()
	select_save_button.disabled = !save_exists
	

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file(Path.save_scene if save_exists else Path.save_selector_scene)

func _on_select_save_button_pressed() -> void:
	get_tree().change_scene_to_file(Path.save_selector_scene)

func _on_settings_button_pressed() -> void:
	pass # Open settings

func _on_quit_button_pressed() -> void:
	get_tree().quit()
