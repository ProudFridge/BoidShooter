class_name WeaponManager
extends Node2D

var weapons: Array[Weapon] = []
var weapons_rotations: Array[float] = []
var weapons_lines: Array[Line2D] = []

# Physical distance each weapon rotates per second
var rotation_speed: float = 10

var timer: Timer = Timer.new()
var player: Player

# Used to find the radius of the ring each weapon is placed on
# TODO: Maybe make this variable smaller, let the player have a maximum radius and allow them to reduce the separation for more weapons
var ring_separation: float = 20

func _init(p_player: Player) -> void:
	p_player.add_child(self)
	self.player = p_player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if player == null:
		push_warning("Player reference cannot be empty in a WeaponManager")
	
	for i: int in 3:
		add_weapon(TestWeapon.new(self))
	
	timer.wait_time = 0.8
	timer.one_shot = false
	timer.autostart = true
	timer.timeout.connect(
		func() -> void:
			for weapon: Weapon in weapons:
				weapon.use_weapon()
				)
	add_child(timer)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("shoot"):
		for weapon: Weapon in weapons:
			weapon.use_weapon()
	
	# Handle the lines
	for i: int in weapons_lines.size():
		if weapons_lines[i].get_point_count() > 200:
			weapons_lines[i].remove_point(0)
		weapons_lines[i].add_point(weapons[i].position)
		
		
	for i: int in weapons.size():
		var radius: float = ring_separation * (i + 1)
		
		# TODO: Maybe add a focus bar
		if Input.is_action_pressed("focus"):
			var target_angle: float = (get_global_mouse_position() - player.global_position).angle()
			#weapons_rotations[i] = move_toward(weapons_rotations[i], target_angle, 10 * delta)
			weapons_rotations[i] = lerp_angle(weapons_rotations[i], target_angle, 10 * delta)
		else:
			var new_arc_position: float = weapons_rotations[i] * radius + rotation_speed * delta
			var new_angle: float = new_arc_position / radius
			weapons_rotations[i] = new_angle
		weapons[i].position = Vector2.from_angle(weapons_rotations[i]) * radius


## Adds a weapon to the weapons array and sets up the corresponding Line2D node and rotation
func add_weapon(weapon: Weapon) -> void:
	# TODO: Move the rotation logic and trail logic to nodes that can be easily deleted
	weapons.append(weapon)
	# Fix the trails of the weapons "snapping" to their updated positions after the first frame
	weapon.position = Vector2.RIGHT * ring_separation * weapons.size()
	
	# Rotation array
	weapons_rotations.append(0)
	
	# Line array
	var line: Line2D = Line2D.new()
	add_child(line)
	
	var gradient: Gradient = Gradient.new()
	gradient.add_point(0, Color(1,1,1,0))
	gradient.add_point(1, Color.WHITE)
	
	var width_curve: Curve = Curve.new()
	width_curve.add_point(Vector2(0,0),0,1)
	width_curve.add_point(Vector2(1,1),1,0)
	
	line.width_curve = width_curve
	line.gradient = gradient
	line.width = 2
	weapons_lines.append(line)
