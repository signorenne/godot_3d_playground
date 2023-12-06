class_name StateMachine extends Node

@export_group("Properties")
@export var _startingState: State ###< starting state

var _sTable: Dictionary ###< states available for a transition
var _currentState: State ###< current state

func _ready():
	assert(_startingState)

# @brief Add state to _sTable dictionary
# Insert a state in the _sTable, making the state available to a transition.
# @param state to be added to _sTable
# @pre new_state != null
# @post states.is_empty() == false
# @see transition_to_state function
func addStateByName(state: State) -> void:
	assert(state)
	_sTable[state.name] = state

# @brief Transitioning to the new state by name
# Change to the new state by first calling any exit logic on the current state.
# @param name of the state to transitioning to
# @pre _currentState != null
# @pre new_state != null
# @post current_state == new_state
func transitToState(name: String) -> void:
	assert(_currentState)
	assert(name)
	var newState: State = _sTable.get(name)
	if not newState:
		push_error(
			"State machine ", Format.quote(self.name),
			" can't find state with name ", Format.quote(name), "."
		)
		return
	if newState == _currentState:
		push_warning(
			"State machine ", Format.quote(self.name),
			" is already in state", Format.quote(name), "."
		)
		return
	_currentState.exit()
	_currentState = newState
	_currentState.enter()

# @brief Pass through (_unhandled_input) function
# Pass through functions for the actor to call.
# @param event input to be handled
func unhandled_input(event: InputEvent) -> void:
	_currentState.unhandled_input(event)

# @brief Pass through (_process) function
# Pass through functions for the actor to call.
# @param delta amount of time elapsed during one frame
func process(delta: float) -> void:
	_currentState.process(delta)

# @brief Pass through (_process_physics) function
# Pass through functions for the actor to call.
# @param delta amount of time elapsed during one frame
func process_physics(delta: float) -> void:
	_currentState.process_physics(delta)
