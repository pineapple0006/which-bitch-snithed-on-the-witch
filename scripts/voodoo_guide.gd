extends Area2D


var clickable = false


func _process(delta: float) -> void:
	if not clickable: return
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		$VoodooGuideSprite.visible = true
		$CollisionShape2D.disabled = true
	

func _on_mouse_entered() -> void:
	clickable = true

func _on_mouse_exited() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	clickable = false
