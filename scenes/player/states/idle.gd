extends PlayerState


@onready var animations: AnimatedSprite2D = $"../../FlipNode/Animations"


func enter() -> void:
	animations.play("idle" + player.arm_type)


func input_update(_event: InputEvent) -> String:
	if _event.is_action_pressed("crouch"):
		return "Crouch"
	
	if _event.is_action_pressed("jump"):
		return "Jump"
	
	return name


func process_update(_delta: float) -> String:
	player.update_arms("idle")
	return name


func physics_update(_delta: float) -> String:
	if player.is_running():
		return "Run"
	
	return name
