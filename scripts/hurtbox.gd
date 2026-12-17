class_name HurtBox extends Area2D


@export var damage: int
@export var knockback: Vector2
@export var friction: Vector2


# ==============================================================================
# Methods
func _ready() -> void:
	disable()


func enable(duration: float = -1) -> void:
	await get_tree().process_frame
	monitorable = true
	monitoring = true
	visible = true
	
	if duration > 0:
		await get_tree().create_timer(duration).timeout
		disable()


func disable() -> void:
	await get_tree().process_frame
	monitorable = false
	monitoring = false
	visible = false


func _on_area_entered(area: Area2D) -> void:
	if area is HitBox:
		area.take_damage(damage, knockback, friction)
