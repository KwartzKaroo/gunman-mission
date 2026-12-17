extends Node2D

# ==============================================================================
# Attributes
@export_file(".tscn") var stages: Array[String]
var current_stage: Node2D
var idx: int = 0
var player: Player

# ==============================================================================
# Methods
func _ready() -> void:
	# Connect signals
	LevelManager.stage_completed.connect(_on_stage_completed)
	
	# Find player within the child
	for child in get_children():
		if child is Player:
			player = child
			break
	
	# If the player has not been added to the level
	if not player:
		player = preload("res://scenes/player/player.tscn").instantiate()
		add_child(player)
	
	# Load first stage
	load_stage()


func load_stage() -> void:
	# Clear the current stage
	if current_stage:
		current_stage.queue_free()
	
	# Load in the new stage
	current_stage = load(stages[idx]).instantiate()
	
	# Set the attributes
	await get_tree().process_frame
	current_stage.player = player
	add_child(current_stage)


func _on_stage_completed() -> void:
	idx += 1
	
	# All levels have been passed
	if idx >= len(stages):
		print("Level completed")
		LevelManager.level_completed.emit()
		return
	
	# Play some sort of fade animation here before loading the next level
	load_stage()
