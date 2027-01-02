extends Node2D
class_name GameController

@export var player: Player
var boid_manager: BoidManager = BoidManager.new(player)

# UI
# TODO: Make the kill the boids text appear in the centr than tween in to the top
# TODO: Then make add a counter below it for the next upgrade
# Maybe shards collected from boids can grant extra ugrades to players before the next boid upgrade
@export var game_lost_container: PanelContainer

# TEMPORARY
# TODO: Replace with a system that gradually spawns boids
#var window_size: Vector2 = Vector2(1920, 1080)

var shard_amount: int = 0

signal shard_amount_increased(new_value: int)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	boid_manager._player = player
	player.position = boid_manager.spawn_size / 2
	player.camera_2d.limit_left = 0
	player.camera_2d.limit_top = 0
	player.camera_2d.limit_right = round(boid_manager.spawn_size.x)
	player.camera_2d.limit_bottom = round(boid_manager.spawn_size.y)
	
	
	player.died.connect(_on_player_died)
	add_child(boid_manager)
	
	boid_manager.boid_removed.connect(_on_boid_removed)

func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, Vector2(boid_manager.spawn_size)), Color.WHITE, false)


## Shows the game lost panel on the player's death
func _on_player_died() -> void:
	# TODO: make the game zoom out into the main menu instead of showing a game over screen
	game_lost_container.reveal()
	

## Increases the shard amount of the player by 1 every time a boid is killed
# TODO: Make the shard amount increase when the player physically picks up shards
func _on_boid_removed() -> void:
	shard_amount += 1
	shard_amount_increased.emit(shard_amount)


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_inventory"):
		if !is_inventory_generated:
			_generate_inventory()
		
		v_box_container.visible = !v_box_container.visible

	
var is_inventory_generated: bool = false
@onready var v_box_container: VBoxContainer = $"../Inventory/VBoxContainer"
# TODO: Replace into a component that can be added by the GameController
func _generate_inventory() -> void:
	for node: Node in v_box_container.get_children():
		node.queue_free()
	
	for weapon: Weapon in player.weapon_manager.weapons:
		var sprite: TextureRect = TextureRect.new()
		sprite.texture = load("res://assets/weapon_sprites/TestWeapon.jpg")
		sprite.tooltip_text = weapon.weapon_name
		print(weapon.weapon_name)
		v_box_container.add_child(sprite)
