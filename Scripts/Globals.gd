extends Node

var projectile_holder: Node

func _ready() -> void:
	projectile_holder = get_tree().get_first_node_in_group('projectile_holder')
