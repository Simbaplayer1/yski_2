class_name ActionAnimation extends Control

signal animation_finished

@onready var animation_player: AnimationPlayer = %AnimationPlayer

enum AnimationType {
	SKIP,
	DRAW,
	REVERSE
}

func _ready() -> void:
	animation_player.animation_finished.connect(_on_animation_finished)

func _on_animation_finished(animation_name: String):
	if animation_name != "REVERSE":
		animation_finished.emit()

func _on_animation_start(type: ActionAnimation.AnimationType):
	animation_player.stop()
	match type:
		AnimationType.SKIP:
			animation_player.play("SKIP")
		AnimationType.DRAW:
			animation_player.play("DRAW")
		AnimationType.REVERSE:
			animation_player.play("REVERSE")
