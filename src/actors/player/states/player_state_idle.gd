class_name PlayerStateIdle extends State

# @brief Entering this state
# Function called when state_machine has left an old state, and is entering
# this one at the end of the transit_to function
# @see transit_to in state_machine.gd
func enter() -> void:
	super()
	actor.set_velocity_to_zero()

# @brief Exiting this state
# Function called when state_machine is leaving this state 
# to transit to a new one.
# @see transit_to in state_machine.gd
func exit() -> void:
	super()

# @brief Pass through function
# Pass through functions for the state_machine to call.
func unhandled_input(event: InputEvent) -> void:
	if actor.wants_to_jump() and actor.is_on_floor():
		transition_to_state.call("Jump")
	if actor.get_movement_direction():
		transition_to_state.call("Walk")

# @brief Pass through function
# Pass through functions for the state_machine to call.
func process(delta: float) -> void:
	return

# @brief Pass through function
# Pass through functions for the state_machine to call.
func process_physics(delta: float) -> void:
	actor.handle_gravity_velocity(delta)
	if not actor.is_on_floor():
		return transition_to_state.call("Fall")
		
	actor.handle_effects()
	
	actor.handle_movement()
	actor.handle_rotation(delta)
