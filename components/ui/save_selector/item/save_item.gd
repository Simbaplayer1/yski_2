extends VBoxContainer

@onready var save_id_label: RichTextLabel = %SaveIdLabel
@onready var save_name_label: RichTextLabel = %SaveNameLabel
@onready var score_label: RichTextLabel = %ScoreLabel
@onready var select_button: Button = %SelectButton
@onready var delete_button: Button = %DeleteButton

@export var slot: int
@export var save_manager: SaveManager

var save: Save
var is_empty := true

func _ready() -> void:
	if !save_manager:
		return

	update()

func update() -> void:
	save = save_manager.get_save_by_slot(slot)
	is_empty = save == null
	
	save_id_label.text = "Slot %s" % (slot)
	save_name_label.text = "%s" % "Empty" if is_empty else save.name
	score_label.text = " " if is_empty else "Score: %s" % var_to_str(save.score)
	
	select_button.text = "New" if is_empty else "Select"
	delete_button.disabled = is_empty


func _on_select_button_pressed() -> void:
	if save:
		save_manager.active_save_id = save.id
		Game.save_game()

	if is_empty:
		var save_creator_scene = preload(Path.save_creator_scene)
		var save_creator_instance = save_creator_scene.instantiate()
		
		save_creator_instance.slot = slot
		save_creator_instance.save_manager = save_manager
		
		get_tree().change_scene_to_node(save_creator_instance)
	else:
		get_tree().change_scene_to_file(Path.save_scene)


func _on_delete_button_pressed() -> void:
	save_manager.delete_save(save.id)
	Game.save_game()
	update()
