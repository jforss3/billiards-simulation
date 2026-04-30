extends "res://balls/ball.gd"
var _spawn_position: Vector3 = Vector3(0, .103, -.811)
var _should_respawn: bool = false
var _should_place: bool = false
var speed: float = .1

func _integrate_forces(state: PhysicsDirectBodyState3D) -> void:
	if state.linear_velocity.length() < 0.1:
		stopped.emit()
		state.linear_velocity = Vector3.ZERO
	if _should_respawn:
		var new_transform = state.transform
		new_transform.origin = _spawn_position
		state.linear_velocity = Vector3.ZERO
		state.angular_velocity = Vector3.ZERO
		_should_respawn = false
		_should_place = true
	if _should_place:
		var dir: Vector2 = Input.get_vector("forward", "back", "right", "left")
		state.linear_velocity = Vector3(dir.x * speed, 0, dir.y * speed)

func disable_placement() -> void:
	_should_place = false

func respawn(spawn_position: Vector3) -> void:
	_spawn_position = spawn_position
	_should_respawn = true
