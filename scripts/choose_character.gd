extends Area2D

const voodoo_building_scene = preload("res://scenes/voodoo_building.tscn")

@export var person: String

var clickable = false


func _process(delta: float) -> void:
	if not clickable: return
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		var voodoo_building_instance = voodoo_building_scene.instantiate()
		voodoo_building_instance.target = person
		GameManager.go_to_voodoo_building(voodoo_building_instance)

func _on_mouse_entered() -> void:
	clickable = true

func _on_mouse_exited() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	clickable = false
