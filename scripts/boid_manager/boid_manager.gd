class_name BoidManager
extends Node

const BOID: Resource = preload("uid://b2vaf50d4pfkd")

var _boids: Array[Boid] = []
var window_size: Vector2 = Vector2(1920, 1080)
var _player: Player

func _init(p_player: Player) -> void:
	self._player = p_player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i: int in 100:
		var boid: Boid = BOID.instantiate()
		_boids.append(boid)
		
		boid.position.x = randf_range(0, window_size.x)
		boid.position.y = randf_range(0, window_size.y)
		boid.player = _player
		boid.tree_exited.connect(
			func() -> void:
				_boids.erase(boid)
				)
		
		
		add_child(boid)

func _process(delta: float) -> void:
	#for boid: Boid in _boids:
	for i: int in _boids.size():
		var boid: Boid = _boids[i]
		boid.linear_velocity = Vector2i(1, 0)
		boid.direction = (_player.global_position - boid.global_position).normalized()
		
	#for i: int in _boids.size():
	#	
	#	var boid: Boid = _boids[i]
	#	for j: int in _boids.size():
			
			
	
