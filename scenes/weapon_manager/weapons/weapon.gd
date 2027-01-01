@abstract
class_name Weapon
extends Node2D

var weapon_name: String = "Unnamed"
var weapon_manager: WeaponManager

func _init(p_weapon_manager: WeaponManager) -> void:
	self.weapon_manager = p_weapon_manager
	# TODO: Maybe put this inside weapon manager
	weapon_manager.add_child(self)


@abstract
func use_weapon() -> void
