extends Node2D
class_name WeaponSlot

@export var weapon_attached: Node2D

func _ready():
	if self.get_child_count() > 0:
		weapon_attached = self.get_child(0)
