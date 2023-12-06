class_name PlayerSM extends StateMachine

# @brief State machine initialization
# Initialize the state machine by giving each child state a reference to the
# parameters and enter the defined starting_state.
# @param actor to control
# @param movement_function of how to handle the physics movement
# @pre starting_state != null
# @post current_state == starting_state
func init(player: Player) -> void:
	assert(player)
	for child in get_children():
		var state: PlayerState = child as PlayerState
		assert(state)
		state.player = player
		state.transitToState = Callable(self, "transitToState")
		addStateByName(state)
	
	# Initialize to the default state
	_currentState = _startingState
	_currentState.enter()
	print_debug(
		"State machine ", Format.quote(self.name),
		" initialized correctly by ", Format.quote(owner.name), "."
	)
