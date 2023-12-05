class_name Actor extends CharacterBody3D

#######################################
### Class variables

@export_group("Properties")
@export var movement_speed: float = 500
@export var movement_friction: float = 0.5
@export var jump_height: float = 4
@export var jump_time_to_peak: float = 0.3
@export var jump_time_to_descent: float = 0.3

@onready var jump_velocity : float = math.calculate_jump_velocity(
	jump_height, 
	jump_time_to_peak
)

@onready var jump_gravity : float = math.calculate_jump_gravity(
	jump_height,
	jump_time_to_peak
)

@onready var fall_gravity : float = math.calculate_fall_gravity(
	jump_height,
	jump_time_to_descent
)

var animation_player: AnimationPlayer = null
var rotation_direction: float

func handle_movement() -> void:
	push_warning(
		"Function handle_movement of ", format.quote(self.name),
		" has not been implemented."
	)
	return

# @brief 
func get_gravity() -> float:
	return jump_gravity if velocity.y > 0.0 else fall_gravity

# Return the desired direction of movement for the character
func get_movement_direction() -> Vector3:
	push_warning(
		"Function get_movement_direction of ", format.quote(self.name),
		" has not been implemented. Returning Vector3.ZERO"
	)
	return Vector3.ZERO

# Return a boolean indicating if the character wants to jump
func wants_to_jump() -> bool:
	push_warning(
		"Function wants_to_jump of ", format.quote(self.name),
		" has not been implemented. Returning false"
	)
	return false

func is_falling() -> bool:
	push_warning(
		"Function is_falling of ", format.quote(self.name),
		" has not been implemented. Returning false"
	)
	return false

func handle_ground_velocity(
	movement_direction: Vector3, 
	delta: float
) -> void:
	push_warning(
		"Function get_ground_velocity of ", format.quote(self.name),
		" has not been implemented."
	)
	return

func handle_gravity_velocity(
	delta: float
) -> void:
	push_warning(
		"Function get_vertical_velocity of ", format.quote(self.name),
		" has not been implemented."
	)
	return

func handle_rotation(delta: float) -> void:
	if Vector2(velocity.z, velocity.x).length() > 0:
		rotation_direction = Vector2(velocity.z, velocity.x).angle()
	rotation.y = lerp_angle(rotation.y, rotation_direction, delta * 10)
	return

func handle_jump_velocity() -> void:
	push_warning(
		"Function handle_jump_velocity of ", format.quote(self.name),
		" has not been implemented. Returning false"
	)
	return

func set_velocity_to_zero() -> void:
	velocity = Vector3.ZERO

func handle_effects() -> void:
	push_warning(
		"Function handle_effects of ", format.quote(self.name),
		" has not been implemented. Returning false"
	)
	return
