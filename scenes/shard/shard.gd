class_name Shard
extends Node2D

var size: Vector2 = Vector2(5, 5)

@onready var mesh_instance_2d: MeshInstance2D = $MeshInstance2D
@onready var collision_shape_2d: CollisionShape2D = $StaticBody2D/CollisionShape2D


func _ready() -> void:
	mesh_instance_2d.mesh.size = size
	collision_shape_2d.shape.size = size
