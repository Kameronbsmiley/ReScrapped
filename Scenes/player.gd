extends RigidBody2D

var THRUST_POWER = 800

var thrust = Vector2.ZERO
var build_mode := false

@onready var thruster_particles1: CPUParticles2D = $PlayerShip/CPUParticles2D
@onready var thruster_particles2: CPUParticles2D = $PlayerShip/CPUParticles2D2


func get_input() -> Vector2:
	## Movement related
	var move_vector = Input.get_vector('left', 'right', 'up', 'down')
	if move_vector.length() != 0:
		thrust = move_vector.normalized() * THRUST_POWER
	else: thrust = Vector2.ZERO
	
	if Input.is_action_just_pressed("build"):
		build_mode = !build_mode
	
	return move_vector
	
	## Quit the game
	if Input.is_action_just_pressed("ui_cancel"):
		get_tree().quit()

func _physics_process(delta: float) -> void:
	var move_input = get_input()
	constant_force = thrust
	
	if move_input.normalized().length() > 0:
		thruster_particles1.emitting = true
		thruster_particles2.emitting = true
	else:
		thruster_particles1.emitting = false
		thruster_particles2.emitting = false
	
	## Rotate following mouse if not in build mode
	if !build_mode:
		var mouse_pos = get_global_mouse_position()
		rotation = lerp_angle(rotation, (mouse_pos - global_position).angle(), 0.05)
