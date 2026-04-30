extends Node3D

enum {AIM, PLACE_CUE, FIRE, MOVE_BALLS}
var state = AIM

#func _ready() -> void:
	#

func change_state(new_state) -> void:
	state = new_state
	match state:
		AIM:
			pass
		PLACE_CUE:
			pass
		FIRE:
			$cue_ball.disable_placement()
		MOVE_BALLS:
			pass

# respawn cue balls
func _on_hole_1_respawn_cue_ball() -> void:
	$cue_ball.respawn($cue_spawn_point.position)
	change_state(PLACE_CUE)

func _on_hole_2_respawn_cue_ball() -> void:
	$cue_ball.respawn($cue_spawn_point.position)
	change_state(PLACE_CUE)

func _on_hole_3_respawn_cue_ball() -> void:
	$cue_ball.respawn($cue_spawn_point.position)
	change_state(PLACE_CUE)

func _on_hole_4_respawn_cue_ball() -> void:
	$cue_ball.respawn($cue_spawn_point.position)
	change_state(PLACE_CUE)

func _on_hole_5_respawn_cue_ball() -> void:
	$cue_ball.respawn($cue_spawn_point.position)
	change_state(PLACE_CUE)

func _on_hole_6_respawn_cue_ball() -> void:
	$cue_ball.respawn($cue_spawn_point)
	change_state(PLACE_CUE)
