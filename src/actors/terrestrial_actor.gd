class_name TActor extends Actor

@export_group("Properties")
@export var jumpHeight: float = 4 ###< jump height (in meters)
@export var jumpTimeToPeak: float = 0.3 ###< jump time to peak
@export var jumpTimeToDescent: float = 0.3 ###< jump time to descent

@onready var jumpVelocity : float = (
	Math.cJumpVelocity(jumpHeight, jumpTimeToPeak)
) ###< jump velocity
@onready var jumpGravity : float = (
	Math.cJumpGravity(jumpHeight, jumpTimeToPeak)
) ###< gravity affecting actor when jumping
@onready var fallGravity : float = (
	Math.cFallGravity(jumpHeight, jumpTimeToDescent)
) ###< gravity affecting actor when falling

func isOnFloor() -> bool:
	return is_on_floor()

func getGravitationalForce() -> float:
	return jumpGravity if velocity.y > 0.0 else fallGravity

func applyGravitationalForce(delta: float) -> void:
	velocity.y -= getGravitationalForce() * delta

func applyRotation(delta: float) -> void:
	if Vector2(velocity.z, velocity.x).length() > 0:
		rotationDirection = Vector2(velocity.z, velocity.x).angle()
	rotation.y = lerp_angle(rotation.y, rotationDirection, delta * 10)

func isRequestingToJump() -> bool:
	push_warning(
		"Function isRequestingToJump of ", Format.quote(self.name),
		" has not been implemented. Returning false"
	)
	return false

func applyGroundVelocity(
	movementDirection: Vector3, 
	delta: float
) -> void:
	push_warning(
		"Function func processGroundVelocity of ", Format.quote(self.name),
		" has not been implemented."
	)

func jump() -> void:
	velocity.y = jumpVelocity
