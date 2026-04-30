extends CharacterBody3D
var min_speed: int = 0
var max_speed: int = 5
var speed: float = 0
var speed_change: float = 1
enum {INCREASE, DECREASE}
var state = INCREASE

func get_input():
	var change_force: bool = Input.is_action_pressed("change force")
	if change_force:
		match state:
			INCREASE:
				speed += speed_change
			DECREASE:
				speed -= speed_change
		if speed >= max_speed:
			state = DECREASE
		elif speed <= min_speed:
			state = INCREASE
	
	if Input.is_action_just_released("change speed"):
		velocity.z = speed

func _physics_process(delta: float) -> void:
	get_input()
