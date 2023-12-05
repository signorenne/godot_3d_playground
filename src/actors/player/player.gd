class_name Player extends Actor

@export_group("State Machine")
@export var movement_state_machine: StateMachine

func _ready() -> void:
	assert(movement_state_machine)
	animation_player = $Character/AnimationPlayer
	movement_state_machine.init(self)

func _unhandled_input(event: InputEvent) -> void:
	movement_state_machine.unhandled_input(event)

func _physics_process(delta: float) -> void:
	movement_state_machine.process_physics(delta)

func _process(delta: float) -> void:
	movement_state_machine.process(delta)

###############################################################################

func handle_movement() -> void:
	move_and_slide()

# Return the desired direction of movement for the character
func get_movement_direction() -> Vector3:
	var input_dir: Vector2 = Input.get_vector(
		"gameplay_movement_left", 
		"gameplay_movement_right", 
		"gameplay_movement_forward", 
		"gameplay_movement_backwards"
	)
	return Vector3(input_dir.x, 0, input_dir.y)

# Return a boolean indicating if the character wants to jump
func wants_to_jump() -> bool:
	return Input.is_action_just_pressed("gameplay_action_jump")
	
func is_falling() -> bool:
	return velocity.y < 0

func handle_ground_velocity(
	movement_direction: Vector3, 
	delta: float
) -> void:
	if movement_direction:
		velocity.x = movement_direction.x * movement_speed * delta
		velocity.z = movement_direction.z * movement_speed * delta
	else:
		velocity.x = move_toward(velocity.x, 0, movement_speed)
		velocity.z = move_toward(velocity.z, 0, movement_speed)

func handle_gravity_velocity(
	delta: float
) -> void:
	velocity.y -= get_gravity() * delta

func handle_jump_velocity() -> void:
	velocity.y = jump_velocity

func handle_effects() -> void:
	if is_on_floor():
		if abs(velocity.x) > 1 or abs(velocity.z) > 1:
			animation_player.play("walk", 0.5)
			#particles_trail.emitting = true
			#sound_footsteps.stream_paused = false
		else:
			animation_player.play("idle", 0.5)
	else:
		animation_player.play("jump", 0.5)
