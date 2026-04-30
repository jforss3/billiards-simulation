extends RigidBody3D

signal stopped

func _integrate_forces(state: PhysicsDirectBodyState3D) -> void:
	if state.linear_velocity.length() < 0.1:
		stopped.emit()
		state.linear_velocity = Vector3.ZERO
	# remove balls that are out of bounds
	if (position.y < -20 or 
	-3 > position.x or 3 < position.x or 
	-5 > position.z or 5 < position.z):
		queue_free()
