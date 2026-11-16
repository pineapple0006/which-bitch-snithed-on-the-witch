extends Node2D

var cursor_arrow = load("res://assets/cursors/cursor_arrow.png")
var cursor_pointer = load("res://assets/cursors/cursor_pointer.png")
var cursor_grabable = load("res://assets/cursors/cursor_grabable.png")
var cursor_grabbing = load("res://assets/cursors/cursor_grabbing.png")

# Preload all area scenes
const scene_map: Dictionary = {
	"witch_house": preload("res://scenes/witch_house.tscn"),
	"witch_table": preload("res://scenes/witch_table.tscn"),
	"village": preload("res://scenes/village.tscn"),
	"seamstress_house": preload("res://scenes/seamstress_house.tscn"),
	"farm": preload("res://scenes/farm.tscn")
}

var to_scene = "witch_house"
var from_scene = "initial"

var current_scene_name: String
var current_instance: Node
var current_scene: PackedScene
var switching_scene = false

func _ready() -> void:
	Input.set_custom_mouse_cursor(cursor_arrow, Input.CURSOR_ARROW)
	Input.set_custom_mouse_cursor(cursor_pointer, Input.CURSOR_POINTING_HAND)
	Input.set_custom_mouse_cursor(cursor_grabable, Input.CURSOR_MOVE)
	Input.set_custom_mouse_cursor(cursor_grabbing, Input.CURSOR_DRAG)
	
	current_scene = scene_map["witch_house"]
	current_scene_name = "witch_house"
	current_instance = current_scene.instantiate()
	add_child(current_instance)


func toggle_player_camera(on: bool):
	$Player/PlayerCamera.enabled = on

func go_to_voodoo_building(scene):
	from_scene = current_scene_name
	switching_scene = true
	$Camera/LoadingScreen/LoadingScreenAnimationPlayer.play("cover")
	GlobalScript.movement_allowed = false
	await get_tree().create_timer(0.5).timeout
	current_instance.queue_free()
	current_instance = scene
	add_child(current_instance)
	$Camera/LoadingScreen/LoadingScreenAnimationPlayer.play("uncover")
	await get_tree().create_timer(0.5).timeout
	GlobalScript.movement_allowed = true
	switching_scene = false

func switch_to_scene(scene: String, target=false) -> void:
	to_scene = scene
	from_scene = current_scene_name
	switching_scene = true
	$Camera/LoadingScreen/LoadingScreenAnimationPlayer.play("cover")
	GlobalScript.movement_allowed = false
	await get_tree().create_timer(0.5).timeout
	current_scene_name = scene
	current_scene = scene_map[scene]
	current_instance.queue_free()
	current_instance = current_scene.instantiate()
	add_child(current_instance)
	$Camera/LoadingScreen/LoadingScreenAnimationPlayer.play("uncover")
	await get_tree().create_timer(0.5).timeout
	GlobalScript.movement_allowed = true
	switching_scene = false
