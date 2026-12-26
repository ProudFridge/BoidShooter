extends Button


func _ready() -> void:
	self.pressed.connect(_on_play_button_pressed)
	grab_focus.call_deferred()


func _on_play_button_pressed() -> void:
	SwitcherSingleton.goto_scene("uid://bcqnokixb8lko")
