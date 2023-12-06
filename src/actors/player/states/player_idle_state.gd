class_name PlayerStateIdle extends PlayerState

# @brief Entering this state
# Function called when state_machine has left an old state, and is entering
# this one at the end of the transit_to function
# @see transit_to in state_machine.gd
func enter() -> void:
	super()
	player.resetVelocity()

# @brief Exiting this state
# Function called when state_machine is leaving this state 
# to transit to a new one.
# @see transit_to in state_machine.gd
func exit() -> void:
	super()

# @brief Pass through function
# Pass through functions for the state_machine to call.
func unhandled_input(event: InputEvent) -> void:
	if player.isRequestingToJump() and player.is_on_floor():
		transitToState.call("Jump")
	if player.getMovementDirection():
		transitToState.call("Walk")

# @brief Pass through function
# Pass through functions for the state_machine to call.
func process(delta: float) -> void:
	return

# @brief Pass through function
# Pass through functions for the state_machine to call.
func process_physics(delta: float) -> void:
	player.applyGravitationalForce(delta)
	
	if not player.is_on_floor():
		return transitToState.call("Fall")

	player.applyEffects()
	
	player.move()
	
	player.applyRotation(delta)
