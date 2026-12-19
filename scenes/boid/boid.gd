class_name Boid
extends RigidBody2D

# TODO: Change back to characterbody2d to see if its the same

const SPEED: float = 50.0
var player: Player
var target_velocity: Vector2 = Vector2.ZERO
var max_speed: float = 100

var shape: PackedVector2Array = [
	Vector2(-5,0),
	Vector2(5,0),
	Vector2(0,10)
]

@onready var collision_polygon_2d: CollisionPolygon2D = $CollisionPolygon2D
@onready var polygon_2d: Polygon2D = $Polygon2D

func _ready() -> void:
	#target_velocity = Vector2.from_angle(randf_range(-PI, PI)) * 100
	
	#shape = _create_triangle_shape(Vector2(10, 10))
	#shape = _create_triangle_shape(Vector2(randf_range(10, 20), randf_range(10, 30)))
	shape = _create_triangle_shape(Vector2(10, 20))
	collision_polygon_2d.polygon = shape
	polygon_2d.polygon = shape

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	#var velocity: Vector2 = Vector2.ZERO
	#var direction: Vector2 = (player.global_position - global_position).normalized()
	
	#if direction:
	#	state.linear_velocity = direction * SPEED
	#else:
	#	state.linear_velocity = state.linear_velocity.move_toward(Vector2.ZERO, SPEED)
	
	rotation = linear_velocity.angle() + PI / 2
	
	#state.linear_velocity = state.linear_velocity.move_toward(target_velocity, 1)
	state.linear_velocity = target_velocity
	#state.linear_velocity = state.linear_velocity.limit_length(max_speed)


func _physics_process(delta: float) -> void:
	move_and_collide(linear_velocity.limit_length(max_speed) * delta)

func _create_triangle_shape(size: Vector2) -> PackedVector2Array:
	var polygon: PackedVector2Array = []
	
	polygon.append(Vector2(-size.x / 2, size.y / 2))
	polygon.append(Vector2(size.x / 2, size.y / 2))
	polygon.append(Vector2(0, -size.y / 2))
	
	return polygon
