extends CharacterBody2D
class_name Player


# ==============================================================================
const SPEED: int = 120
const JUMP_FORCE: int = -270
const ARM_OFFSETS: Dictionary = {
	1: {
		"idle": [[5, -5], [4, -5], [4, -5], [5, -5]],
		"run": [[8, -3], [9, -3], [10, -3], [11, -3], [10, -3], [9, -3]], 
		"jump": [[9, -6], [7, -10], [5, -4], [5, -3]],
		"crouch": [[-11, -5], [-10, -2], [-9, 2]],
		"stand": [[-11, -5], [-10, -2], [-9, 2]],
		"walk": [[3, -5], [4, -6], [5, -6], [6, -5], [5, -6], [8, -6]]
	},
	2: {
		"idle": [[6, -2], [5, -2], [5, -2], [6, -2]], 
		"run": [[14, -1], [13, 0], [12, -1], [11, -2], [12, -1], [13, -1]],
		"jump": [[12, -5], [12, -9], [10, -3], [10, -1]],
		"crouch": [[6, -2], [7, 1], [8, 5]],
		"stand": [[6, -2], [7, 1], [8, 5]],
		"walk": [[8, -2], [7, -3], [6, -3], [6, -2], [6, -3], [7, -3]]
	}
}

# ==============================================================================
# State Machine
var states: Dictionary[String, PlayerState]
var current_state: PlayerState
var prev_state: PlayerState

# ==============================================================================
# Nodes
@onready var flip_node: Node2D = $FlipNode
@onready var animations: AnimatedSprite2D = $FlipNode/Animations
@onready var arms: AnimatedSprite2D = $FlipNode/Arms
@onready var default_gun: Gun = $FlipNode/Arms/Pistol


# ==============================================================================
# Attributes
var direction: int = 1
var jump_count: int = 0


# Guns
var equipped_gun: Gun
var _temp_gun: Gun
var has_second_gun: bool
var arm_type: String = "1"

# ==============================================================================
# Node functions
func _ready() -> void:
	setup_states()
	
	equipped_gun = $FlipNode/Arms/Pistol
	equipped_gun.disable_detection()
	has_second_gun = false


func _input(event: InputEvent) -> void:
	change_state(current_state.input_update(event))


func _process(delta: float) -> void:
	# State machine update
	change_state(current_state.process_update(delta))


func _physics_process(delta: float) -> void:
	# Apply gravity
	apply_gravity(delta)
	
	# Move and slide
	move_and_slide()
	
	# A few resets
	if is_on_floor():
		jump_count = 0
	
	# State machine update
	var state_name := current_state.physics_update(delta)
	change_state(state_name)


# ==============================================================================
# Custom functions
func setup_states() -> void:
	for child in $States.get_children():
		if child is PlayerState:
			child.player = self
			child.init()
			states[child.name.to_lower()] = child
			
			# Get the first state
			if not current_state:
				current_state = child
	
	# Enter the first state
	if current_state:
		current_state.enter()


func change_state(state_name: String) -> void:
	# State names are not case sensitive
	state_name = state_name.to_lower()
	
	if state_name not in states:
		return
	
	if states[state_name] == current_state:
		return

	# Exit the prev state
	current_state.exit()
	# Set previous state
	prev_state = current_state
	# Change into the new one
	current_state = states[state_name]
	# Enter the new state
	current_state.enter()


func apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta


func update_direction(input: int) -> void:
	if input == 0:
		return
	
	direction = input
	flip_node.scale.x = input
	

func is_running() -> bool:
	var input := int(Input.get_axis("left", "right"))
	update_direction(input)
	velocity.x = input * SPEED
	return input != 0


func stop() -> void:
	velocity.x = 0


func get_arm_index() -> int:
	var input := Input.get_axis("up", "down")
	if input < 0:
		return 3
	if input > 0:
		return 1
	return 2


func update_arms(state_name: String) -> void:
	var off = ARM_OFFSETS[equipped_gun.arm_type][state_name][animations.frame]
	arms.position.x = off[0]
	arms.position.y = off[1] - 17
	
	# Change guns
	if _temp_gun:
		pick_gun_up(state_name)
	if equipped_gun.ammo_depleted() or (Input.is_action_just_pressed("throw_gun") and equipped_gun != default_gun):
		throw_gun_away(state_name)
	
	# Arm index
	var arm_index := get_arm_index()
	arms.play(arm_type + "_" + str(arm_index))
	
	# Update gun as well
	equipped_gun.update(arm_index)
	equipped_gun.shoot(direction)


func pick_gun_up(state_name: String) -> void:
	# Hide equipped gun first
	equipped_gun.hide()
	
	# Equip the gun
	if equipped_gun != default_gun:
		equipped_gun.delete()
	
	flip_node.scale.x = 1
	_temp_gun.reparent(arms)
	_temp_gun.disable_detection()
	equipped_gun = _temp_gun
	_temp_gun = null
	flip_node.scale.x = direction
	
	# Animations and arms
	if equipped_gun.arm_type == 1:
		arms.z_index = -1
		equipped_gun.z_index = 1
		arm_type = "1"
	else:
		arms.z_index = 1
		equipped_gun.z_index = -1
		arm_type = "2"
	
	animations.play(state_name + arm_type)


func throw_gun_away(state_name: String) -> void:
	equipped_gun.delete()
	
	# Back to default
	equipped_gun = $FlipNode/Arms/Pistol
	equipped_gun.show()
	arm_type = "1"
	arms.z_index = -1
	equipped_gun.z_index = 1
	animations.play(state_name + arm_type)
	

# ==============================================================================
# Signal functions
func _on_hit_box_area_entered(area: Area2D) -> void:
	if area.get_parent() is Gun:
		_temp_gun = area.get_parent()
