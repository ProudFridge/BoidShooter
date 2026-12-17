class_name Boid
extends CharacterBody2D

const SPEED: float = 100.0
var player: Player

func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction: Vector2 = (player.global_position - global_position).normalized()
	
	if direction:
		velocity = direction * SPEED
	else:
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)
	
	rotation = direction.angle() + PI / 2
	
	
	move_and_slide()
