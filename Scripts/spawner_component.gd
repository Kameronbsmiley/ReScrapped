class_name SpawnerComponent extends Node


## Summoning Entities for game

@export var spawn_positions: Array[Node2D]
@export var entity_to_spawn: PackedScene
@export var spawn_cooldown := 5.0

func _spawn() -> void:
	pass
