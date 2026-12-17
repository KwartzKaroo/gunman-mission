class_name HitBox extends Area2D


# ==============================================================================
# Signals
signal took_damage
signal health_depleted
signal health_increased


# ==============================================================================
# Attributes
@export_range(1, 30, 1, "or_greater") var initial_health: int
var current_health: float
var knockback: Vector2
var friction: Vector2


# ==============================================================================
# Methods
func take_damage(_damage: float, _knockback: Vector2, _friction: Vector2) -> void:
	if current_health > 0:
		current_health -= _damage
		knockback = _knockback
		friction = _friction
		
		if current_health > 0:
			took_damage.emit()
		else:
			current_health = 0
			health_depleted.emit()


func add_health(amount: float) -> void:
	current_health += amount
	health_increased.emit()


func update_knockback(delta: float) -> void:
	knockback.x = lerpf(knockback.x, 0, friction.x * delta)
	knockback.y = lerpf(knockback.y, 0, friction.y * delta)


func _physics_process(delta: float) -> void:
	update_knockback(delta)
