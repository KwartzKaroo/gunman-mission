@tool

extends Bullet


@onready var smoke_trail: CPUParticles2D = $SmokeTrail


func activate(spawn_position: Vector2, spawn_rotation: float, entity_direction: int) -> void:
	is_active = true
	set_physics_process(true)
	show()

	global_position = spawn_position
	rotation = spawn_rotation
	direction = Vector2.from_angle(rotation).normalized()
	direction.x *= entity_direction
	if rotation == 0:
		scale.x = entity_direction
	else:
		scale.x = 1
	
	smoke_trail.restart(true)
	
	set_deferred("monitorable", true)
	set_deferred("monitoring", true)


func _on_area_entered(area: Area2D) -> void:
	if area is HitBox:
		area.take_damage(damage, direction * knockback, direction * friction)


func _on_body_entered(_body: Node2D) -> void:
	deactivate()
