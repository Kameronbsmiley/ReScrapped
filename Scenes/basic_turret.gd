extends Node2D

signal shot_fired

@onready var cpu_particles_2d: CPUParticles2D = $TurretSprite/CPUParticles2D
@onready var cooldown: Timer = $Cooldown
@onready var target_finder: Area2D = $TargetFinder

@export var projectile_scene: PackedScene
@export var can_pickup: bool = true
@export var bullet_group = Projectile.Group.PLAYER
@export var attached_slot: WeaponSlot = null

var target = null

func _ready() -> void:
	shot_fired.connect(cpu_particles_2d.restart)

func _physics_process(delta: float) -> void:
	if attached_slot:
		if attached_slot.is_in_group('player'):
			target_finder.set_collision_mask_value(3, true)
			target_finder.set_collision_mask_value(2, false)
			bullet_group = Projectile.Group.PLAYER
		elif attached_slot.is_in_group('enemy'):
			target_finder.set_collision_mask_value(2, true)
			target_finder.set_collision_mask_value(3, false)
			bullet_group = Projectile.Group.ENEMY
	else:
		target_finder.set_collision_mask_value(2, false)
		target_finder.set_collision_mask_value(3, false)
		bullet_group = Projectile.Group.NONE
		
	target = get_closest_overlapping_body()
	
	if target:
		self.look_at(target.global_position)
		cooldown.autostart = true
		if cooldown.is_stopped():
			cooldown.start()
		
	else:
		cooldown.autostart = false
	

func shoot_projectile():
	if target:
		shot_fired.emit()
		var projectile = projectile_scene.instantiate()
		projectile.collider_group = bullet_group
		projectile.global_position = self.global_position
		projectile.target_position = target.global_position
		Globals.projectile_holder.add_child(projectile)


func get_closest_overlapping_body():
	# 1. Get all overlapping bodies
	var overlapping_bodies: Array = target_finder.get_overlapping_bodies()

	if overlapping_bodies.is_empty():
		return null

	var closest_body: Node2D = null
	var min_distance_sq: float = INF # Initialize with infinity

	# The Area2D's global position is a good reference point
	var area_position: Vector2 = target_finder.global_position

	# 2. Iterate and find the closest
	for body in overlapping_bodies:
		# Ensure the body is valid and has a position (e.g., Node2D based)
		if not is_instance_valid(body) or not body is Node2D:
			continue
			
		var distance_sq = area_position.distance_squared_to(body.global_position)
		
		if distance_sq < min_distance_sq:
			min_distance_sq = distance_sq
			closest_body = body

	return closest_body

func _on_cooldown_timeout() -> void:
	shoot_projectile() # Replace with function body.
