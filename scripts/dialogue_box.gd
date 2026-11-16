extends Control

var dialogue_people = {
	"smith": load("res://assets/backgrounds/dialogue_people/smith.png"),
	"regina": load("res://assets/backgrounds/dialogue_people/regina.png"),
	"sawyer": load("res://assets/backgrounds/dialogue_people/sawyer.png"),
	"patty": load("res://assets/backgrounds/dialogue_people/patty.png")
}

var person = false
var dialogue
var current_dialogue_line = 0

var talking
var dialogue_active

func write_line():
	if talking: return
	if current_dialogue_line == len(dialogue):
		if person and not GlobalScript.items[person]: GlobalScript.special_missing -= 1
		GlobalScript.items[person] = true
		GlobalScript.movement_allowed = true
		visible = false
		await get_tree().create_timer(1).timeout
		GlobalScript.dialogue_active = false
		queue_free()
		return
	talking = true
	$ColorRect/Label.text = ""
	$AudioStreamPlayer2D.play()
	for letter in dialogue[current_dialogue_line]:
		$ColorRect/Label.text += letter
		await get_tree().create_timer(0.02).timeout
	$AudioStreamPlayer2D.stop()
	talking = false
	current_dialogue_line += 1

func _ready() -> void:
	if person: $Person.texture = dialogue_people[person]
	GlobalScript.movement_allowed = false
	write_line()

func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		write_line()
