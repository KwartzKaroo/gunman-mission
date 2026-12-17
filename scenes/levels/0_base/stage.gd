extends Node2D


# ==============================================================================
# Required nodes
@export var camera: Camera2D
@export var start_position: Marker2D
@export var exit_area: Area2D

# Initialized in the level
var player: Player

# ==============================================================================
# Node methods
func _ready() -> void:
	# Connect signals
	exit_area.body_entered.connect(_on_exit_area_body_entered)
	
	# Initialize a player if you are running a stage scene directly (for testing purposes)
	if not player:
		player = preload("res://scenes/player/player.tscn").instantiate()
		add_child(player)
	
	# Place the player on the starting position
	player.global_position = start_position.global_position


func _process(delta: float) -> void:
	camera.update(player.global_position, delta)


func _on_exit_area_body_entered(_body: Node2D) -> void:
	LevelManager.stage_completed.emit()
