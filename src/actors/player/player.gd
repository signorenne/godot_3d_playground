extends Actor



func _physics_process(delta: float):
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= get_gravity() * delta

	# Handle Jump.
	if Input.is_action_just_pressed("gameplay_action_jump") and is_on_floor():
		velocity.y = jump_velocity

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir = Input.get_vector("gameplay_movement_left", "gameplay_movement_right", "gameplay_movement_forward", "gameplay_movement_backwards")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * movement_speed * delta
		velocity.z = direction.z * movement_speed * delta
	else:
		velocity.x = move_toward(velocity.x, 0, movement_speed)
		velocity.z = move_toward(velocity.z, 0, movement_speed)

	move_and_slide()
