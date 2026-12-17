extends Camera2D

var min_zoom: Vector2 = Vector2(5, 5)
var max_zoom: Vector2 = Vector2(0.5, 0.5)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("zoom_in"):
		zoom *= 1.2
	
	if event.is_action_pressed("zoom_out"):
		zoom /= 1.2
	
