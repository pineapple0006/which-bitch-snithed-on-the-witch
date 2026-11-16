extends Area2D

@export var to_scene: String

var clickable = false
var in_range = false


func _process(delta: float) -> void:
	if not clickable or not in_range: return
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		GameManager.switch_to_scene(to_scene)


func _on_mouse_entered() -> void:
	clickable = true

func _on_mouse_exited() -> void:
	clickable = false
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)


func _on_body_entered(body: Node2D) -> void:
	if not body is CharacterBody2D: return
	in_range = true

func _on_body_exited(body: Node2D) -> void:
	if not body is CharacterBody2D: return
	in_range = false
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
