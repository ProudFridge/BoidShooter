extends PanelContainer

@onready var color_rect: ColorRect = $"../ColorRect"
@onready var label: Label = $VBoxContainer/Label
@onready var restart_button: Button = $VBoxContainer/RestartButton

func _ready() -> void:
	color_rect.modulate = Color.from_hsv(0,0,0,0)
	label.modulate = Color.from_hsv(0,0,0,0)
	restart_button.modulate = Color.from_hsv(0,0,0,0)


func reveal() -> void:
	visible = true
	var rect_tween: Tween = get_tree().create_tween()
	rect_tween.tween_property(color_rect, "modulate", Color.from_hsv(0.0, 0.0, 1.0, 1.0), 2)
	rect_tween.set_parallel(false)
	
	var label_tween: Tween = get_tree().create_tween()
	label_tween.tween_property(label, "modulate", Color.WHITE, 2)
	label_tween.set_parallel(false)
	
	var button_tween: Tween = get_tree().create_tween()
	button_tween.tween_property(restart_button, "modulate", Color.WHITE, 2)
	#button_tween.set_parallel(true)
