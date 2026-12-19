class_name BoidManager
extends Node

const BOID: Resource = preload("uid://b2vaf50d4pfkd")

var _boids: Array[Boid] = []
var _player: Player
var spawn_size: Vector2 = Vector2(4000, 4000)
var boid_amount: int = 200

# Variables used for the boids algorithm
var _separation_range: float = 8
var _separation_factor: float = 0.05

var _alignment_range: float = 40
var _alignment_factor: float = 0.05

var _cohesion_range: float = 40
var _cohesion_factor: float = 0.0005

func _init(p_player: Player) -> void:
	self._player = p_player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i: int in boid_amount:
		var boid: Boid = BOID.instantiate()
		_boids.append(boid)
		
		boid.position.x = randf_range(0, spawn_size.x)
		boid.position.y = randf_range(0, spawn_size.y)
		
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
		
		# Alignment variables
		var close: Vector2 = Vector2.ZERO
		
		# Separation variables
		var avg_vel: Vector2 = Vector2.ZERO
		var neighboring_separation_boids: int = 0
		
		# Cohesion variables
		var avg_pos: Vector2 = Vector2.ZERO
		var neighbouring_cohesion_boids: int = 0
		
		
		for j: int in _boids.size():
			var other_boid: Boid = _boids[j]
			var distance: float = (other_boid.global_position - boid.global_position).length()
			
			# Separation
			if distance < _separation_range:
				close += boid.global_position - other_boid.global_position
			
			# Alignment
			if distance < _alignment_range:
				avg_vel += other_boid.linear_velocity
				neighboring_separation_boids += 1
			
			# Cohesion
			if distance < _cohesion_range:
				avg_pos += other_boid.global_position
				neighbouring_cohesion_boids += 1
			
		# Alignment	
		boid.target_velocity += close * _separation_factor
		
		# Separation
		if neighboring_separation_boids > 0:
			avg_vel /= neighboring_separation_boids
			boid.target_velocity += (avg_vel - boid.linear_velocity) * _alignment_factor
		
		# Cohesion
		if neighbouring_cohesion_boids > 0:
			avg_pos /= neighbouring_cohesion_boids
			boid.target_velocity += (avg_pos - boid.global_position) * _cohesion_factor
		
		#boid.direction = (_player.global_position - boid.global_position).normalized()
		
	#for i: int in _boids.size():
	#	
	#	var boid: Boid = _boids[i]
	#	for j: int in _boids.size():
			
			
	
