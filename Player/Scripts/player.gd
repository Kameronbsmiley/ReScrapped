class_name Player
extends CharacterBody2D


############################################
# Strategy Relevant Code:
# This is where the upgrades are stored
############################################

signal upgrades_changed

var upgrades : Array[BaseBulletStrategy] = []

var aim_position : Vector2 = Vector2(1, 0)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var half_viewport = get_viewport_rect().size / 2.0
		aim_position = (event.position - half_viewport)

func _physics_process(_delta: float) -> void:
	self.look_at(aim_position)
