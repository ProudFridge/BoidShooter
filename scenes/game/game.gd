extends Node2D

@export var player: Player
const BOID: Resource = preload("uid://b2vaf50d4pfkd")

# TEMPORARY
# TODO: Replace with a system that gradually spawns boids
var window_size: Vector2 = Vector2(1920, 1080)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i: int in 100:
		var boid: Boid = BOID.instantiate()
		
		boid.position.x = randf_range(0, window_size.x)
		boid.position.y = randf_range(0, window_size.y)
		boid.player = player
		
		add_child(boid)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
