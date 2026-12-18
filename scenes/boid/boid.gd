class_name Boid
extends RigidBody2D

# TODO: Change back to characterbody2d to see if its the same

const SPEED: float = 50.0
var player: Player

var shape: PackedVector2Array = [
	Vector2(-5,0),
	Vector2(5,0),
	Vector2(0,10)
]

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	#var velocity: Vector2 = Vector2.ZERO
	var direction: Vector2 = (player.global_position - global_position).normalized()
	
	if direction:
		state.linear_velocity = direction * SPEED
	else:
		state.linear_velocity = state.linear_velocity.move_toward(Vector2.ZERO, SPEED)
	
	rotation = direction.angle() + PI / 2


func _physics_process(delta: float) -> void:
	move_and_collide(linear_velocity * delta)

func _create_triangle_shape(size: Vector2) -> PackedVector2Array:
	var polygon: PackedVector2Array = []
	polygon.append(Vector2(-size.x / 2, size.y / 2))
	polygon.append(Vector2(size.x / 2, size.y / 2))
	polygon.append(Vector2(0, -size.y / 2))
	
	return polygon
