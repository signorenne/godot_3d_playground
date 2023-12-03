class_name Actor extends CharacterBody3D

#######################################
### Class variables

@export_group("Properties")
@export var movement_speed: float = 500
@export var movement_friction: float = 0.5
@export var jump_height: float = 4
@export var jump_time_to_peak: float = 0.3
@export var jump_time_to_descent: float = 0.3

@onready var jump_velocity : float = calculate_jump_velocity(
	jump_height, 
	jump_time_to_peak
)

@onready var jump_gravity : float = calculate_jump_gravity(
	jump_height,
	jump_time_to_peak
)

@onready var fall_gravity : float = calculate_fall_gravity(
	jump_height,
	jump_time_to_descent
)

#######################################
### Engined defined functions

#######################################
### User defined functions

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

# @brief 
func get_gravity() -> float:
	return jump_gravity if velocity.y > 0.0 else fall_gravity
