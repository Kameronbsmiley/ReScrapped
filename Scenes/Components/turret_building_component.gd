extends Node2D
class_name TurretBuildingComponent

"""
This component will be added as a child to every turret

it's function is to allow the player to move turrets around with the mouse & to give more information on different turrets when hovered over

Functions to work on:
	Ability to move with the mouse
	Attaching to ship:
		snapping into place correctly, and correctly re-parenting
		it will likely need to look directly for another class (weapon slot?) when letting go while mouse is in its rect
		Also will need to set the right variables for the turrets like the grouping and everything
""" 

@onready var pickup_sound: AudioStreamPlayer2D = $PickupSound
@onready var drop_sound: AudioStreamPlayer2D = $DropSound

@export var mouse_finder: Sprite2D
@export var weapon_slot: WeaponSlot
@export var turret_node: Node2D

var circle_pos
var show_place_zone := false
var picked_up := false ## Used for toggling pickup and allowing lerp

## Debating how to determine when the mouse is hovering.
func _physics_process(delta: float) -> void:
	if mouse_finder.get_rect().has_point(to_local(get_global_mouse_position())):
		
		if Input.is_action_just_pressed('left_click'):
			pickup_sound.play()
			picked_up = true
	
	if picked_up:
		move_turret()

func _draw() -> void:
	if show_place_zone:
		draw_circle(to_local(circle_pos), 5, Color.GREEN)

func move_turret() -> void:
	#var parent_turret = get_parent()
	var closest_slot = null
	var shortest_distance = INF
	
	turret_node.global_position = lerp(turret_node.global_position, get_global_mouse_position(), 0.2)
	
	for slot in Globals.player_slots:
		print(slot.name)
		if self.global_position.distance_to(slot.global_position) < shortest_distance:
			closest_slot = slot
			shortest_distance = get_global_mouse_position().distance_to(slot.global_position)
		
	if shortest_distance <= 30.0:
		show_place_zone = true
		circle_pos = closest_slot.global_position
		queue_redraw()
	else:
		show_place_zone = false
		queue_redraw()
		
	if Input.is_action_just_released('left_click'):
		drop_sound.play()
		place_turret(closest_slot)
		picked_up = false
		show_place_zone = false
		queue_redraw()

	
func place_turret(closest_slot: WeaponSlot) -> void:
	if get_global_mouse_position().distance_to(closest_slot.global_position) <= 30.0:
		turret_node.reparent.call_deferred(closest_slot)
		## Properties turret needs
		print(self.turret_node.name)
		turret_node.attached_slot = closest_slot
		turret_node.bullet_group = Projectile.Group.PLAYER
		
		## Properties the slot needs updated
		closest_slot.weapon_attached = turret_node
		
		weapon_slot = closest_slot
		turret_node.global_position = closest_slot.global_position
			
	else:
		turret_node.reparent(Globals.floating_parts)
		## Properties turret needs
		if turret_node.attached_slot:
			turret_node.attached_slot.weapon_attached = null
			turret_node.attached_slot = null
		turret_node.bullet_group = Projectile.Group.NONE
