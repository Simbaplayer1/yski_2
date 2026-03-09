extends Control

var save_manager: SaveManager
var save: Save

var starting_money := 100

@onready var continue_run_button: Button = %ContinueRunButton
@onready var run_score_label: RichTextLabel = %RunScoreLabel
@onready var run_blind_label: RichTextLabel = %RunBlindLabel
@onready var run_money_label: RichTextLabel = %RunMoneyLabel

func _ready() -> void:
	save_manager = Game.load_game()
	save = save_manager.active_save

	if !save || !save_manager:
		printerr("Acitve save not found")
		return
	
	if save.active_run:
		run_score_label.text = "Score\n%s" % save.active_run.score
		run_blind_label.text = "Blind\n%s" % Blind.Tier.find_key(save.active_run.active_blind_tier)
		run_money_label.text = "Money\n$%s" % save.active_run.money
	else:
		run_score_label.visible = false
		run_blind_label.visible = false
		run_money_label.visible = false
	
	continue_run_button.disabled = !save.active_run
	
func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file(Path.main_menu_scene)

func _on_start_run_button_pressed() -> void:
	var new_run = Run.create(save.name)
	new_run.money = 100
	new_run.save_id = save.id
	print("New run round manager", new_run.round_manager.id)
	save.active_run = new_run
	Game.save_game()
	get_tree().change_scene_to_file(Path.blind_selector_scene)


func _on_continue_run_button_pressed() -> void:
	if save.active_run.round_manager.active_round != null:
		get_tree().change_scene_to_file(Path.round_scene)
	else:
		get_tree().change_scene_to_file(Path.blind_selector_scene)
