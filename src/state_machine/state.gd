class_name State extends Node

var actor: Actor

var transition_to_state: Callable

# @brief Entering this state
# Function called when state_machine has left an old state, and is entering
# this one at the end of the transit_to function
# @see transit_to in state_machine.gd
func enter() -> void:
	print_debug("Entering state ", format.quote(self.name))

# @brief Exiting this state
# Function called when state_machine is leaving this state 
# to transit to a new one.
# @see transit_to in state_machine.gd
func exit() -> void:
	print_debug("Exiting state ", format.quote(self.name))

# @brief Pass through function
# Pass through functions for the state_machine to call.
# @param event input to be handled
func unhandled_input(event: InputEvent) -> void:
	return

# @brief Pass through function
# Pass through functions for the state_machine to call.
# @param delta amount of time elapsed during one frame
func process(delta: float) -> void:
	return

# @brief Pass through function
# Pass through functions for the state_machine to call.
# @param delta amount of time elapsed during one frame
func process_physics(delta: float) -> void:
	return
