extends Node
class_name HealthComponent

@export var root_node : Node2D
@export var max_health = 100
var health : float

func _ready():
	health = max_health

func damage(amount: float):
	#print(self, 'damage function called')
	health -= amount
	#print(health)
	if health >= 0:
		death()

func death():
	pass
	#root_node.queue_free()
