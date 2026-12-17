extends Node2D


@export_file(".tscn") var levels: Array[String]
var current_level: Node2D
var idx: int = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	LevelManager.level_completed.connect(_on_level_completed)


func load_stage() -> void:
	# Clear the current level
	if current_level:
		current_level.queue_free()

	# Load in the new level
	current_level = load(levels[idx]).instantiate()

	# Add to scene tree
	await get_tree().process_frame
	add_child(current_level)


func _on_level_completed() -> void:
	idx += 1

	# All levels have been passed
	if idx >= len(levels):
		print("All missions completed")
		return

	# Play some sort of fade animation here before loading the next level
	load_stage()
