extends RigidBody3D

var _thrower: EntityController
var _health_damage: int
var _poise_damage: int


func launch(state: CombatState, direction: Vector3, speed: float):
	_thrower = state.character
	_health_damage = state.health_damage
	_poise_damage = state.poise_damage
	linear_velocity = direction * speed
	if direction != Vector3.ZERO:
		look_at(global_position + direction, Vector3.UP)


func _on_hit_detector_area_entered(area: Area3D):
	if not area is Hitbox:
		return
	var hitbox := area as Hitbox
	if hitbox.character == _thrower:
		return
	var hit_direction = (hitbox.global_position - global_position).normalized()
	hitbox.take_damage(_health_damage, _poise_damage, global_position, hit_direction * 10.0)
	queue_free()
