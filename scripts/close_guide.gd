extends Area2D


@export var voodoo_guide_collision: CollisionShape2D
@export var voodoo_guide_sprite: Sprite2D

var clickable = false


func _process(delta: float) -> void:
	if not clickable: return
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		voodoo_guide_sprite.visible = false
		await get_tree().create_timer(0.2).timeout
		voodoo_guide_collision.disabled = false

func _on_mouse_entered() -> void:
	clickable = true

func _on_mouse_exited() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	clickable = false
