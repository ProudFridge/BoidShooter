class_name Boid
extends CharacterBody2D

const SHARD: PackedScene = preload("uid://wj0hbqujsxld")

const SPEED: float = 50.0
var target_velocity: Vector2 = Vector2.ZERO
var min_speed: float = 0
var max_speed: float = 200
# Must be reset to 0 every frame
var acceleration: Vector2 = Vector2.ZERO

var damage: float = 20
var damage_cooldown: float = 5
var damage_cooldown_timer: Timer = Timer.new()

var original_color: Color = Color.BLACK
var border_color: Color = Color.WHITE
var cooldown_color: Color = Color.BLACK
var cooldown_border_color: Color = Color.DARK_SLATE_GRAY
var current_border_color: Color = border_color

var health: float = 100:
	set(new_value):
		health_bar.visible = true
		if new_value > 0:
			health = new_value
			health_bar.value = health
		else:
			die()
		
# TODO: Write a function that translates each flockign algorthm factor to a specific color, so boids wit hsimilar factors end up with similar colors
# TODO: Add a paramter for the amount of danger each boid is in. When the danger is high, boids sshould separate and their minimum speed should icnrease or a while
# Could be the amount of damage taken per second
# TODO: Also add an anger variable that forces the boid to head towards the player

var shape: PackedVector2Array = [
	Vector2(-5,0),
	Vector2(5,0),
	Vector2(0,10)
]

var hull_shape: PackedVector2Array

@onready var collision_polygon_2d: CollisionPolygon2D = $CollisionPolygon2D
@onready var polygon_2d: Polygon2D = $Polygon2D
@onready var health_bar: ProgressBar = $HealthBar
@onready var border: Node2D = $Border

func _ready() -> void:
	border.draw.connect(_on_border_draw)
	#target_velocity = Vector2.from_angle(randf_rangce(-PI, PI)) * 100
	
	#shape = _create_triangle_shape(Vector2(10, 10))
	#shape = _create_triangle_shape(Vector2(randf_range(10, 20), randf_range(10, 30)))
	shape = _create_triangle_shape(Vector2(10, 15))
	hull_shape = shape.duplicate()
	hull_shape.append(shape[0])
	
	collision_polygon_2d.polygon = shape
	polygon_2d.polygon = shape
	polygon_2d.color = original_color
	
	# Setup health bar
	health_bar.min_value = 0
	health_bar.max_value = health
	health_bar.value = health
	health_bar.hide()
	
	# Setup cooldown timer
	damage_cooldown_timer.wait_time = damage_cooldown
	damage_cooldown_timer.timeout.connect(func() -> void:
		polygon_2d.color = original_color
		current_border_color = border_color
		#set_collision_mask_value(1, true)
		)
	add_child(damage_cooldown_timer)

func _physics_process(delta: float) -> void:
	# Smoothly rotate the boid
	# TODO: replace with a specific acceleration value
	#velocity = velocity.move_toward(target_velocity, 1)
	velocity = velocity + acceleration * delta
	acceleration *= 0
	if velocity.length() < min_speed:
		velocity = velocity.normalized() * min_speed
	
	velocity = velocity.limit_length(max_speed)
	
	
	collision_polygon_2d.rotation = velocity.angle() + PI / 2
	polygon_2d.rotation = velocity.angle() + PI / 2
	border.rotation = velocity.angle() + PI / 2
	border.queue_redraw()
	
	var collision: KinematicCollision2D = move_and_collide(velocity * delta)
	
	if collision:
		var collider: Object = collision.get_collider()
		if collider is Player and damage_cooldown_timer.is_stopped():
			(collider as Player).health -= damage
			damage_cooldown_timer.start()
			# TODO: Maybe use this to make the boids pierce through the player
			#set_collision_mask_value(1, false)
			velocity = velocity.bounce(collision.get_normal()).limit_length(100)
			polygon_2d.color = cooldown_color
			current_border_color = cooldown_border_color
	

func _on_border_draw() -> void:
	border.draw_polyline(hull_shape, current_border_color, 1)


static func _create_triangle_shape(size: Vector2) -> PackedVector2Array:
	var polygon: PackedVector2Array = []
	
	polygon.append(Vector2(-size.x / 2, size.y / 2))
	polygon.append(Vector2(size.x / 2, size.y / 2))
	polygon.append(Vector2(0, -size.y / 2))
	
	return polygon


func die() -> void:
	# TEMPORARY
	# TODO: Make a dedicated node that's used to spawn shards on each boid's death
	var shard: Shard = SHARD.instantiate()
	shard.rotate(randf_range(-PI, PI))
	shard.global_position = global_position
	
	get_parent().add_child(shard)
	
	queue_free()
