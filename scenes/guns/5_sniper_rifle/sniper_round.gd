@tool
extends Bullet


const PENETRATION_LIMIT: int = 3
var penetration_count: int = 0


# ==============================================================================
# Signals
func _on_area_entered(area: Area2D) -> void:
	if area is HitBox:
		area.take_damage(damage, direction * knockback, direction * friction)
		
		penetration_count += 1
		if penetration_count > PENETRATION_LIMIT:
			deactivate()


func _on_body_entered(_body: Node2D) -> void:
	penetration_count += 2
	if penetration_count > PENETRATION_LIMIT:
		deactivate()
