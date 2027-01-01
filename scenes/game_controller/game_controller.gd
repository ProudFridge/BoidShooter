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

func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, Vector2(boid_manager.spawn_size)), Color.WHITE, false)

func _on_player_died() -> void:
	# TODO: make the game zoom out into the main menu instead of showing a game over screen
	game_lost_container.reveal()
