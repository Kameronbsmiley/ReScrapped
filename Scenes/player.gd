extends RigidBody2D

var THRUST_POWER = 800

var thrust = Vector2.ZERO

func get_input():
	var move_vector = Input.get_vector('left', 'right', 'up', 'down')
	if move_vector.length() != 0:
		thrust = move_vector.normalized() * THRUST_POWER
	else: thrust = Vector2.ZERO

func _physics_process(delta: float) -> void:
	get_input()
	constant_force = thrust
	
	# rotate to mouse smoothly
	var mouse_pos = get_global_mouse_position()
	
	rotation = lerp_angle(rotation, (mouse_pos - global_position).angle(), 0.05)
