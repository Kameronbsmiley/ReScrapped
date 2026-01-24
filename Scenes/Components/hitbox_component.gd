extends Area2D
class_name HitboxComponent

@export var health_component : HealthComponent

signal damage_taken(amount: float)


func damage(amount: float):
	damage_taken.emit(amount)
	if health_component:
		health_component.damage(amount)
