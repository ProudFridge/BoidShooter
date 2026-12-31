class_name WeaponManager
extends Node2D

var weapons: Array = []
var timer: Timer = Timer.new()
var player: Player

func _init(p_player: Player) -> void:
	self.player = p_player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if player == null:
		push_warning("Player reference cannot be empty in a WeaponManager")
	
	weapons.append(TestWeapon.new(self))
	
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
