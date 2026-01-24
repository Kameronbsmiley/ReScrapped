extends Node

var projectile_holder: Node
var floating_parts: Node
var player_holding_turret := false

var player_slots : Array[WeaponSlot]

func _ready() -> void:
	projectile_holder = get_tree().get_first_node_in_group('projectile_holder')
	floating_parts = get_tree().get_first_node_in_group('floating_parts')
	for slot in get_tree().get_nodes_in_group('slots'):
		if slot.is_in_group('player'):
			player_slots.append(slot)
