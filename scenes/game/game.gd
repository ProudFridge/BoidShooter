extends Node2D

@export var player: Player
var boid_manager: BoidManager = BoidManager.new(player)

# TEMPORARY
# TODO: Replace with a system that gradually spawns boids
#var window_size: Vector2 = Vector2(1920, 1080)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	boid_manager._player = player
	add_child(boid_manager)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
