class_name Camera extends Camera2D


# ==============================================================================
# Attributes
@onready var left_wall: CollisionShape2D = $Wall/Left
@onready var right_wall: CollisionShape2D = $Wall/Right

var drag_box: DragBox = DragBox.new()
var limit_change_weight: float = 3

# ==============================================================================
# Methods
func update(entity_pos: Vector2, delta: float) -> void:
	# Update drag box limits
	drag_box.update(delta, limit_change_weight)
	
	# Drag limits
	if entity_pos.x < position.x + drag_box.left:
		position.x = entity_pos.x - drag_box.left
	
	if entity_pos.x > position.x + drag_box.right:
		position.x = entity_pos.x - drag_box.right

	if entity_pos.y < position.y + drag_box.top:
		position.y = entity_pos.y - drag_box.top

	if entity_pos.y > position.y + drag_box.bottom:
		position.y = entity_pos.y - drag_box.bottom


func disable_left_wall() -> void:
	left_wall.set_deferred("disabled", true)


func disable_right_wall() -> void:
	right_wall.set_deferred("disabled", true)


func enable_left_wall() -> void:
	left_wall.set_deferred("disabled", false)


func enable_right_wall() -> void:
	right_wall.set_deferred("disabled", false)


# ==============================================================================
# Classes
class DragBox:
	var left: int = 0
	var right: int = 288
	var top: int = 0
	var bottom: int = 320
	
	var new_left: int = 128
	var new_right: int = 40
	var new_top: int = 0
	var new_bottom: int = 320
	
	func change_limits(_left: int, _right: int, _top: int, _bottom: int) -> void:
		new_left =  _left
		new_right = _right
		new_top = _top
		new_bottom = _bottom
	
	func update(delta: float, weight: float) -> void:
		left = lerp(left, new_left, delta * weight)
		right = lerp(right, new_right, delta * weight)
		top = lerp(top, new_top, delta * weight)
		bottom = lerp(bottom, new_bottom, delta * weight)
