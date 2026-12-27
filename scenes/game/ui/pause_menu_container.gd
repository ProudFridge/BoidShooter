extends PanelContainer

@onready var color_rect: ColorRect = $"../ColorRect"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	color_rect.hide()
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause_menu"):
		get_tree().paused = !get_tree().paused
		visible = !visible
		color_rect.visible = !color_rect.visible
		
		
