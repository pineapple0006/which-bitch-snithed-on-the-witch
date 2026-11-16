extends Area2D

@export var splash: Sprite2D
@export var game: Node

var hovering = false

func _process(delta: float) -> void:
	if not hovering: return
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		GlobalScript.movement_allowed = true
		game.play_intro_dialogue()
		splash.queue_free()

func _on_mouse_entered() -> void:
	hovering = true
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)


func _on_mouse_exited() -> void:
	hovering = false
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
