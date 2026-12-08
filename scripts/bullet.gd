@tool
class_name Bullet extends Area2D


# ==============================================================================
# Nodes
@export var on_screen_notifier: VisibleOnScreenNotifier2D

@export_group("Attributes")
@export_range(1, 10, 1, "or_greater", "suffix:dp") var damage: int = 1
@export_range(60, 600, 10, "or_greater", "suffix: px/s") var speed: int = 60
@export_range(0, 600, 10, "or_greater", "suffix: px/s") var knockback: int = 0
@export_range(0, 10, 0.1, "or_greater", "suffix:px/s") var friction: float = 10

# ==============================================================================
# 
var velocity: Vector2
var is_active: bool


func init(_damage: int, _speed: int, _knockback: int, _friction: float) -> void:
	damage = _damage
	speed = _speed
	knockback = _knockback
	friction = _friction


# ==============================================================================
# Node methods
func _ready() -> void:
	if Engine.is_editor_hint():
		return
		
	# Make sure the nodes exists
	for child in get_children():
		if child is VisibleOnScreenNotifier2D:
			on_screen_notifier = child
	
	# Connect signals
	area_entered.connect(_on_area_entered)
	body_entered.connect(_on_body_entered)
	on_screen_notifier.screen_exited.connect(_on_screen_exited)
	
	# Deactivate the bullet upon ready
	deactivate()


func _physics_process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
	
	# Update the bullet's position
	position += velocity * delta


func _get_configuration_warnings() -> PackedStringArray:
	var warnings: PackedStringArray = []
	
	var has_sprite: bool = false
	for child in get_children():
		if child is Sprite2D or child is AnimatedSprite2D:
			has_sprite = true
			break
			
	if not has_sprite:
		warnings.append("Sprite2D or AnimatedSprite2D is needed!")
	
	return warnings


# ==============================================================================
# More methods
func activate(spawn_position: Vector2, spawn_rotation: float, direction: int) -> void:
	is_active = true
	set_physics_process(true)
	show()
	
	position = spawn_position
	rotation = spawn_rotation
	velocity = Vector2.from_angle(rotation).normalized() * speed
	velocity.x *= direction
	
	set_deferred("monitorable", true)
	set_deferred("monitoring", true)


func deactivate() -> void:
	is_active = false
	set_physics_process(false)
	hide()
	
	set_deferred("monitorable", false)
	set_deferred("monitoring", false)


# ==============================================================================
# Signals
func _on_area_entered(_area: Area2D) -> void:
	pass


func _on_body_entered(_body: Node2D) -> void:
	pass


func _on_screen_exited() -> void:
	deactivate()
