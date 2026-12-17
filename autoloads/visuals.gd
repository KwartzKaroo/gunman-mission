extends CanvasLayer


# ==============================================================================
# Variables
@onready var screen_flash: PointLight2D = $ScreenFlash


# ==============================================================================
# Methods
func flash_screen(duration: float = 0.1) -> void:
	screen_flash.enabled = true
	await get_tree().create_timer(duration).timeout
	screen_flash.enabled = false
