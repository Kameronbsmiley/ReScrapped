extends Area2D
class_name HitboxComponent

@export var health_component : HealthComponent

func _ready():
	pass

func damage(amount: float):
	if health_component:
		health_component.damage(amount)
	print(self, 'damage function called')
