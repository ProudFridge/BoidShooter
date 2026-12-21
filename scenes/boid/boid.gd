class_name Boid
extends CharacterBody2D

# TODO: Change back to characterbody2d to see if its the same

const SPEED: float = 50.0
var player: Player
var target_velocity: Vector2 = Vector2.ZERO
var max_speed: float = 50
var health: float = 100:
	set(new_value):
		health_bar.visible = true
		if new_value > 0:
			health = new_value
			health_bar.value = health
		else:
			die()

var shape: PackedVector2Array = [
	Vector2(-5,0),
	Vector2(5,0),
	Vector2(0,10)
]

@onready var collision_polygon_2d: CollisionPolygon2D = $CollisionPolygon2D
@onready var polygon_2d: Polygon2D = $Polygon2D
@onready var health_bar: ProgressBar = $HealthBar

func _ready() -> void:
	#target_velocity = Vector2.from_angle(randf_rangce(-PI, PI)) * 100
	
	#shape = _create_triangle_shape(Vector2(10, 10))
	#shape = _create_triangle_shape(Vector2(randf_range(10, 20), randf_range(10, 30)))
	shape = _create_triangle_shape(Vector2(10, 20))
	collision_polygon_2d.polygon = shape
	polygon_2d.polygon = shape
	
	# Setup health bar
	health_bar.min_value = 0
	health_bar.max_value = health
	health_bar.value = health
	health_bar.hide()

func _physics_process(delta: float) -> void:
	# Smoothly rotate the boid
	# TODO: replace with a specific acceleration value
	velocity = velocity.move_toward(target_velocity, 1)
	
	collision_polygon_2d.rotation = velocity.angle() + PI / 2
	polygon_2d.rotation = velocity.angle() + PI / 2
	
	velocity = velocity.limit_length(max_speed)
	move_and_slide()


func _create_triangle_shape(size: Vector2) -> PackedVector2Array:
	var polygon: PackedVector2Array = []
	
	polygon.append(Vector2(-size.x / 2, size.y / 2))
	polygon.append(Vector2(size.x / 2, size.y / 2))
	polygon.append(Vector2(0, -size.y / 2))
	
	return polygon


func die() -> void:
	queue_free()
