extends PanelContainer

@onready var character_name_label: RichTextLabel = %CharacterNameLabel
@onready var active_run_label: RichTextLabel = %ActiveRunLabel
@onready var score_label: RichTextLabel = %ScoreLabel
@onready var money: RichTextLabel = %Money

var save: Save
var run: Run

func _ready() -> void:
	var save_manager: SaveManager = Game.load_game()
	save = save_manager.active_save
	run = save.active_run
	
	update()
	
func update():
	character_name_label.text = save.name
	
	if run:
		active_run_label.text = "Active Run: %s" % run.id.split("-")[-1]
		score_label.text = "Score: %s" % var_to_str(run.score)
		money.text = "Money: $%s" % var_to_str(run.money)
		score_label.visible = true
		money.visible = true
	else:
		active_run_label.text = "Active Run: None"
		score_label.visible = false
		money.visible = false
