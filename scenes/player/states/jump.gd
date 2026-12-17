extends PlayerState


@onready var animations: AnimatedSprite2D = $"../../FlipNode/Animations"


func enter() -> void:
	animations.play("jump" + player.arm_type)
	if player.jump_count == 0:
		player.jump_count = 1
		player.velocity.y = player.JUMP_FORCE
	else:
		animations.frame = 3


func input_update(_event: InputEvent) -> String:
	if _event.is_action_pressed("jump"):
		return "DoubleJump"
	return name


func process_update(_delta: float) -> String:
	player.update_arms("jump")
	return name


func physics_update(_delta: float) -> String:
	player.is_running()
	
	if player.is_on_floor():
		if player.is_running():
			return "Run"
		return "Idle" 

	return name
