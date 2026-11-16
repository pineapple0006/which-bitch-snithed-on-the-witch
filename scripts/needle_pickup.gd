extends Area2D


var clickable = false

func _process(delta: float) -> void:
	if not clickable: return
	Input.set_default_cursor_shape(Input.CURSOR_MOVE)
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		visible = false
		GlobalScript.items["needle"] = true

func _ready() -> void:
	if GlobalScript.items["needle"]: return
	
	visible = true


func _on_mouse_entered() -> void:
	clickable = true

func _on_mouse_exited() -> void:
	clickable = false
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
