extends Area3D
signal respawn_cue_ball

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("cue ball"):
		respawn_cue_ball.emit()
	else:
		body.queue_free()
