class_name PlayerStateIdle extends PlayerState

func enter(manager: StateManager) -> void:
	notifyChangeOfStatus("Idle")

func processInput(manager: StateManager, event: InputEvent) -> void:
	if _player.isRequestingToJump() and _player.isOnFloor():
		manager.transitTo(PlayerStateJump.new(_player))
	if _player.getMovementDirection() != Vector3.ZERO:
		manager.transitTo(PlayerStateWalk.new(_player))

func processPhysics(manager: StateManager, delta: float) -> void:
	_player.applyGravitationalForce(delta)
	_player.move()
	_player.applyRotation(delta)
	_player.applyEffects()
	
	if not _player.isOnFloor():
		manager.transitTo(PlayerStateFall.new(_player))
