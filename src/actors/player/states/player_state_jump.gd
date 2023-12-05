class_name PlayerStateJump extends State

# @brief Entering this state
# Function called when state_machine has left an old state, and is entering
# this one at the end of the transit_to function
# @see transit_to in state_machine.gd
func enter() -> void:
	super()
	actor.handle_jump_velocity()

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
	actor.handle_gravity_velocity(delta)
	
	if actor.is_falling():
		return transition_to_state.call("Fall")
	
	var move: Vector3 = actor.get_movement_direction()
	actor.handle_ground_velocity(move, delta)
	
	actor.handle_effects()
	actor.handle_movement()
	actor.handle_rotation(delta)
	#if actor.is_on_floor():
		#if move == Vector3.ZERO:
			#transition_to_state.call("idle")
		#else:
			#transition_to_state.call("walk")
