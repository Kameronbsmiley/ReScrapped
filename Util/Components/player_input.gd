class_name PlayerInput extends Node2D

@export var aim_position: Marker2D

var move_dir := Vector2.ZERO
var look_target: Vector2

func input() -> void:
	move_dir = Input.get_vector("left", "right", "up", "down")
	print(move_dir.length_squared())
	

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var half_viewport = get_viewport_rect().size / 2.0
		aim_position = (event.position - half_viewport)
