class_name MultishotBulletStrategy
extends BaseBulletStrategy

@export var extra_shots := 2
@export var total_spread_deg := 30.0

func apply_upgrade(bullet: Bullet) -> bool:
	var total_bullets := 1 + extra_shots

	if total_bullets <= 1:
		return false

	var spread_rad := deg_to_rad(total_spread_deg)
	var step = spread_rad / max(total_bullets - 1, 1)

	for i in total_bullets:
		var offset := i - (total_bullets - 1) / 2.0
		var angle = offset * step

		var clone := bullet.duplicate()
		clone.rotation = bullet.rotation + angle

		bullet.get_parent().add_child(clone)
		clone.global_position = bullet.global_position

	return true  # signal that original should be removed
