extends TextureRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tooltip_text = "this is a test"
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#func _make_custom_tooltip(for_text: String) -> Object:
#	#var rich_text_label: RichTextLabel = RichTextLabel.new()
#	var rich_text_label: Label = Label.new()
#	rich_text_label.text = "This is a test"
#	return rich_text_label
##
#func _input(event: InputEvent) -> void:
#	if event is InputEventMouseMotion:
#		_make_custom_tooltip("")
