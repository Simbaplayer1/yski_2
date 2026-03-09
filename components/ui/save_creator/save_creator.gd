extends Control

@onready var slot_label: RichTextLabel = %SlotLabel
@onready var character_name_text: LineEdit = %CharacterNameText
@onready var difficulty_option_button: OptionButton = %DifficultyOptionButton
@onready var create_button: Button = %CreateButton

@export var slot: int
@export var save_manager: SaveManager

func _ready() -> void:
	slot_label.text = "Slot %s" % slot
	create_button.disabled = true

func _on_create_button_pressed() -> void:
	var character_name = character_name_text.text
	var difficulty = difficulty_option_button.selected
	
	print("character_name: %s difficulty: %s Slot %s" % [character_name, difficulty, slot])
	
	save_manager.create_save(character_name, difficulty, slot)
	Game.save_game()
	
	get_tree().change_scene_to_file(Path.save_scene)

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file(Path.save_selector_scene)


func _on_character_name_text_text_changed(new_text: String) -> void:
	create_button.disabled = new_text.is_empty()
