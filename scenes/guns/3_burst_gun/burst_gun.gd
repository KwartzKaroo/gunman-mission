extends Gun


const BURST_INTERVAL: float = 0.06
const BURST_AMOUNT: int = 4


func shoot(_direction: int) -> void:
	if Input.is_action_just_pressed("shoot") and cool_down == 0:
		start_cooldown()
		#Visuals.flash_screen()
		for i in BURST_AMOUNT:
			var offset: Vector2 = Vector2(0, randi_range(-1, 1))
			bullet_pool[pool_index].activate(muzzle_marker.global_position + offset, rotation, _direction)
			pool_index  = (pool_index + 1) % pool_size
			ammo -= 1
			await get_tree().create_timer(BURST_INTERVAL).timeout
