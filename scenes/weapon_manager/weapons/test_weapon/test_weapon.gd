extends Weapon
class_name TestWeapon

const BULLET: Resource = preload("uid://ca885kkvpa4nm")
var spread_angle: float = deg_to_rad(20)
var sprite_2d: Sprite2D = Sprite2D.new()

func _init(p_weapon_manager: WeaponManager) -> void:
	super._init(p_weapon_manager)
	#sprite_2d.texture = GradientTexture2D.new()
	#add_child(sprite_2d)
	
func _draw() -> void:
	draw_rect(Rect2(Vector2(-5, -5), Vector2(10, 10)), Color.WHITE, true)


func use_weapon() -> void:
	var bullet: Bullet = BULLET.instantiate()
	
	# Maybe move into a bullet manager for different bullet types
	bullet.global_position = global_position
	bullet.direction = (get_global_mouse_position() - bullet.global_position).rotated(randf_range(-spread_angle / 2, spread_angle / 2)).normalized()
	
	add_child(bullet)
