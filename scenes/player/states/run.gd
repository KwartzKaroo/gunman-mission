extends PlayerState


@onready var animations: AnimatedSprite2D = $"../../FlipNode/Animations"


func enter() -> void:
	animations.play("run" + player.arm_type)


func input_update(_event: InputEvent) -> String:
	if _event.is_action_pressed("jump"):
		return "Jump"
	return name


func process_update(_delta: float) -> String:
	player.update_arms("run")
	return name


func physics_update(_delta: float) -> String:
	if not player.is_running():
		return "Idle"
	return name
	
