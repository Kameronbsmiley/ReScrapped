class_name Movement extends Node

@export var input_component: PlayerInput
@export var body: CharacterBody2D
@export var sprite: Sprite2D

var speed := 50.0
var direction := Vector2.ZERO

func move() -> void:
	if input_component.move_dir.length_squared() > 0:
		body.velocity = input_component.move_dir * speed
	else:
		body.velocity = Vector2.ZERO
	
	body.move_and_slide()
	
	sprite.look_at(input_component.look_target)
