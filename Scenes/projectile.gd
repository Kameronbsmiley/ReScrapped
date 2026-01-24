extends Area2D
class_name Projectile

var target_position
var direction
var SPEED = 10
var damage = 5
enum Group {PLAYER, ENEMY, NONE}
var collider_group = Group

func _ready() -> void:
	direction = (target_position - global_position).normalized()
	match collider_group:
		Group.PLAYER:
			#print(collider_group)
			self.set_collision_mask_value(7, true)
		Group.ENEMY:
			#print(collider_group)
			self.set_collision_mask_value(6, true)
		_:
			print("NO GROUP APPLIED FOR: ", self)
	
func _physics_process(delta: float) -> void:
	position += direction * SPEED

func _on_area_entered(area: Area2D) -> void:
	if area.has_method('damage'):
		area.damage(self.damage)
		self.queue_free()
