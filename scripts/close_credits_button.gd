extends Area2D

var hovering = false

@export var credits_sprite: Sprite2D

func _process(delta: float) -> void:
	if not hovering: return
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		credits_sprite.visible = false

func _on_mouse_entered() -> void:
	hovering = true
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)


func _on_mouse_exited() -> void:
	hovering = false
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
