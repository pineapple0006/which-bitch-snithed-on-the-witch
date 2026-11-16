extends Area2D

const dialogue_scene = preload("res://scenes/dialogue_box.tscn")

@export var character: String

var current_dialogue_line = 0

var clickable = false
var in_range = false


func initialize_dialogue():
	GlobalScript.dialogue_active = true
	var dialogue_instance = dialogue_scene.instantiate()
	dialogue_instance.dialogue = Dialogue.dialogue_map[character]
	dialogue_instance.person = character
	dialogue_instance.z_index = 999
	add_child(dialogue_instance)


func _process(delta: float) -> void:
	if GlobalScript.dialogue_active or not clickable or not in_range: return
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		initialize_dialogue()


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
