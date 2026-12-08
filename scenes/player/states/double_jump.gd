extends PlayerState


@onready var animations: AnimatedSprite2D = $"../../FlipNode/Animations"
@onready var arms: AnimatedSprite2D = $"../../FlipNode/Arms"


func enter() -> void:
	player.jump_count = 2
	player.velocity.y = player.JUMP_FORCE * 0.8
	animations.play("double_jump")
	animations.animation_finished.connect(_on_animation_finished)
	arms.hide()


func exit() -> void:
	animations.animation_finished.disconnect(_on_animation_finished)
	arms.show()


func physics_update(_delta: float) -> String:
	player.is_running()
	
	if player.is_on_floor():
		if player.is_running():
			return "Run"
		return "Idle"
	
	return name


func _on_animation_finished() -> void:
	player.change_state("Jump")