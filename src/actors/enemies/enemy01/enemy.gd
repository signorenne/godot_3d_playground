extends CharacterBody3D

var movement_speed = 250

@export var _target: Node3D = null
@onready var _navigation_agent: NavigationAgent3D = $NA3D

func _ready() -> void:
	assert(_target)

func _physics_process(delta: float) -> void:
	_navigation_agent.set_target_position(_target.position)

	var current_agent_position: Vector3 = global_position
	var next_path_position: Vector3 = _navigation_agent.get_next_path_position()

	velocity = current_agent_position.direction_to(next_path_position) * movement_speed * delta
	move_and_slide()
