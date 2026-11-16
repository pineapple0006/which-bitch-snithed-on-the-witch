extends Sprite2D


func _ready() -> void:
	if not GlobalScript.special_missing and GlobalScript.items["fabric"] and GlobalScript.items["needle"]:
		visible = true
