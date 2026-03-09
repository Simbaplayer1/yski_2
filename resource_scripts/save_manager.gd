class_name SaveManager extends Resource

@export var saves: Array[Save] = []
@export var active_save_slot: int
@export var active_save: Save:
	get: 
		var index = saves.find_custom(func(save): return save.slot == active_save_slot)
		if index == -1: return
		return saves.get(index)

var max_saves := 3

func get_save_by_id(id: String):
	var save_index: int = saves.find_custom(func(save): return save.id == id)
	return saves[save_index]

func get_save_by_slot(slot: int):
	if saves.is_empty():
		return null
	var found_save = saves.find_custom(func(save: Save): return save.slot == slot)
	return saves[found_save] if found_save > -1 else null

func delete_save(id) -> void:
	var save = get_save_by_id(id)
	print("Deleted save #%s [%s]" % [var_to_str(save.id), save.name])
	saves.erase(save)

func create_save(name: String, difficulty: int, slot: int):
	if slot == max_saves + 1:
		printerr("All saved used up")
		return
	var new_save = Save.create()
	new_save.name = name
	new_save.difficulty = difficulty
	new_save.slot = slot
	
	saves.append(new_save)
	active_save_slot = slot

func switch_active_save(save_slot) -> void:
	active_save_slot = save_slot
