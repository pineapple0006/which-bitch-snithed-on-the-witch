extends Node2D

var target = "sawyer"

const lost = preload("res://assets/lost_video.ogv")

const steps = {
	0: preload("res://assets/backgrounds/voodoo/steps/big fabric.png"),
	1: preload("res://assets/backgrounds/voodoo/steps/dooll cut out.png"),
	2: preload("res://assets/backgrounds/voodoo/steps/doll with cut.png"),
	3: preload("res://assets/backgrounds/voodoo/steps/doll stuffed.png"),
	4: preload("res://assets/backgrounds/voodoo/steps/doll finished.png")
}
var current_step = 0

var wait_for_drag = false
var timeout = false

func _ready() -> void:
	$Posession/PosessionSprite.texture = load("res://assets/backgrounds/voodoo/steps/" + target + ".png")
	$Step.texture = steps[current_step]
	current_step += 1

func _process(delta: float) -> void:
	if current_step > 5:
		return
	if current_step == 5:
		if target != "sawyer": $VideoStreamPlayer.stream = lost
		$VideoStreamPlayer.visible = true
		$VideoStreamPlayer.play()
		current_step += 1
		return
	if not wait_for_drag and not timeout:
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			$Step.texture = steps[current_step]
			current_step += 1
			if current_step == 4:
				wait_for_drag = true
				$Posession.visible = true
			timeout = true
			await get_tree().create_timer(1).timeout
			timeout = false


func _on_video_stream_player_finished() -> void:
	pass
	#get_tree().quit()
