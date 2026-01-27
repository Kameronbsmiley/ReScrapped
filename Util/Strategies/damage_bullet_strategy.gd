class_name DamageBulletStrategy
extends BaseBulletStrategy



func apply_upgrade(bullet: Bullet) -> bool:
	bullet.damage += 5.0
	return false
