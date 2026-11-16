extends Area2D

@export var voodoo_building: Node2D

var draggable = false
var dragging = false

func _unhandled_input(event: InputEvent) -> void:
	print(global_position)
	if not dragging: return
	if event is InputEventMouseMotion:
		global_position += event.relative
		global_position.x = clamp(global_position.x, -900, 900)
		global_position.y = clamp(global_position.y, -400, 400)


func _process(delta: float) -> void:
	if not dragging:
		if sqrt((global_position.x)**2 + (global_position.y)**2) < 250:
			visible = false
			voodoo_building.wait_for_drag = false
	
	if draggable:
		Input.set_default_cursor_shape(Input.CURSOR_MOVE)
	else:
		dragging = false
		return
	
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.set_default_cursor_shape(Input.CURSOR_DRAG)
		dragging = true
	else:
		dragging = false


func _on_mouse_entered() -> void:
	draggable = true


func _on_mouse_exited() -> void:
	draggable = false
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
