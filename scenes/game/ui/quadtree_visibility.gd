extends HBoxContainer

@onready var game: Node2D = $"../../.."
@onready var game_controller: GameController = $"../../../GameController"
@onready var boid_manager: BoidManager = game_controller.boid_manager
@onready var check_box: CheckBox = $CheckBox


func _ready() -> void:
	boid_manager.quadtree.visible = check_box.button_pressed
	check_box.toggled.connect(_on_check_box_toggled)


func _on_check_box_toggled(toggled_on: bool) -> void:
	boid_manager.quadtree.visible = toggled_on
	check_box.release_focus()
