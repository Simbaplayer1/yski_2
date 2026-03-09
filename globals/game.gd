extends Node

var save_manager: SaveManager
var save_exists: bool = false

func _ready() -> void:
	load_game()

func load_game():
	#DirAccess.remove_absolute("user://save_manager.res")
	#return
	if !FileAccess.file_exists(Path.save_manager):
		save_manager = SaveManager.new()
		save_game()
	else:
		var loaded_res = ResourceLoader.load(Path.save_manager, "", ResourceLoader.CACHE_MODE_REPLACE)
		if loaded_res is SaveManager:
			save_manager = loaded_res
		else:
			save_manager = SaveManager.new()
	
	save_exists = !save_manager.saves.is_empty()
	return save_manager

func save_game():
	var err = ResourceSaver.save(save_manager, Path.save_manager)
	if err != OK:
		printerr("Save failed: ", err)
	save_exists = !save_manager.saves.is_empty()
