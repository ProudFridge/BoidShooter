class_name TestWeapon
extends Weapon


const BULLET: Resource = preload("uid://ca885kkvpa4nm")
var spread_angle: float = deg_to_rad(0)
var sprite_2d: Sprite2D = Sprite2D.new()

func _init(p_weapon_manager: WeaponManager) -> void:
	super._init(p_weapon_manager)
	sprite_2d.texture = load("res://assets/weapon_sprites/TestWeapon.jpg")
	sprite_2d.scale = Vector2(0.2, 0.2)
	add_child(sprite_2d)
	
	weapon_name = "TestWeapon"
	
func _draw() -> void:
	draw_rect(Rect2(Vector2(-5, -5), Vector2(10, 10)), Color.WHITE, true)


func use_weapon() -> void:
	var bullet: Bullet = BULLET.instantiate()
	
	# Maybe move into a bullet manager for different bullet types
	bullet.global_position = global_position
	bullet.direction = (get_global_mouse_position() - bullet.global_position).rotated(randf_range(-spread_angle / 2, spread_angle / 2)).normalized()
	
	add_child(bullet)
