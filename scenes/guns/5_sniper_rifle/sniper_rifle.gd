extends Gun


func shoot(_direction: int) -> void:
	if Input.is_action_just_pressed("shoot") and cool_down == 0:
		bullet_pool[pool_index].activate(muzzle_marker.global_position, rotation, _direction)
		pool_index = (pool_index + 1) % pool_size
		cool_down = 1
