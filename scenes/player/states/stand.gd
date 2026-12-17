extends PlayerState


@onready var normal_collision_shape: CollisionShape2D = $"../../NormalCollisionShape"
@onready var crouch_collision_shape: CollisionShape2D = $"../../CrouchCollisionShape"
@onready var animations: AnimatedSprite2D = $"../../FlipNode/Animations"


func enter() -> void:
	animations.play_backwards("crouch" + player.arm_type)
	await animations.animation_finished
	player.change_state("Idle")


func exit() -> void:
	await get_tree().process_frame
	normal_collision_shape.disabled = false
	crouch_collision_shape.disabled = true


func process_update(_delta: float) -> String:
	player.update_arms("crouch")
	return name
