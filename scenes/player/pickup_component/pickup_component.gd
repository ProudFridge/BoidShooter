class_name PickupComponent
extends Area2D
## Used to collect and delete shards from the scene
## Emits [param shard_collected] whenever a shard is collected

var parent: Player
@export var radius: float = 100 
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

signal shard_collected

func _ready() -> void:
	if !(get_parent() is Player):
		push_warning("PickupComponent must be added as a child of a Player node")
	else:
		parent = get_parent()
	
	(collision_shape_2d.shape as CircleShape2D).radius = radius
	body_entered.connect(_on_pickup_component_body_entered)


func _on_pickup_component_body_entered(body: Node2D) -> void:
	if (body as PhysicsBody2D).get_collision_layer_value(5) == true:
		body.get_parent().queue_free()
		shard_collected.emit()
