extends Node

var dialogue_scene = preload("res://scenes/dialogue_box.tscn")

func play_intro_dialogue():
	var dialogue_instance = dialogue_scene.instantiate()
	dialogue_instance.dialogue = Dialogue.intro_dialogue
	add_child(dialogue_instance)
