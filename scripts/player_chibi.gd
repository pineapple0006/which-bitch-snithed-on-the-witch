extends CharacterBody2D


var current_scene = "witch_house"

const SPEED = 200.0

func _ready() -> void:
	var to_scene = GameManager.to_scene
	var from_scene = GameManager.from_scene
	global_position = GlobalScript.position_map[from_scene + "-" + to_scene]


func handle_movement():
	var direction_x := Input.get_axis("left", "right")
	var direction_y := Input.get_axis("up", "down")
	if GlobalScript.movement_allowed and (direction_x or direction_y):
		$AnimatedSprite2D.play("walking")
		$AnimatedSprite2D.flip_h = true if direction_x > 0 else false
		velocity.x = direction_x
		velocity.y = direction_y
		velocity = velocity.normalized() * SPEED
	else:
		$AnimatedSprite2D.play("idle")
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
	


func _physics_process(delta: float) -> void:
	handle_movement()
	
	move_and_slide()


func handle_scene_change(to, from):
	print(from + "-" + to)
	global_position = GlobalScript.position_map[from + "-" + to]
	current_scene = to
