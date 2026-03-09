#class_name CardUI extends Control
#
#@onready var button: Button = %Button
#@onready var texture: TextureRect = %Texture
#@onready var tooltip_panel: LineEdit = %TooltipPanel
#@onready var play_box: Button = %PlayBox
#@onready var valid_label: LineEdit = %ValidLabel
#
#@export var is_static: bool = false
#@export var is_selected: bool = false
#@export var card: Card
#
#signal play_card(card: Card)
#signal select_card(card: Card)
#signal deselect_card(card: Card)
#
#var is_valid: bool = false
#
#var tween: Tween
#var tween_dur = 0.1
#
#var button_pos: Vector2
#var button_size: Vector2
#
#var is_hovering: bool = false
#var is_play_ready: bool = false:
	#set(value):
		#if is_play_ready != value: 
			#is_play_ready = value
			#_update_play_ready_visuals()
#
#func _ready() -> void:
	#if is_static:
		#button.mouse_filter = MouseFilter.MOUSE_FILTER_IGNORE
	#if card:
		#texture.texture = load("res://art/card/card_template_%s.png" % card.rank.rank_index)
		#tooltip_panel.theme = load("res://themes/colors/%s.tres" % card.color.name.to_lower())
		#tooltip_panel.text = Format.get_card_str(card)
	#
	#valid_label.visible = false
	#tooltip_panel.visible = false
	#play_box.visible = false
	#button_pos = button.position
	#button_size = button.size
	#
	#if card:
		#texture.re_color(card.color.background, card.color.shadow)
	#else:
		#texture.re_color(Color.GRAY, Color.BLACK)
#
#func _process(_delta: float) -> void:
	#if is_hovering && is_valid:
		#texture.position.y = clamp(get_local_mouse_position().y, -texture.size.y, 0)
		#is_play_ready = check_intersection() 
		#play_box.visible = is_play_ready
		#tooltip_panel.visible = false
	#else:
		#is_play_ready = false
		#texture.position.y = 0
#
#func revalidate():
	#var can_select = get_parent().can_select(card)
	#valid_label.visible = can_select
	#is_valid = can_select
#
#func _update_play_ready_visuals() -> void:
	#if tween: tween.kill()
	#tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	#
	#if is_play_ready:
		#play_box.theme = load("res://themes/colors/green.tres")
		#tween.tween_property(texture, "scale", Vector2(1.25, 1.25), tween_dur)
	#else:
		#play_box.theme = load("res://themes/colors/red.tres")
		#tween.tween_property(texture, "scale", Vector2(1, 1), tween_dur)
#
#func check_intersection() -> bool:
	#return texture.get_global_rect().intersects(play_box.get_global_rect())
#
#func _on_button_mouse_entered() -> void:
	#if is_hovering: return
	#if tween: tween.kill()
	#tween = create_tween().set_parallel(true)
	#
	#var target_pos = button_pos + Vector2(0, -5)
	#var target_size = button_size + Vector2(0, 5)
	#
	#if is_selected:
		#target_pos = button_pos + Vector2(0, -17.5)
		#target_size = button_size + Vector2(0, 17.5)
		#
	#tween.tween_property(button, "position", target_pos, tween_dur)
	#tween.tween_property(button, "size", target_size, tween_dur)
	#tooltip_panel.visible = true
#
#func _on_button_mouse_exited() -> void:
	#if is_hovering: return
	#if tween: tween.kill()
	#tween = create_tween().set_parallel(true)
	#
	#var target_pos = button_pos
	#var target_size = button_size
	#
	#if is_selected:
		#target_pos = button_pos + Vector2(0, -15)
		#target_size = button_size + Vector2(0, 15)
		#
	#tween.tween_property(button, "position", target_pos, tween_dur)
	#tween.tween_property(button, "size", target_size, tween_dur)
	#tooltip_panel.visible = false
#
#func _on_button_toggled(toggled_on: bool) -> void:
	#if tween: tween.kill()
	#tween = create_tween().set_parallel(true)
	#
	#if !is_valid: return
	#is_selected = toggled_on
	#
	#if is_selected:
		#tween.tween_property(button, "position", button_pos + Vector2(0, -15), tween_dur)
		#tween.tween_property(button, "size", button_size + Vector2(0, 15), tween_dur)
		#tween.tween_property(texture, "scale", Vector2(1.1, 1.1), tween_dur)
		#select_card.emit(card)
	#else:
		#tween.tween_property(button, "position", button_pos, tween_dur)
		#tween.tween_property(button, "size", button_size, tween_dur)
		#tween.tween_property(texture, "scale", Vector2.ONE, tween_dur)
		#deselect_card.emit(card)
#
#func _on_button_button_down() -> void:
	#if !is_selected:
		#is_hovering = true
#
#func _on_button_button_up() -> void:
	#if is_play_ready && is_valid:
		#play_card.emit(card)
	#else:
		#is_hovering = false
		#play_box.visible = false
		#_on_button_mouse_exited()
