class_name Boid
extends RigidBody2D

# TODO: Change back to characterbody2d to see if its the same

const SPEED: float = 100.0
var player: Player

var shape: PackedVector2Array = [
	Vector2(-5,0),
	Vector2(5,0),
	Vector2(0,10)
]


func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	#var velocity: Vector2 = Vector2.ZERO
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction: Vector2 = (player.global_position - global_position).normalized()
	
	if direction:
		state.linear_velocity = direction * SPEED
	else:
		state.linear_velocity = state.linear_velocity.move_toward(Vector2.ZERO, SPEED)
	
	rotation = direction.angle() + PI / 2
	
	#for i: int in get_slide_collision_count():
	#	print(i)
	#	var collision: KinematicCollision2D = get_slide_collision(i)
	#	if collision.get_collider() is Player:
	#		velocity = collision.get_normal() * collision.get_collider_velocity().length()

func _physics_process(delta: float) -> void:
	move_and_collide(linear_velocity * delta)

	
