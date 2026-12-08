extends Node2D
class_name Gun


# ==============================================================================
# Constants
const ROTATIONS: Dictionary[int, int] = {
	1: 90,
	2: 0,
	3: -90
}


# ==============================================================================
# Nodes
@export var sprite: Sprite2D
@export var detection_area: Area2D
@export var muzzle_marker: Marker2D


# ==============================================================================
# Attributes
@export_group("Attributes")
@export_range(1, 10, 1, "or_greater", "suffix:dp") var damage: int = 1
@export_range(60, 600, 10, "or_greater", "suffix:px/s") var speed: int = 60
@export_range(0, 1000, 10) var fire_rate: int = 500
@export_range(1, 100, 1, "or_greater") var ammo: int = 10
@export_range(0, 600, 10, "or_greater") var knockback: int = 0
@export_range(1, 10, 0.1, "or_greater") var friction: float = 10

@export_group("Offsets")
@export var gun_offsets: GunOffset

@export_group("Bullet Pool")
@export var bullet_scene: PackedScene
@export_range(1, 20, 1, "or_greater") var pool_size: int = 10
var bullet_pool: Array[Bullet]
var pool_index: int = 0

# ==============================================================================
# Node methods
func _ready() -> void:
	initialize_pool()


# ==============================================================================
# Methods
func initialize_pool() -> void:
	for i in pool_size:
		var bullet: Bullet = bullet_scene.instantiate()
		bullet.init(damage, speed, knockback, friction)
		Visuals.add_child(bullet)
		bullet_pool.append(bullet)


func update(arm_index: int) -> void:
	# Rotate the gun
	rotation_degrees = ROTATIONS[arm_index]
	
	# Update the position on the hand
	position = gun_offsets.get_offset(arm_index)


func shoot(_direction: int) -> void:
	pass


func disable_detection() -> void:
	detection_area.set_deferred("monitorable", false)
	detection_area.set_deferred("monitoring", false)
	detection_area.hide()
