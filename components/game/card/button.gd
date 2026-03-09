extends Button

signal selection_toggled(is_selected: bool)

@export var card_ui: CardUi

@export var valid_offset: float = 2
@export var hover_offset: float = 5
@export var selected_offset: float = 10
@export var hover_selected_offset: float = 12

@export var tween_dur: float = 0.12

var button_pos: Vector2
var button_size: Vector2

var is_selected: bool = false

var tween

func _on_card_ready() -> void:
	if card_ui.is_static:
		self.mouse_filter = MouseFilter.MOUSE_FILTER_IGNORE
		return
	
	button_pos = self.position
	button_size = self.size

func _on_mouse_entered() -> void:
	toggle_hover(true)

func _on_mouse_exited() -> void:
	toggle_hover(false)

func _on_toggled(toggled_on: bool) -> void:
	if !card_ui.is_valid: return
	selection_toggled.emit(toggled_on)
	is_selected = toggled_on
	toggle_selected()

func toggle_selected():
	if tween: tween.kill()
	tween = create_tween()
	
	var offset: float = 0
	
	if is_selected:
		offset = hover_selected_offset
	
	tween.tween_property(self, "position", button_pos + Vector2(0, -offset), tween_dur)
	tween.tween_property(self, "size", button_size + Vector2(0, offset), tween_dur)

func toggle_valid(is_valid: bool):
	if tween: tween.kill()
	tween = create_tween()
	
	var offset: float = 0
	
	if is_valid:
		offset = hover_selected_offset if is_selected else valid_offset
	else:
		offset = 0
	
	tween.tween_property(self, "position", button_pos + Vector2(0, -offset), tween_dur)
	tween.tween_property(self, "size", button_size + Vector2(0, offset), tween_dur)

func toggle_hover(is_hovering: bool):
	if tween: tween.kill()
	tween = create_tween()
	
	var offset: float = 0
	
	if is_hovering:
		offset = hover_selected_offset if is_selected else hover_offset
	else:
		if is_selected:
			offset = selected_offset
		elif card_ui.is_valid:
			offset = valid_offset
		else:
			offset =  0
	
	tween.tween_property(self, "position", button_pos + Vector2(0, -offset), tween_dur)
	tween.tween_property(self, "size", button_size + Vector2(0, offset), tween_dur)
