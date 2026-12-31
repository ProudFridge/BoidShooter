class_name WeaponManager
extends Node2D

var weapons: Array[Weapon] = []
var weapons_rotations: Array[float] = []
var timer: Timer = Timer.new()
var player: Player

# Used to find the radius of the ring each weapon is placed on
# TODO: Maybe make this variable smaller, let the player have a maximum radius and allow them to reduce the separation for more weapons
var ring_separation: float = 50

func _init(p_player: Player) -> void:
	self.player = p_player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if player == null:
		push_warning("Player reference cannot be empty in a WeaponManager")
	
	weapons.append(TestWeapon.new(self))
	weapons.append(TestWeapon.new(self))
	
	for weapon: Weapon in weapons:
		weapons_rotations.append(0)
	
	timer.wait_time = 0.25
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
		
	for i: int in weapons.size():
		weapons_rotations[i] += 1 * delta
		weapons[i].position = Vector2.from_angle(weapons_rotations[i]) * ring_separation * (i + 1)
