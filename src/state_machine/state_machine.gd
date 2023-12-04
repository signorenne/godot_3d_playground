class_name StateMachine extends Node

@export_group("Properties")
@export var starting_state: State

var states: Dictionary 
var current_state: State

func insert_state(key: String, value: State) -> void:
	states[key] = value

# @brief State machine initialization
# Initialize the state machine by giving each child state a reference to the
# parameters and enter the defined starting_state.
# @param actor to control
# @param movement_function of how to handle the physics movement
# @pre starting_state != null
# @post current_state == starting_state
func init(actor: Actor) -> void:
	assert(actor)
	assert(starting_state)

	for child in get_children():
		var state: State = child as State
		assert(state)
		state.actor = actor
		state.transition_to_state = Callable(self, "transition_to_state")
		insert_state(child.name, state)
	
	# Initialize to the default state
	current_state = starting_state
	current_state.enter()
	print_debug(
		"State machine ", format.quote(self.name),
		" initialized correctly by ", format.quote(owner.name), "."
	)

# @brief Transitioning to the new state
# Change to the new state by first calling any exit logic on the current state.
# @param key of the state to transitioning to
# @pre new_state != null
# @post current_state == new_state
func transition_to_state(key: String) -> void:
	assert(key)
	var new_state: State = states.get(key)
	if not new_state:
		push_error(
			"State machine ", format.quote(self.name),
			" can't find state with name ", format.quote(key), "."
		)
		return
	if new_state == current_state:
		push_warning(
			"State machine ", format.quote(self.name),
			" is already in state", format.quote(key), "."
		)
		return
	current_state.exit()
	current_state = new_state
	current_state.enter()

# @brief Pass through (_unhandled_input) function
# Pass through functions for the actor to call.
# @param event input to be handled
func unhandled_input(event: InputEvent) -> void:
	current_state.unhandled_input(event)

# @brief Pass through (_process) function
# Pass through functions for the actor to call.
# @param delta amount of time elapsed during one frame
func process(delta: float) -> void:
	current_state.process(delta)

# @brief Pass through (_process_physics) function
# Pass through functions for the actor to call.
# @param delta amount of time elapsed during one frame
func process_physics(delta: float) -> void:
	current_state.process_physics(delta)
