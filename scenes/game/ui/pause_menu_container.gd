extends PanelContainer

@onready var color_rect: ColorRect = $"../ColorRect"
@onready var resume_button: Button = $VBoxContainer/ResumeButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	resume_button.pressed.connect(_on_resume_button_pressed)
	color_rect.hide()
	hide()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause_menu"):
		_switch_state()


func _on_resume_button_pressed() -> void:
	_switch_state()

func _switch_state() -> void:
	get_tree().paused = !get_tree().paused
	visible = !visible
	color_rect.visible = !color_rect.visible
