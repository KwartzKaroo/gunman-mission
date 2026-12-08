class_name GunOffset extends Resource


@export var offset_1: Vector2
@export var offset_2: Vector2
@export var offset_3: Vector2


func get_offset(arm_index: int) -> Vector2:
	if arm_index == 1:
		return offset_1
	if arm_index == 2:
		return offset_2
	if arm_index == 3:
		return offset_3
	return Vector2(0, 0)
