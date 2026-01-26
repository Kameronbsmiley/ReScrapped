class_name InputComponent extends Node

var move_dir := Vector2.ZERO

func input() -> void:
	move_dir = Input.get_vector("left", "right", "up", "down")
	print(move_dir.length_squared())
