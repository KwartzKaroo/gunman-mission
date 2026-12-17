extends AnimatedSprite2D

# ==============================================================================
@onready var hurt_box: HurtBox = $HurtBox
@onready var timer: Timer = $Timer

@export_range(1, 10, 1, "or_greater", "suffix:times") var duration: int = 1
@export_range(0, 10, 0.1, "or_greater", "suffix:seconds") var delay: float = 1
var counter: int = 0


# ==============================================================================
# Node methods
func _ready() -> void:
	# Connect signals
	frame_changed.connect(_on_frame_changed)
	animation_finished.connect(_on_animation_finished)
	timer.timeout.connect(_on_timeout)
	
	timer.wait_time = delay
	play("start")


# ==============================================================================
# Signal methods
func _on_animation_finished() -> void:
	if animation == "start":
		play("cycle")
	elif animation == "cycle":
		counter += 1
		if counter >= duration:
			counter = 0
			play("end")
		else:
			play("cycle")
	elif animation == "end":
		timer.start()


func _on_frame_changed() -> void:
	if animation == "start" and frame == 5:
		hurt_box.enable(-1)
	if animation == "end" and frame == 5:
		hurt_box.disable()


func _on_timeout() -> void:
	play("start")
