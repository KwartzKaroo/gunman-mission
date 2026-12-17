extends Gun


const PELLET_SIZE: int = 6
const SPREAD: int = 45
var angle: float


func initialize_pool() -> void:
	angle = float(SPREAD) / PELLET_SIZE
	
	for i in pool_size * PELLET_SIZE:
		var bullet: Bullet = bullet_scene.instantiate()
		bullet.init(int(damage / float(PELLET_SIZE)), speed, int(knockback / float(PELLET_SIZE)), friction)
		LevelManager.add_child(bullet)
		bullet_pool.append(bullet)


func shoot(_direction: int) -> void:
	if Input.is_action_just_pressed("shoot") and cool_down == 0:
		for i in PELLET_SIZE:
			bullet_pool[pool_index * PELLET_SIZE + i].activate(
				muzzle_marker.global_position, rotation + deg_to_rad(i * angle - SPREAD / 2.0), _direction)
		pool_index = (pool_index + 1) % pool_size
		ammo -= 1
		start_cooldown()
