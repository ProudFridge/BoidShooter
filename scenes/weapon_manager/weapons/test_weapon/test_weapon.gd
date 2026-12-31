extends Weapon
class_name TestWeapon

const BULLET: Resource = preload("uid://ca885kkvpa4nm")

func _init(p_weapon_manager: WeaponManager) -> void:
	super._init(p_weapon_manager)
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func use_weapon() -> void:
	var bullet: Bullet = BULLET.instantiate()
	
	# Maybe move into a bullet manager for different bullet types
	bullet.global_position = weapon_manager.player.global_position
	bullet.direction = (get_global_mouse_position() - bullet.global_position).normalized()
	
	add_child(bullet)
