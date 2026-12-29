class_name Quadtree
extends Node2D
# Implemented using the pseudocode on wikipedia on TheCodingTrain's series on this topic

var capacity: int
var boundary: Rectangle
var nodes: Array[Node2D] = []

var top_left: Quadtree
var top_right: Quadtree
var bottom_left: Quadtree
var bottom_right: Quadtree

## Alternative class used instead of Rect2 so that the center is in the middle of the rectangle instead of the top left
class Rectangle:
	var center: Vector2
	var half_size: Vector2
	
	func _init(p_center: Vector2, p_half_size: Vector2) -> void:
		self.center = p_center
		self.half_size = p_half_size
	
	func has_point(point: Vector2) -> bool:
		return (point.x < center.x + half_size.x &&
				point.x >= center.x - half_size.x &&
				point.y < center.y + half_size.y &&
				point.y >= center.y - half_size.y)
	
	func intersects_rectangle(rectangle: Rectangle) -> bool:
		return !(rectangle.center.x - rectangle.half_size.x > center.x + half_size.x ||
		 	rectangle.center.x + rectangle.half_size.x < center.x - half_size.x ||
			rectangle.center.y - rectangle.half_size.y > center.y + half_size.y ||
			rectangle.center.y + rectangle.half_size.y < center.y - half_size.y)

## [param p_boundary] represents a Rect2 whose position is the center and size is the half-dimensions of each quadtree
func _init(p_boundary: Rectangle, p_capacity: int) -> void:
	self.boundary = p_boundary
	self.capacity = p_capacity
	

## Inserts a node into the appropriate quad of a quadtree, splitting it if necessary
func insert(node: Node2D) -> bool:
	# Ignore objects that do not belong in this quadtree
	if (!boundary.has_point(node.global_position)):
		return false
	
	# Add the node if there's space and the quadtree has no subdivisions
	if (nodes.size() < capacity && top_left == null):
		nodes.append(node)
		return true
	else:
		# Subdivide if the quadtree has reached capacity and not already divided
		if (top_left == null):
			subdivide()
			
		if top_left.insert(node): return true
		if top_right.insert(node): return true
		if bottom_left.insert(node): return true
		if bottom_right.insert(node): return true
	
	return false


## Creates four children that fully divide this quad into four quads of equal area
func subdivide() -> void:
	var top_left_boundary: Rectangle = Rectangle.new(Vector2(boundary.center.x - boundary.half_size.x / 2, boundary.center.y - boundary.half_size.y / 2), boundary.half_size / 2)
	var top_right_boundary: Rectangle = Rectangle.new(Vector2(boundary.center.x + boundary.half_size.x / 2, boundary.center.y - boundary.half_size.y / 2), boundary.half_size / 2)
	var bottom_left_boundary: Rectangle = Rectangle.new(Vector2(boundary.center.x - boundary.half_size.x / 2, boundary.center.y + boundary.half_size.y / 2), boundary.half_size / 2)
	var bottom_right_boundary: Rectangle = Rectangle.new(Vector2(boundary.center.x + boundary.half_size.x / 2, boundary.center.y + boundary.half_size.y / 2), boundary.half_size / 2)
	
	top_left = Quadtree.new(top_left_boundary, capacity)
	top_right = Quadtree.new(top_right_boundary, capacity)
	bottom_left = Quadtree.new(bottom_left_boundary, capacity)
	bottom_right = Quadtree.new(bottom_right_boundary, capacity)


## Find all nodes that are within a rectangular boundary
func query(range: Rectangle) -> Array[Node2D]:
	var nodes_in_range: Array[Node2D] = []
	
	if !boundary.intersects_rectangle(range):
		return nodes_in_range
	
	for node: Node2D in nodes:
		if range.has_point(node.global_position):
			nodes_in_range.append(node)
	
	if top_left == null:
		return nodes_in_range
	else:
		nodes_in_range.append_array(top_left.query(range))
		nodes_in_range.append_array(top_right.query(range))
		nodes_in_range.append_array(bottom_left.query(range))
		nodes_in_range.append_array(bottom_right.query(range))
	
	return nodes_in_range


## Find all points that are within a circular boundary
func query_radius(center: Vector2, radius: float) -> Array[Node2D]:
	var nodes_in_range: Array[Node2D] = query(Rectangle.new(center, Vector2(radius, radius)))
	
	for node: Node2D in nodes_in_range:
		if node.global_position.distance_to(center) > radius:
			nodes_in_range.erase(node)
			
	return nodes_in_range
	

## Returns the amount of nodes currently stored in the quadtree
func get_node_count() -> int:
	var count: int = 0
	
	count += nodes.size()
	
	if top_left == null:
		return count
	else:
		count += top_left.get_node_count()
		count += top_right.get_node_count()
		count += bottom_left.get_node_count()
		count += bottom_right.get_node_count()
	
	return count


func _draw() -> void:
	var rectangles: Array[Rectangle] = _get_rectangles()
	for rectangle: Quadtree.Rectangle in rectangles:
		draw_rect(Rect2(rectangle.center - rectangle.half_size, rectangle.half_size * 2), Color.BLUE, false)


## Returns the list of rectangles used as the boundaries for the quadtree
## This method is used to draw each quadrant of the quadtree
func _get_rectangles() -> Array[Rectangle]:
	var array: Array[Rectangle] = []
	array.append(boundary)
	
	if top_left != null:
		array.append_array(top_left._get_rectangles())
		array.append_array(top_right._get_rectangles())
		array.append_array(bottom_left._get_rectangles())
		array.append_array(bottom_right._get_rectangles())
	
	return array
