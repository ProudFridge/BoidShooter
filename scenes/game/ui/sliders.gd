extends HBoxContainer

# Sliders
@onready var separation_slider: HSlider = $SlidersContainer/SeparationSlider
@onready var alignment_slider: HSlider = $SlidersContainer/AlignmentSlider
@onready var cohesion_slider: HSlider = $SlidersContainer/CohesionSlider

# Value Labels
@onready var separation_value_label: RichTextLabel = $ValueContainer/SeparationValueLabel
@onready var alignment_value_label: RichTextLabel = $ValueContainer/AlignmentValueLabel
@onready var cohesion_value_label: RichTextLabel = $ValueContainer/CohesionValueLabel

# Maybe change to use a game_manager node or something
# TODO: find a better solution
@onready var game: Node2D = $"../../.."
@onready var game_controller: GameController = $"../../../GameController"
@onready var boid_manager: BoidManager = game_controller.boid_manager

@onready var original_separation: float = boid_manager._separation_factor
@onready var original_alignment: float = boid_manager._alignment_factor
@onready var original_cohesion: float = boid_manager._cohesion_factor

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	separation_slider.value_changed.connect(_on_separation_slider_value_changed)
	alignment_slider.value_changed.connect(_on_alignment_slider_value_changed)
	cohesion_slider.value_changed.connect(_on_cohesion_slider_value_changed)
	
	
func _on_separation_slider_value_changed(value: float) -> void:
	boid_manager._separation_factor = original_separation * value
	separation_value_label.text = str(value) + "x " + str(boid_manager._separation_factor)


func _on_alignment_slider_value_changed(value: float) -> void:
	boid_manager._alignment_factor = original_alignment * value
	alignment_value_label.text = str(value) + "x " + str(boid_manager._alignment_factor)


func _on_cohesion_slider_value_changed(value: float) -> void:
	boid_manager._cohesion_factor = original_cohesion * value
	cohesion_value_label.text = str(value) + "x " + str(boid_manager._cohesion_factor)
