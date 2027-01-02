class_name Player
extends CharacterBody2D

# Two upgrade types:
# Ones taht randomly upgrade a weapon
# Ones that let the player chppse which weapon they want t o upgrade
# Other types:
# Upgradse to the maximum weapon capcity
# Upgrades to the weapons maximum capacity

const BULLET: Resource = preload("uid://ca885kkvpa4nm")

var normal_speed: float = 100
var sprint_speed: float = 250
var current_speed: float = normal_speed

var weapon_manager: WeaponManager = WeaponManager.new(self)
@export var pickup_component: PickupComponent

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
	
	#add_child(weapon_manager)
	
	
func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if Input.is_action_pressed("sprint"):
		current_speed = sprint_speed
	else:
		current_speed = normal_speed
	
	if direction:
		#velocity = direction * SPEED
		velocity = velocity.move_toward(direction * current_speed, 10)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, 10)
	
	mesh_instance_2d.scale.x = remap(velocity.length(), 0, current_speed, 20, 22)
	mesh_instance_2d.scale.y = remap(velocity.length(), 0, current_speed, 20, 18)
	mesh_instance_2d.rotation = velocity.angle()
	
	move_and_slide()
