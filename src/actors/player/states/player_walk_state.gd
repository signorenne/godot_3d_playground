class_name PlayerStateWalk extends PlayerState

# @brief Entering this state
# Function called when state_machine has left an old state, and is entering
# this one at the end of the transit_to function
# @see transit_to in state_machine.gd
func enter() -> void:
	super()

# @brief Exiting this state
# Function called when state_machine is leaving this state 
# to transit to a new one.
# @see transit_to in state_machine.gd
func exit() -> void:
	super()

# @brief Pass through function
# Pass through functions for the state_machine to call.
func unhandled_input(event: InputEvent) -> void:
	return

# @brief Pass through function
# Pass through functions for the state_machine to call.
func process(delta: float) -> void:
	return

# @brief Pass through function
# Pass through functions for the state_machine to call.
func process_physics(delta: float) -> void:
	
	player.applyGravitationalForce(delta)
	
	if not player.is_on_floor():
		player.timersManager.get_timer_by_name("JumpCoyote").start()
		transitToState.call("Fall")
	
	if player.isRequestingToJump() and player.is_on_floor():
		transitToState.call("Jump")
		
	var direction: Vector3 = player.getMovementDirection()
	
	if direction == Vector3.ZERO:
		transitToState.call("Idle")
	
	player.applyGroundVelocity(direction, delta)
	
	player.applyEffects()
	
	player.move()
	
	player.applyRotation(delta)
