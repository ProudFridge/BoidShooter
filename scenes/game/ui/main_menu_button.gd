extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.pressed.connect(_on_restart_button_pressed)


func _on_restart_button_pressed() -> void:
	SwitcherSingleton.goto_scene("uid://bdv1v4ohqi2gh")
	get_tree().paused = false
