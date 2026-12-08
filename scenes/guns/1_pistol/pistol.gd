extends Gun


func shoot(_direction: int) -> void:
	if Input.is_action_just_pressed("shoot"):
		var bullet: Bullet = bullet_pool[pool_index]
		bullet.activate(muzzle_marker.global_position, rotation, _direction)
		pool_index  = (pool_index + 1) % pool_size
