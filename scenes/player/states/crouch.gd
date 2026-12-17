extends PlayerState


@onready var normal_collision_shape: CollisionShape2D = $"../../NormalCollisionShape"
@onready var crouch_collision_shape: CollisionShape2D = $"../../CrouchCollisionShape"
@onready var animations: AnimatedSprite2D = $"../../FlipNode/Animations"


func enter() -> void:
	animations.play("crouch" + player.arm_type)
	normal_collision_shape.disabled = true
	crouch_collision_shape.disabled = false


func input_update(_event: InputEvent) -> String:
	if _event.is_action_released("crouch"):
		return "Stand"
	return name


func process_update(_delta: float) -> String:
	player.update_arms("crouch")
	return name
