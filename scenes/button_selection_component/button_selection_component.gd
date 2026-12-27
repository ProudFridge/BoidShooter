class_name ButtonSelectionComponent
extends Node
## Intended to be added as a child of a button
# TODO: Maybe change to a single node that uses an array of buttons so that we only need one node instead of 3

var button: Button
var is_focused: bool
var initial_separation: float = 8
var time: float = 0.08
var current_separation: float = initial_separation
var padding: float = 10
var separation_tween: Tween

func _ready() -> void:
	if get_parent() is Button:
		button = get_parent() as Button
	else:
		push_warning("Parent of a ButtonSelectionComponent must be of type Button")
	
	button.offset_transform_enabled = true
	
	# Connect the signal
	# TODO: fix so the selectors appear when the button is also hovered, focused
	button.mouse_entered.connect(_on_play_button_mouse_entered)
	button.focus_entered.connect(_on_play_button_focus_entered)
	button.focus_exited.connect(_on_play_button_focus_exited)
	button.draw.connect(_on_button_draw)


func _process(delta: float) -> void:
	if separation_tween && separation_tween.is_running():
		button.queue_redraw()

func _on_play_button_mouse_entered() -> void:
	button.grab_focus.call_deferred()

func _on_play_button_focus_entered() -> void:
	is_focused = true
	
	current_separation = initial_separation
	
	if separation_tween:
		separation_tween.kill()
	
	separation_tween = get_tree().create_tween()
	separation_tween.tween_property(self, "current_separation", 0, time)
	separation_tween.set_ease(Tween.EASE_OUT)
	separation_tween.set_trans(Tween.TRANS_CUBIC)

	
func _on_play_button_focus_exited() -> void:
	is_focused = false
	button.offset_transform_scale = Vector2.ONE

func _on_button_draw() -> void:
	if is_focused:
		var rect: Rect2 = button.get_rect()
		button.draw_rect(Rect2(Vector2(0 - current_separation - padding, rect.size.y / 2 - 5), Vector2(-10, 10)), Color.WHITE)
		button.draw_rect(Rect2(Vector2(rect.size.x + current_separation + padding, rect.size.y / 2 - 5), Vector2(10, 10)), Color.WHITE)
