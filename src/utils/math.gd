extends Node

# @brief Calculates the jump velocity
# This calculates the rate and direction of an actor jump action
# @return jump_velocity
func calculate_jump_velocity(height: float, time_to_peak: float) -> float:
	return 2.0 * height / time_to_peak

# @brief Calculates gravity affecting jumps
# This calculates the gravity to be used when an actor is jumping
# @return jump_gravity
func calculate_jump_gravity(height: float, time_to_peak: float) -> float:
	return 2.0 * height / pow(time_to_peak, 2)

# @brief Calculates gravity affecting falls
# This calculates the gravity to be used when an actor is falling
# @return fall_gravity
func calculate_fall_gravity(height: float, time_to_descent: float) -> float:
	return 2.0 * height / pow(time_to_descent, 2)
