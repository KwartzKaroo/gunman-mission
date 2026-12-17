@tool
class_name Bullet extends Area2D


# ==============================================================================
@export var on_screen_notifier: VisibleOnScreenNotifier2D
@export var impact_marker: Marker2D
@export_group("Attributes")
@export_range(1, 10, 1, "or_greater", "suffix:dp") var damage: int = 1
@export_range(60, 600, 10, "or_greater", "suffix: px/s") var speed: int = 60
@export_range(0, 600, 10, "or_greater", "suffix: px/s") var knockback: int = 0
@export_range(0, 10, 0.1, "or_greater", "suffix:px/s") var friction: float = 10

# ==============================================================================
var direction: Vector2
var is_active: bool
var queued_for_deletion: bool = false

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
	position += direction * speed * delta


func _get_configuration_warnings() -> PackedStringArray:
	var warnings: PackedStringArray = []
	
	var has_sprite: bool = false
	var has_visible: bool = false
	
	for child in get_children():
		if child is Sprite2D or child is AnimatedSprite2D:
			has_sprite = true
		if child is VisibleOnScreenNotifier2D:
			has_visible = true
			
	if not has_sprite:
		warnings.append("Sprite2D or AnimatedSprite2D is needed!")
	if not has_visible:
		warnings.append("VisibleOnScreenNotifier2D is needed!")
	
	return warnings


# ==============================================================================
# Custom methods
func init(_damage: int, _speed: int, _knockback: int, _friction: float) -> void:
	damage = _damage
	speed = _speed
	knockback = _knockback
	friction = _friction


func activate(spawn_position: Vector2, spawn_rotation: float, entity_direction: int) -> void:
	is_active = true
	set_physics_process(true)
	show()
	
	global_position = spawn_position
	rotation = spawn_rotation
	direction = Vector2.from_angle(rotation).normalized()
	direction.x *= entity_direction
	if rotation == 0:
		scale.x = entity_direction
	else:
		scale.x = 1
	
	set_deferred("monitorable", true)
	set_deferred("monitoring", true)


func deactivate() -> void:
	if queued_for_deletion:
		queue_free()
		return
	
	is_active = false
	set_physics_process(false)
	hide()
	
	set_deferred("monitorable", false)
	set_deferred("monitoring", false)

# ==============================================================================
# Signals
func _on_area_entered(area: Area2D) -> void:
	if area is HitBox:
		area.take_damage(damage, direction * knockback, direction * friction)


func _on_body_entered(_body: Node2D) -> void:
	deactivate()


func _on_screen_exited() -> void:
	deactivate()
