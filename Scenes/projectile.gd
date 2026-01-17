extends Area2D
class_name Projectile

var target_position
var direction
var SPEED = 10
var damage = 5
enum Group {PLAYER, ENEMY}
var bullet_group = Group.PLAYER

func _ready() -> void:
	direction = (target_position - global_position).normalized()
	
func _physics_process(delta: float) -> void:
	position += direction * SPEED

func _on_area_entered(area: Area2D) -> void:
	print(self, area)
	if area.is_in_group("player") and bullet_group == Group.ENEMY:
		if area.has_method('damage'):
			area.damage(self.damage)
		self.queue_free()
			
	elif area.is_in_group("enemy") and bullet_group == Group.PLAYER:
		if area.has_method('damage'):
			area.damage(self.damage)
		self.queue_free()
	
