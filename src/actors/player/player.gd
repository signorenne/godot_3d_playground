class_name Player extends TActor

@export_group("Properties")
@export var movement_state_machine: PlayerSM
@export var timersManager: TimersManager = null ###< timers manager
@export var viewPoint: Node3D = null ###< player view point

func _ready() -> void:
	assert(timersManager)
	assert(movement_state_machine)
	assert(viewPoint)
	initAnimationPlayer()
	movement_state_machine.init(self)

func _unhandled_input(event: InputEvent) -> void:
	movement_state_machine.unhandled_input(event)

func _physics_process(delta: float) -> void:
	movement_state_machine.process_physics(delta)

func _process(delta: float) -> void:
	movement_state_machine.process(delta)

###############################################################################

# @brief Move the actor
# Actor movement function
func move() -> void:
	move_and_slide()

# @brief Retrieves actor movement direction
func getMovementDirection() -> Vector3:
	var input_dir_2d: Vector2 = Input.get_vector(
		"gameplay_movement_left", 
		"gameplay_movement_right", 
		"gameplay_movement_forward", 
		"gameplay_movement_backwards"
	)
	var input_dir_3d: Vector3 = Vector3(input_dir_2d.x, 0, input_dir_2d.y)
	return input_dir_3d.rotated(Vector3.UP, viewPoint.rotation.y).normalized()

func isRequestingToJump() -> bool:
	return Input.is_action_just_pressed("gameplay_action_jump")

func applyEffects() -> void:
	if is_on_floor():
		if abs(velocity.x) > 1 or abs(velocity.z) > 1:
			animationPlayer.play("walk", 0.5)
			#particles_trail.emitting = true
			#sound_footsteps.stream_paused = false
		else:
			animationPlayer.play("idle", 0.5)
	else:
		animationPlayer.play("jump", 0.5)

func applyGroundVelocity(
	movementDirection: Vector3, 
	delta: float
) -> void:
	if movementDirection:
		velocity.x = movementDirection.x * movementSpeed * delta
		velocity.z = movementDirection.z * movementSpeed * delta
	else:
		velocity.x = move_toward(velocity.x, 0, movementSpeed)
		velocity.z = move_toward(velocity.z, 0, movementSpeed)
