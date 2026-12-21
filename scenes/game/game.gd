extends Node2D

@export var player: Player
var boid_manager: BoidManager = BoidManager.new(player)

@onready var separation_slider: HSlider = $Sliders/VBoxContainer/SeparationBox/SeparationSlider
@onready var alignment_slider: HSlider = $Sliders/VBoxContainer/AlignmentBox/AlignmentSlider
@onready var cohesion_slider: HSlider = $Sliders/VBoxContainer/CohesionBox/CohesionSlider

# UI
# TODO: Make the kill the boids text appear in the centr than tween in to the top
# TODO: Then make add a counter below it for the next upgrade
# Maybe shards collected from boids can grant extra ugrades to players before the next boid upgrade
@onready var panel_container: PanelContainer = $GameLost/GameLostContainer

# TEMPORARY
# TODO: Replace with a system that gradually spawns boids
#var window_size: Vector2 = Vector2(1920, 1080)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#separation_slider.drag_ended.connect(_on_separation_slider_drag_ended)
	#alignment_slider.drag_ended.connect(_on_alignment_slider_drag_ended)
	#cohesion_slider.drag_ended.connect(_on_cohesion_slider_drag_ended)
	
	boid_manager._player = player
	player.position = boid_manager.spawn_size / 2
	player.died.connect(_on_player_died)
	add_child(boid_manager)

func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, Vector2(boid_manager.spawn_size)), Color.WHEAT, false)

func _on_separation_slider_drag_ended(value_changed: bool) -> void:
	boid_manager._separation_factor = value_changed

func _on_alignment_slider_drag_ended(value_changed: bool) -> void:
	boid_manager._alignment_factor = value_changed

func _on_cohesion_slider_drag_ended(value_changed: bool) -> void:
	boid_manager._cohesion_factor = value_changed

func _on_player_died() -> void:
	# TODO: make the game zoom out into the main menu instead of showing a game over screen
	panel_container.reveal()
	
