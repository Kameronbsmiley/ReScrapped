extends CharacterBody2D

@onready var movement_component: MovementComponent = %MovementComponent
@onready var input_component: InputComponent = %InputComponent

func _physics_process(delta: float) -> void:
	input_component.input()
	movement_component.move()
	
