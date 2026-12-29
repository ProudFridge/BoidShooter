class_name BoidManager
extends Node2D

const BOID: Resource = preload("uid://b2vaf50d4pfkd")

# TODO: move this into an enum or even its own class
var global_state: int = 0

var _boids: Array[Boid] = []
var _player: Player
var spawn_size: Vector2 = Vector2(1000, 1000)
var boid_amount: int = 100
var quadtree: Quadtree = Quadtree.new(Quadtree.Rectangle.new(spawn_size / 2, spawn_size / 2), 4)

# Variables used for the boids algorithm
var _separation_range: float = 50
var _separation_factor: float = 0.01
#var _separation_factor: float = 1

var _alignment_range: float = 100
var _alignment_factor: float = 0.125

var _cohesion_range: float = 80
var _cohesion_factor: float = 0.01

func _init(p_player: Player) -> void:
	self._player = p_player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i: int in boid_amount:
		var boid: Boid = BOID.instantiate()
		_boids.append(boid)
		
		boid.position.x = randf_range(0, spawn_size.x)
		boid.position.y = randf_range(0, spawn_size.y)
		
		boid.tree_exited.connect(
			func() -> void:
				_boids.erase(boid)
				)
		
		add_child(boid)
		
	_rebuild_quadtree()
	print(quadtree.get_node_count())
	add_child(quadtree)
	
#
#var range_center: Vector2 = Vector2(200,400)
#var range_size: Vector2 = Vector2(50, 50)
#func _draw() -> void:
#	#draw_rect(Rect2(range_center - range_size, range_size * 2), Color.AQUAMARINE, false)
#	draw_circle(range_center, 50, Color.AQUA, false)
#	#var nodes: Array[Node2D] = quadtree.query(Quadtree.Rectangle.new(range_center, range_size))
#	var nodes: Array[Node2D] = quadtree.query_radius(range_center, 50)
#	for node: Node2D in nodes:
#		draw_circle(node.global_position, 5, Color.AQUA)
	

func _process(delta: float) -> void:
	#range_center = get_local_mouse_position()
	_rebuild_quadtree()
	
	# Maybe make every boid store their own rules so that some boids can attack the player while others can standby
	# Or make it so that boids calm down after attacking the player
	for i: int in _boids.size():
		if _boids[i].global_position.x < 0:
			_boids[i].global_position.x = spawn_size.x
			#velocity.x += (0 - boid.global_position.x)
		if _boids[i].global_position.x > spawn_size.x:
			_boids[i].global_position.x = 0
			#velocity.x += (spawn_size.x - boid.global_position.x)
		if _boids[i].global_position.y > spawn_size.y:
			_boids[i].global_position.y = 0
			#velocity.y += (spawn_size.y - boid.global_position.y)
		if _boids[i].global_position.y < 0:
			_boids[i].global_position.y = spawn_size.y
		
		
		var added_velocity: Vector2 = Vector2.ZERO
		
		if global_state == 0:
			added_velocity += seperation_rule(_boids[i], _separation_range, _separation_factor)
			added_velocity += alignment_rule(_boids[i], _alignment_range, _alignment_factor)
			added_velocity += cohesion_rule(_boids[i], _cohesion_range, _cohesion_factor)
			#added_velocity += player_avoidance_rule(_boids[i])
			#added_velocity += player_attraction_rule(_boids[i])
		if global_state == 1:
			#added_velocity += border_rule(_boids[i])
		#added_velocity += player_avoidance_rule(_boids[i])
			added_velocity += player_attraction_rule(_boids[i])
		
		_boids[i].target_velocity += added_velocity


func seperation_rule(boid: Boid, separation_range: float, separation_factor: float) -> Vector2:
	# Separaton variables
	var velocity: Vector2 = Vector2.ZERO
	
	#var boids: Array[Node2D] = quadtree.query_radius(boid.global_position, separation_range)
	var boids: Array[Node2D] = quadtree.query(Quadtree.Rectangle.new(boid.global_position, Vector2(separation_range, separation_range)))
	
	for other_boid: Node2D in boids:
		if boid != other_boid:
			#var distance: float = (other_boid.global_position - boid.global_position).length()
			
			#if distance < separation_range && distance > 0:
				#velocity += (boid.global_position - other_boid.global_position) * (1 / distance)
			velocity += (boid.global_position - other_boid.global_position)
	
	#for j: int in _boids.size():
	#	var other_boid: Boid = _boids[j]
	#	if boid != other_boid:
	#		var distance: float = (other_boid.global_position - boid.global_position).length()
	#		
	#		if distance < separation_range && distance > 0:
	#			#velocity += (boid.global_position - other_boid.global_position) * (1 / distance)
	#			velocity += (boid.global_position - other_boid.global_position)
	
	return velocity * separation_factor


func alignment_rule(boid: Boid, alignment_range: float, alignment_factor: float) -> Vector2:
	var avg_vel: Vector2 = Vector2.ZERO
	var neighboring_alignment_boids: int = 0
	
	#var boids: Array[Node2D] = quadtree.query_radius(boid.global_position, alignment_range)
	var boids: Array[Node2D] = quadtree.query(Quadtree.Rectangle.new(boid.global_position, Vector2(alignment_range, alignment_range)))
	
	for other_boid: Node2D in boids:
		if boid != other_boid:
			avg_vel += other_boid.velocity
			neighboring_alignment_boids += 1
	
	
	#for j: int in _boids.size():
	#	var other_boid: Boid = _boids[j]
	#	if boid != other_boid:
	#		var distance: float = (other_boid.global_position - boid.global_position).length()
	#		
	#		if distance < alignment_range:
	#			avg_vel += other_boid.velocity
	#			neighboring_alignment_boids += 1
	
	if neighboring_alignment_boids > 0:
		avg_vel /= neighboring_alignment_boids
	
	return (avg_vel - boid.velocity) * alignment_factor
			

func cohesion_rule(boid: Boid, cohesion_range: float, cohesion_factor: float) -> Vector2:
	var avg_pos: Vector2 = Vector2.ZERO
	var neighboring_cohesion_boids: int = 0
	
	#var boids: Array[Node2D] = quadtree.query_radius(boid.global_position, cohesion_range)
	var boids: Array[Node2D] = quadtree.query(Quadtree.Rectangle.new(boid.global_position, Vector2(cohesion_range, cohesion_range)))
	
	for other_boid: Node2D in boids:
		if boid != other_boid:
			avg_pos += other_boid.global_position
			neighboring_cohesion_boids += 1
	
	#
	#for j: int in _boids.size():
	#	var other_boid: Boid = _boids[j]
	#	if boid != other_boid:
	#		var distance: float = (other_boid.global_position - boid.global_position).length()
	#		
	#		if distance < cohesion_range:
	#			avg_pos += other_boid.global_position
	#			neighboring_cohesion_boids += 1
	
	if neighboring_cohesion_boids > 0:
		avg_pos /= neighboring_cohesion_boids
	
	return (avg_pos - boid.global_position) * cohesion_factor


var turn_factor: float = 1000
func border_rule(boid: Boid) -> Vector2:
	var velocity: Vector2 = Vector2.ZERO
	
	if boid.global_position.x < 0:
		velocity.x += turn_factor
		#velocity.x += (0 - boid.global_position.x)
	if boid.global_position.x > spawn_size.x:
		velocity.x -= turn_factor
		#velocity.x += (spawn_size.x - boid.global_position.x)
	if boid.global_position.y > spawn_size.y:
		velocity.y -= turn_factor
		#velocity.y += (spawn_size.y - boid.global_position.y)
	if boid.global_position.y < 0:
		velocity.y += turn_factor
		#velocity.y += (0 - boid.global_position.y)
		
	return velocity * turn_factor

var player_avoidance: float = 20
var player_avoidance_range: float = 50
func player_avoidance_rule(boid: Boid) -> Vector2:
	var velocity: Vector2 = Vector2.ZERO
	
	if (boid.global_position - _player.global_position).length() < player_avoidance_range:
		velocity += (boid.global_position - _player.global_position) * (1 / (boid.global_position - _player.global_position).length()) * player_avoidance
	
	return velocity
	
var player_attraction: float = 2000000000
var player_attraction_range: float = 200
func player_attraction_rule(boid: Boid) -> Vector2:
	var velocity: Vector2 = Vector2.ZERO
	
	if (boid.global_position - _player.global_position).length() > player_avoidance_range:
		#velocity += (boid.global_position - _player.global_position) * player_avoidance
		velocity += (_player.global_position - boid.global_position) 
	
	return velocity * player_attraction


func _increment_global_state() -> void:
	global_state = (global_state + 1) % 2

# Rebuilds the quadtree by reinserting all the boids again and calling queue_redraw()
func _rebuild_quadtree() -> void:
	quadtree.nodes = []
	quadtree.top_left = null
	quadtree.top_right = null
	quadtree.bottom_left = null
	quadtree.bottom_right = null
	
	for boid: Boid in _boids:
		quadtree.insert(boid)
	
	quadtree.queue_redraw()
