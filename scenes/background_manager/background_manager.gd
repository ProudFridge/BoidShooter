class_name BackgroundManager
extends Node2D
## Spawns a bunch of squares in the background

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i: int in 3:
		var parallax: Parallax2D = Parallax2D.new()
		var node: Node2D = Node2D.new()
		
		node.draw.connect(_node_draw)
				
				
		add_child(parallax)
		parallax.add_child(node)
		node.queue_redraw()


func _node_draw() -> void:
	for idx: int in 10:
		draw_circle(Vector2(randf_range(0, 512),randf_range(0, 512)), 50, Color.BLACK)

func _draw() -> void:
	for idx: int in 10:
		draw_circle(Vector2(randf_range(0, 512),randf_range(0, 512)), 50, Color.BLACK)
#func _process(delta: float) -> void:
