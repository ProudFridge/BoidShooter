class_name Player
extends CharacterBody2D

const SPEED: float = 100.0
const JUMP_VELOCITY: float = -400.0

const BULLET: Resource = preload("uid://ca885kkvpa4nm")

func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if direction:
		velocity = direction * SPEED
	else:
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)

	move_and_slide()


func _process(delta: float) -> void:
	# Temporary code to spawn bullets
	if Input.is_action_pressed("shoot"):
		var bullet: Bullet = BULLET.instantiate()
		
		# Maybe move into a bullet manager for different bullet types
		bullet.global_position = global_position
		bullet.direction = (get_global_mouse_position() - global_position).normalized()
		
		add_child(bullet)
