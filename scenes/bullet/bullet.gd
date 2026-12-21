class_name Bullet
extends CharacterBody2D

const SPEED: float = 500.0
var direction: Vector2 = Vector2(0, 1)
var bullet_size: Vector2 = Vector2(10, 8)
var lifetime: float = 3
var damage: float = 20

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	var timer: SceneTreeTimer = get_tree().create_timer(lifetime)
	timer.timeout.connect(func() -> void: queue_free())
	
	(sprite_2d.texture as GradientTexture2D).width = bullet_size.x
	(sprite_2d.texture as GradientTexture2D).height = bullet_size.y
	
	(collision_shape_2d.shape as RectangleShape2D).size = bullet_size

func _physics_process(delta: float) -> void:
	velocity = direction * SPEED
	rotation = direction.angle()
	
	var collision: KinematicCollision2D = move_and_collide(velocity * delta)
	
	if collision:
		var collider: Object = collision.get_collider()
		if collider is Boid:
			(collider as Boid).health -= damage
			#collision.get_collider().queue_free()
			
			queue_free()
	
