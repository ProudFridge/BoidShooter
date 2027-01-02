extends HBoxContainer

@export var game_controller: GameController
@export var rich_text_label: RichTextLabel

func _ready() -> void:
	game_controller.shard_amount_increased.connect(_on_shard_amount_increased)


func _on_shard_amount_increased(new_value: int) -> void:
	rich_text_label.text = str(new_value)
