class_name Player
extends CharacterBody2D


const SPEED: float = 300.0
const JUMP_VELOCITY: float = -400.0


func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if direction:
		velocity = direction * SPEED
	else:
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)

	move_and_slide()
