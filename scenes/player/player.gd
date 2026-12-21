class_name Player
extends CharacterBody2D

const SPEED: float = 100.0
const JUMP_VELOCITY: float = -400.0
const BULLET: Resource = preload("uid://ca885kkvpa4nm")
@onready var health_bar: ProgressBar = $HealthBar

@onready var mesh_instance_2d: MeshInstance2D = $MeshInstance2D
@onready var mesh: SphereMesh = mesh_instance_2d.mesh as SphereMesh
@onready var camera_2d: Camera2D = $Camera2D

var health: float = 1000:
	# Lose the game when health goes under 0 and update the health bar
	set(new_value):
		health_bar.visible = true
		if new_value > 0:
			health = new_value
		else:
			health = 0
			died.emit()
		health_bar.value = health
	
signal died

func _ready() -> void:
	# Setup health bar
	# TODO: make the health bar into a universal node that can be used on both boids and the player
	health_bar.min_value = 0
	health_bar.max_value = health
	health_bar.value = health
	health_bar.hide()
	
	
func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if direction:
		#velocity = direction * SPEED
		velocity = velocity.move_toward(direction * SPEED, 10)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, 10)
	
	mesh_instance_2d.scale.x = remap(velocity.length(), 0, SPEED, 20, 22)
	mesh_instance_2d.scale.y = remap(velocity.length(), 0, SPEED, 20, 18)
	mesh_instance_2d.rotation = velocity.angle()
	
	move_and_slide()


func _process(delta: float) -> void:
	# Temporary code to spawn bullets
	if Input.is_action_pressed("shoot"):
		var bullet: Bullet = BULLET.instantiate()
		
		# Maybe move into a bullet manager for different bullet types
		bullet.global_position = global_position
		bullet.direction = (get_global_mouse_position() - global_position).normalized()
		
		add_child(bullet)
